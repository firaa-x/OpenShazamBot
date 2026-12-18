#!/data/data/com.termux/files/usr/bin/bash
# One-step setup and launch for Termux (Android).
set -e

echo "==> Installing packages (this can take 10-20 minutes the first time)..."
pkg update -y
pkg upgrade -y
pkg install -y python git ffmpeg rust binutils clang make libffi openssl

echo "==> Installing Python requirements..."
pip install -r requirements.txt

if [ ! -f .env ]; then
  echo
  read -r -p "Paste your bot TOKEN from @BotFather: " TOKEN
  read -r -p "Paste your Telegram numeric ID (from @userinfobot): " ADMIN
  SECRET=$(head -c 16 /dev/urandom | od -An -tx1 | tr -d ' \n')
  {
    echo "TOKEN=$TOKEN"
    echo "ADMIN=$ADMIN"
    echo "SECRET=$SECRET"
    echo "DATABASE_URL=sqlite+aiosqlite:///bot.db"
  } > .env
  echo "==> Saved settings to .env (this file stays on your phone only)."
fi

echo "==> Starting the bot. Keep Termux open. Press Ctrl+C to stop."
termux-wake-lock 2>/dev/null || true
python main.py -p
