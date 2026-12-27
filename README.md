# Cubo Tuning · downloads

[Português](README.md) · [English](README.en.md)

O Cubo Tuning é um app gratuito de manutenção para o Mac. Ele fica na barra de menus, mostra o espaço
livre e ajuda a liberar espaço com segurança: tudo passa por uma prévia e vai para a Lixeira, nada é
apagado direto. Funciona sem conta, sem telemetria e sem enviar seus dados para lugar nenhum.

Site: [cubotuning.com.br](https://cubotuning.com.br) · [cubotuning.com](https://cubotuning.com)

Este repositório só distribui o app. O código-fonte não fica aqui.

## Baixar

**[Baixar o Cubo Tuning (.dmg)](https://github.com/cubonove/cubo-tuning-releases/releases/latest/download/CuboTuning.dmg)**

Esse link sempre entrega a versão mais nova. As versões anteriores e as notas de cada uma estão em
[Releases](https://github.com/cubonove/cubo-tuning-releases/releases).

## Requisitos

- macOS 12 Monterey ou mais novo.
- Mac com Apple Silicon ou Intel (o app é Universal).
- Não precisa de conta nem de internet para funcionar.

## Instalar

1. Abra o `CuboTuning.dmg`.
2. Arraste o Cubo Tuning para a pasta Aplicativos.
3. Abra o Cubo Tuning pela pasta Aplicativos. O ícone aparece na barra de menus, lá em cima.

## Primeira abertura: "Abrir mesmo assim"

O Cubo Tuning ainda não é assinado com uma conta de desenvolvedor da Apple. Por isso, na primeira vez,
o macOS avisa que não consegue verificar o app e não deixa abrir. Isso é esperado e só acontece uma vez.

**macOS 15 Sequoia ou mais novo**

1. Tente abrir o Cubo Tuning e clique em **OK** (ou **Concluído**) no aviso.
2. Abra **Ajustes do Sistema › Privacidade e Segurança**.
3. Role até **Segurança**. Ao lado da mensagem sobre o Cubo Tuning, clique em **Abrir Mesmo Assim**.
4. Confirme com a sua senha ou com o Touch ID e clique em **Abrir Mesmo Assim** de novo.

**macOS 12 Monterey, 13 Ventura e 14 Sonoma**

1. Na pasta Aplicativos, clique no Cubo Tuning com o botão direito (ou Control + clique) e escolha **Abrir**.
2. No aviso, clique em **Abrir**.

Se não aparecer o botão, use o caminho dos Ajustes: no macOS 13 e 14, **Ajustes do Sistema ›
Privacidade e Segurança**; no macOS 12, **Preferências do Sistema › Segurança e Privacidade › Geral**.
Lá, clique em **Abrir Mesmo Assim**.

## Conferir o download

Cada release traz o SHA-256 do `CuboTuning.dmg`. Para conferir, rode no Terminal:

```bash
shasum -a 256 ~/Downloads/CuboTuning.dmg
```

O número tem que ser igual ao da página da release.

## Atualizações

O próprio app procura versões novas uma vez por dia e avisa você, usando o [Sparkle](https://sparkle-project.org).
Ele consulta só o arquivo [`appcast.xml`](appcast.xml) deste repositório. Cada atualização é conferida
com uma assinatura digital antes de ser instalada, e nada é instalado sem você aceitar.
Para desligar a busca automática, abra Ajustes ou o Sobre. Na 1.0.0 ela vinha desligada.

## Relatar um problema ou sugerir melhoria

- [Relatar um problema](https://github.com/cubonove/cubo-tuning-releases/issues/new?template=bug.yml)
- [Sugerir uma melhoria](https://github.com/cubonove/cubo-tuning-releases/issues/new?template=melhoria.yml)

Precisa de uma conta gratuita no GitHub. Pode escrever em português, inglês ou espanhol. O app também tem
o atalho "Relatar um problema" no Sobre, que já preenche a versão do app e do macOS.

## Termos

O Cubo Tuning é gratuito e fornecido como está, sem garantia. Leia os [termos de uso](TERMOS.md).

---

## Para quem publica

Esta parte descreve o que o script de publicação (que fica no repositório do app) precisa fazer aqui.
Ninguém precisa editar arquivos à mão para lançar uma versão.

### O que fica onde

| O quê | Onde | Observação |
| --- | --- | --- |
| Instalador | Anexo da release do GitHub, nome fixo `CuboTuning.dmg` | Nunca no git (o `.gitignore` barra) |
| SHA-256 | Texto da release | `shasum -a 256 CuboTuning.dmg` |
| Feed do Sparkle | [`appcast.xml`](appcast.xml), na raiz | Um `<item>` por versão, a mais nova no topo |
| Notas de versão | `notas/X.Y.Z/{pt-BR,en,pt-PT,es}.html` | Partem de [`notas/modelo/`](notas/modelo) |
| Texto da release | [`notas/modelo/release.md`](notas/modelo/release.md) | pt-BR e en, com o SHA-256 |
| Chave privada EdDSA | Keychain do Mac de quem publica | Nunca neste repositório |

### Endereços fixos

- Feed (vai no `SUFeedURL` do `Info.plist` do app):
  `https://cubonove.github.io/cubo-tuning-releases/appcast.xml`
- Download da versão mais nova (site e README):
  `https://github.com/cubonove/cubo-tuning-releases/releases/latest/download/CuboTuning.dmg`
- Download de uma versão (usado no `appcast.xml`):
  `https://github.com/cubonove/cubo-tuning-releases/releases/download/vX.Y.Z/CuboTuning.dmg`
- Notas de uma versão:
  `https://cubonove.github.io/cubo-tuning-releases/notas/X.Y.Z/<idioma>.html`

### Convenções

- Tag: `vX.Y.Z` (exemplo: `v1.0.0`, a primeira versão pública). Título da release: `Cubo Tuning X.Y.Z`.
- `X.Y.Z` é o `CFBundleShortVersionString` (`MARKETING_VERSION`).
- `sparkle:version` é o `CFBundleVersion` (`CURRENT_PROJECT_VERSION`): número inteiro que tem que
  crescer a cada release, porque é ele que o Sparkle compara.
- O nome do anexo é sempre `CuboTuning.dmg`. A versão fica na tag, não no nome do arquivo. Assim o link
  `latest/download/CuboTuning.dmg` nunca quebra.
- O `appcast.xml` aponta para a tag, nunca para `latest`: a assinatura vale só para aquele arquivo.
- Idioma sem `xml:lang` no `appcast.xml` é o inglês (vale para quem usa outro idioma no Mac).

### Passos do script

1. Gerar o `.app` Universal, assinatura ad-hoc, e o `CuboTuning.dmg`.
2. Assinar o `.dmg` com o `sign_update` do Sparkle (chave EdDSA no Keychain) e pegar `length` e
   `sparkle:edSignature`.
3. Criar `notas/X.Y.Z/` a partir de `notas/modelo/`, com os quatro idiomas preenchidos.
4. Acrescentar o `<item>` no topo do `<channel>` do `appcast.xml` (modelo no comentário do arquivo).
5. Rodar `scripts/conferir.sh` neste repositório.
6. Mostrar o resultado para o Wagner. Só com o ok dele: commit, push, e
   `gh release create vX.Y.Z CuboTuning.dmg --title "Cubo Tuning X.Y.Z" --notes-file <release.md preenchido>`.

A ordem importa: a release com o `.dmg` tem que existir antes do push do `appcast.xml`, senão o app
encontra uma versão cujo download ainda não existe.

### Issues (formulários)

- Formulários em `.github/ISSUE_TEMPLATE/`: `bug.yml` (Relatar problema) e `melhoria.yml` (Sugerir melhoria).
  Issue em branco está desligada (`config.yml`).
- O app abre o formulário já preenchido pela URL, com os ids dos campos:
  `https://github.com/cubonove/cubo-tuning-releases/issues/new?template=bug.yml&app_version=1.0.0%20(2)&macos=15.2&arch=Apple%20Silicon`
  (`arch` é `Apple Silicon` ou `Intel`; valores codificados para URL). Só esses três campos, nada da pessoa.

### GitHub Pages

O feed e as notas são servidos pelo GitHub Pages, a partir da branch `main`, pasta raiz. O arquivo
`.nojekyll` faz o Pages servir os arquivos como estão. A raiz (`index.html`) só leva para o site.
Para ligar: **Settings › Pages › Deploy from a branch › main / (root)**.
