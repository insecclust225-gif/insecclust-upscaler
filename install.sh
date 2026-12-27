#!/data/data/com.termux/files/usr/bin/bash
set -e
pkg update -y && pkg install ffmpeg curl -y
if [ ! -d "$HOME/storage" ]; then
  termux-setup-storage </dev/null || true
fi
echo "Mengunduh Upscaler Insecclust..."
curl -fSL "https://github.com/insecclust225-gif/insecclust-upscaler/releases/latest/download/upscaler-insecclust" -o "$PREFIX/bin/upscaler-insecclust"
chmod +x "$PREFIX/bin/upscaler-insecclust"

if ! grep -q "upscaler-insecclust" ~/.bashrc 2>/dev/null; then
  cat << 'EOS' >> ~/.bashrc
if ! pgrep -x "upscaler-insecclust" >/dev/null 2>&1; then
  nohup upscaler-insecclust >/dev/null 2>&1 &
  sleep 1
fi
am start -a android.intent.action.VIEW -d "http://127.0.0.1:8080" >/dev/null 2>&1
EOS
fi

pkill -x "upscaler-insecclust" 2>/dev/null || true
nohup upscaler-insecclust >/dev/null 2>&1 &
sleep 1
echo "Upscaler Insecclust siap! Buka http://127.0.0.1:8080"
am start -a android.intent.action.VIEW -d "http://127.0.0.1:8080" >/dev/null 2>&1
