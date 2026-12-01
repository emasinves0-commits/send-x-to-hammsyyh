#!/usr/bin/env bash
# Video promosi follow @hammsyyh_ untuk bounty make.fun u-hamsyh-send-x-to-hammsyyh-257cec1c
# Konsep kreatif (keputusan sesi ini): "noise -> signal". Feed X digambarkan badai notifikasi/grafik
# (scene-noise), lalu satu berkas cahaya + robot agen memotong kekacauan (scene-signal).
# Teks besar terbaca di tiap scene; scene terakhir pertanyaan pemancing reply
# (skor views dibatasi 100 + 100 per like/reply, jadi reply = tuas skor).
# VO Gemini TTS Fenrir (assets/vo.wav, 11,53 dtk): "Your feed is ninety percent noise.
# One account cuts through it. Follow hammsyyh for AI agents, Web3, and crypto insights.
# Real shift, or overhyped? Tell me in the replies."
# Durasi total 14 dtk, 1280x720, 30fps, H.264 + AAC.
set -euo pipefail
cd "$(dirname "$0")"
FONT=/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf
NOISE=assets/media-generation-scene-noise-0-72a4b1e9-d3fe-4005-8a26-d2032e1034aa.webp
SIGNAL=assets/media-generation-scene-signal-0-8541ecc0-c1da-4ca0-ae1a-ca05cae58e75.webp
mkdir -p assets/render

# Scene 1 (0-4.5s): noise, zoom-in pelan, teks hook
ffmpeg -y -loop 1 -i "$NOISE" -vf "scale=2560:1440,zoompan=z='min(1+0.0012*on,1.18)':d=135:s=1280x720:fps=30,drawtext=fontfile=$FONT:text='YOUR FEED IS 90% NOISE':expansion=none:fontsize=64:fontcolor=white:borderw=3:bordercolor=black@0.7:x=(w-text_w)/2:y=h-150:enable='between(t,0.3,4.5)',format=yuv420p" -t 4.5 -c:v libx264 -preset medium -crf 20 assets/render/s1.mp4

# Scene 2 (0-5s): signal, zoom-out pelan, teks "one account cuts through it"
ffmpeg -y -loop 1 -i "$SIGNAL" -vf "scale=2560:1440,zoompan=z='max(1.18-0.0012*on,1.0)':d=150:s=1280x720:fps=30,drawtext=fontfile=$FONT:text='ONE ACCOUNT CUTS THROUGH IT':fontsize=56:fontcolor=white:borderw=3:bordercolor=black@0.7:x=(w-text_w)/2:y=60:enable='between(t,0.3,5)',format=yuv420p" -t 5 -c:v libx264 -preset medium -crf 20 assets/render/s2.mp4

# Scene 3 (0-2.5s): kartu nama akun di atas gambar signal yang digelapkan
ffmpeg -y -loop 1 -i "$SIGNAL" -vf "scale=1280:720,eq=brightness=-0.35:saturation=0.8,drawtext=fontfile=$FONT:text='@hammsyyh_':fontsize=110:fontcolor=white:borderw=3:bordercolor=black@0.8:x=(w-text_w)/2:y=(h-text_h)/2-40,drawtext=fontfile=$FONT:text='AI AGENTS - WEB3 - CRYPTO':fontsize=44:fontcolor=0x7CFC9A:borderw=2:bordercolor=black@0.8:x=(w-text_w)/2:y=(h-text_h)/2+90,format=yuv420p" -t 2.5 -c:v libx264 -preset medium -crf 20 assets/render/s3.mp4

# Scene 4 (0-2.5s): kartu pertanyaan pemancing reply, latar gelap polos
ffmpeg -y -f lavfi -i color=c=0x0A1020:s=1280x720:r=30 -vf "drawtext=fontfile=$FONT:text='REAL SHIFT - OR OVERHYPED?':fontsize=72:fontcolor=white:borderw=3:bordercolor=black@0.8:x=(w-text_w)/2:y=(h-text_h)/2-50,drawtext=fontfile=$FONT:text='Tell me in the replies':fontsize=48:fontcolor=0x7CFC9A:borderw=2:bordercolor=black@0.8:x=(w-text_w)/2:y=(h-text_h)/2+70,format=yuv420p" -t 2.5 -c:v libx264 -preset medium -crf 20 assets/render/s4.mp4

# Rakit: xfade 0.5s antar scene (total 4.5+5+2.5+2.5 - 3*0.5 = 13s), VO mulai 0.4s, pad audio sampai 13s
ffmpeg -y -i assets/render/s1.mp4 -i assets/render/s2.mp4 -i assets/render/s3.mp4 -i assets/render/s4.mp4 -i assets/vo.wav \
 -filter_complex "[0]settb=AVTB,fps=30[v0];[1]settb=AVTB,fps=30[v1];[2]settb=AVTB,fps=30[v2];[3]settb=AVTB,fps=30[v3];[v0][v1]xfade=transition=fade:duration=0.5:offset=4.0[x1];[x1][v2]xfade=transition=fade:duration=0.5:offset=8.5[x2];[x2][v3]xfade=transition=fade:duration=0.5:offset=10.5[v];[4]adelay=400|400,apad=whole_dur=13s[a]" \
 -map "[v]" -map "[a]" -t 13 -c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart assets/hammsyyh-promo.mp4

ffprobe -v error -show_entries format=duration,size -show_entries stream=codec_name,width,height,r_frame_rate -of default=noprint_wrappers=1 assets/hammsyyh-promo.mp4
