#!/bin/sh
# Confere o repositório antes de um commit ou de uma release.
# Uso: scripts/conferir.sh   (na raiz do repositório)
# Só lê arquivos. Não muda nada, não acessa a rede.
set -u
cd "$(dirname "$0")/.." || exit 1
erros=0
falha() { echo "ERRO: $1"; erros=$((erros + 1)); }

# 1. appcast.xml é XML válido
xmllint --noout appcast.xml 2>/dev/null || falha "appcast.xml não é XML válido (rode: xmllint --noout appcast.xml)"

# 2. Nenhum binário, pacote ou chave no git (nem no que está para entrar)
arquivos=$( (git ls-files; git diff --cached --name-only) 2>/dev/null | sort -u)
proibidos=$(printf '%s\n' "$arquivos" | grep -Ei '\.(dmg|zip|pkg|tar|tgz|gz|delta|p12|p8|pem|key|cer|mobileprovision)$|\.app/|\.xcarchive/|private.*key|eddsa|ed25519|(^|/)\.env' || true)
[ -z "$proibidos" ] || falha "arquivos que não podem ir para o git: $proibidos"

# 3. Nada de chave privada colada em texto
if printf '%s\n' "$arquivos" | grep -v '^scripts/conferir.sh$' | while read -r f; do [ -f "$f" ] && cat "$f"; done | grep -Eq 'PRIVATE KEY|SUPrivateEDKey'; then
  falha "parece haver uma chave privada em algum arquivo"
fi

# 4. Cada item do appcast (sem os comentários): url por tag, assinatura e notas nos quatro idiomas
feed=$(perl -0pe 's/<!--.*?-->//sg' appcast.xml)
for v in $(printf '%s\n' "$feed" | grep -o '<sparkle:shortVersionString>[^<]*' | sed 's/.*>//'); do
  printf '%s\n' "$feed" | grep -q "releases/download/v$v/CuboTuning.dmg" || falha "$v: enclosure não aponta para releases/download/v$v/CuboTuning.dmg"
  for l in pt-BR en pt-PT es; do
    [ -f "notas/$v/$l.html" ] || falha "$v: falta notas/$v/$l.html"
  done
done
printf '%s\n' "$feed" | grep -q 'releases/latest' && falha "appcast.xml usa releases/latest; use a tag vX.Y.Z"
n_itens=$(printf '%s\n' "$feed" | grep -c '<item>')
n_assin=$(printf '%s\n' "$feed" | grep -c 'sparkle:edSignature="[A-Za-z0-9+/=]\{40,\}"')
[ "$n_itens" -eq "$n_assin" ] || falha "appcast.xml: $n_itens item(ns) e $n_assin assinatura(s) EdDSA válidas"
echo "appcast.xml: $n_itens versão(ões) publicada(s)."

# 5. Notas preenchidas (sem marcadores do modelo)
for f in notas/[0-9]*/*.html; do
  [ -f "$f" ] || continue
  grep -Eq 'X\.Y\.Z|DD/MM/AAAA|MMMM D|Descreva|Describe|Describe aquí' "$f" && falha "$f ainda tem texto do modelo"
done

if [ "$erros" -eq 0 ]; then echo "OK: tudo certo."; else echo "$erros problema(s)."; exit 1; fi
