FROM python:3.11-slim
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg curl unzip ca-certificates \
    && rm -rf /var/lib/apt/lists/*
# JavaScript runtime that yt-dlp needs for YouTube (non-fatal if the download fails)
RUN (curl -fsSL https://deno.land/install.sh | DENO_INSTALL=/usr/local sh) || echo "deno install failed, continuing"
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["python", "main.py", "-p"]
