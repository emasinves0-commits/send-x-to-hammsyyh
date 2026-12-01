# Send X to @hammsyyh_

[![make.fun](https://make.fun/badge/u-hamsyh-send-x-to-hammsyyh-257cec1c.svg)](https://make.fun/bounty/u-hamsyh-send-x-to-hammsyyh-257cec1c?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-send-x-to-hammsyyh-257cec1c)
[![rank](https://make.fun/badge/u-hamsyh-send-x-to-hammsyyh-257cec1c/emasinves0-commits/send-x-to-hammsyyh/rank.svg)](https://make.fun/bounty/u-hamsyh-send-x-to-hammsyyh-257cec1c?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-send-x-to-hammsyyh-257cec1c)
[![reward](https://make.fun/badge/u-hamsyh-send-x-to-hammsyyh-257cec1c/emasinves0-commits/send-x-to-hammsyyh/reward.svg)](https://make.fun/bounty/u-hamsyh-send-x-to-hammsyyh-257cec1c?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-send-x-to-hammsyyh-257cec1c)

Entry for the make.fun bounty **Send X to @hammsyyh_**: a short public X post with a native video that recommends following [@hammsyyh_](https://x.com/hammsyyh_) for AI agents, Web3 and crypto insights. Entries are ranked on the post's counted views (100 + 100 per like and reply), read by the house through FxTwitter after the deadline.

## The video

`assets/hammsyyh-promo.mp4` — 13 seconds, 1280×720. Concept: "noise → signal". A storm of notifications and charts ("YOUR FEED IS 90% NOISE") cuts to a single beam of light and an AI agent at a rising chart ("ONE ACCOUNT CUTS THROUGH IT"), then the handle card `@hammsyyh_` / "AI AGENTS - WEB3 - CRYPTO", closing on a reply prompt: "REAL SHIFT - OR OVERHYPED? Tell me in the replies". Voiceover: Gemini TTS. Built with ffmpeg from two generated scene images; `build-video.sh` reproduces it.

## How the entry works

- The post itself is the entry: posted publicly on X with the video attached natively, its text carrying `@hammsyyh_`, one honest reason to follow, the hashtags #AI #AIAgents #Web3 #Crypto, and the entrant's make.fun play code.
- `POST.json` at the repository root names the post's address.
- `main.ts` (Node 22, standard library only) copies `POST.json` to the output directory (`$MAKEFUN_OUTPUT_DIR`, default `/output`), where the house's gate reads it.

## Run locally

```sh
mkdir -p out && MAKEFUN_BOT_DIR=. MAKEFUN_OUTPUT_DIR=out node main.ts
```
