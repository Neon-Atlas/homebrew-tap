![Harrington](assets/readme-banner.png)

# Harrington

**Build apps with AI models, from idea to release, in your terminal.**

Harrington is a local-first AI coding app for Apple Silicon Macs, made by Harrington Technology. This is the public repository for Harrington's Homebrew formula. The rest of Harrington, including the Mac app and the CLI source, lives in a private repository.

Use a free AI on your Mac through llama.cpp, or your own key from Anthropic, OpenAI, DeepSeek or Kimi.

## Install

```sh
brew install neon-atlas/tap/harrington
```

Then start it:

```sh
harrington
```

Your browser opens so you can sign in to a free Harrington account. The setup questions that follow pick an AI and can install a free local one for you.

Requirements:

- An Apple Silicon Mac (M1 or later)
- Homebrew
- Node.js 26, which the formula installs if you do not have it

## Update

```sh
brew upgrade harrington
```

## Uninstall

```sh
brew uninstall harrington
```

Your settings, sessions and cache stay on your Mac at `~/.config/harrington-technology` and `~/Library/Caches/harrington-technology`. Delete those two folders to remove them.

## What it looks like

![Harrington theme preview](assets/theme-preview.png)

## What is in this repository

| Path                      | What it is                                                   |
| ------------------------- | ------------------------------------------------------------ |
| `Formula/harrington.rb`   | The Homebrew formula for the `harrington` command            |
| `assets/`                 | Harrington brand images used by this README                  |
| `LICENSE`                 | The licence for Harrington                                   |

Each release is attached to this repository's [Releases](https://github.com/Neon-Atlas/homebrew-tap/releases) page. The formula pins the download and its SHA-256 checksum.

## Harrington Technology

Harrington is made by Neon Atlas Ltd (company number 17390701) in the United Kingdom.

- Website: [harrington.technology](https://harrington.technology)
- Install guide: [harrington.technology/download](https://harrington.technology/download)
- Pricing: [harrington.technology/pricing](https://harrington.technology/pricing)
- Privacy notice: [harrington.technology/privacy](https://harrington.technology/privacy)
- Terms of service: [harrington.technology/terms](https://harrington.technology/terms)
- Help and contact: [hello@neonatlas.uk](mailto:hello@neonatlas.uk)

## Licence

Harrington is proprietary software. See [LICENSE](LICENSE) and the [terms of service](https://harrington.technology/terms). Open source parts of Harrington keep their own licences, listed in the third party notices that ship with each release.
