# Cubo Tuning · downloads

[Português](README.md) · [English](README.en.md)

Cubo Tuning is a free maintenance app for the Mac. It lives in the menu bar, shows your free space and
helps you reclaim space safely: everything goes through a preview and ends up in the Trash, nothing is
deleted outright. No account, no telemetry, and none of your data leaves your Mac.

Website: [cubotuning.com](https://cubotuning.com) · [cubotuning.com.br](https://cubotuning.com.br)

This repository only distributes the app. The source code is not here.

## Download

**[Download Cubo Tuning (.dmg)](https://github.com/cubonove/cubo-tuning-releases/releases/latest/download/CuboTuning.dmg)**

That link always gets the latest version. Older versions and their release notes are under
[Releases](https://github.com/cubonove/cubo-tuning-releases/releases).

## Requirements

- macOS 12 Monterey or later.
- Apple Silicon or Intel Mac (the app is Universal).
- No account and no internet connection needed to use it.

## Install

1. Open `CuboTuning.dmg`.
2. Drag Cubo Tuning to the Applications folder.
3. Open Cubo Tuning from Applications. Its icon shows up in the menu bar at the top of the screen.

## First launch: "Open Anyway"

Cubo Tuning is not signed with an Apple developer account yet. Because of that, the first time you open
it macOS says it cannot verify the app and won't open it. This is expected and only happens once.

**macOS 15 Sequoia or later**

1. Try to open Cubo Tuning and click **OK** (or **Done**) on the warning.
2. Open **System Settings › Privacy & Security**.
3. Scroll to **Security**. Next to the message about Cubo Tuning, click **Open Anyway**.
4. Confirm with your password or Touch ID and click **Open Anyway** again.

**macOS 12 Monterey, 13 Ventura and 14 Sonoma**

1. In Applications, right-click (or Control-click) Cubo Tuning and choose **Open**.
2. On the warning, click **Open**.

If there is no Open button, use Settings instead: on macOS 13 and 14, **System Settings › Privacy &
Security**; on macOS 12, **System Preferences › Security & Privacy › General**. Then click **Open Anyway**.

## Verify the download

Each release lists the SHA-256 of `CuboTuning.dmg`. To check it, run this in Terminal:

```bash
shasum -a 256 ~/Downloads/CuboTuning.dmg
```

The result must match the one on the release page.

## Updates

The app checks for new versions once a day and lets you know, using [Sparkle](https://sparkle-project.org).
It only reads this repository's [`appcast.xml`](appcast.xml). Every update is checked against a digital
signature before it is installed, and nothing is installed unless you accept.
To turn off automatic checks, open Settings or About. In 1.0.0 they were off by default.

## Report a problem or suggest an improvement

- [Report a problem](https://github.com/cubonove/cubo-tuning-releases/issues/new?template=bug.yml)
- [Suggest an improvement](https://github.com/cubonove/cubo-tuning-releases/issues/new?template=melhoria.yml)

You need a free GitHub account. Write in English, Portuguese or Spanish. The app's About window also has
a "Report a problem" shortcut that fills in the app and macOS versions for you.

## Terms

Cubo Tuning is free and provided as is, without warranty. Read the [terms of use](TERMOS.md#english).

## For maintainers

The release layout, fixed URLs and naming rules are described in the
[Portuguese README](README.md#para-quem-publica).
