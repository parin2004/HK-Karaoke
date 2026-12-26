FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt \
    && useradd --system --uid 10001 --create-home karaoke \
    && mkdir -p /data \
    && chown -R karaoke:karaoke /app /data

COPY --chown=karaoke:karaoke . .

USER karaoke

ENV WATERMUSIC_HOST=0.0.0.0 \
    WATERMUSIC_PORT=8080 \
    WATERMUSIC_ROOMS_FILE=/data/rooms.json \
    XDG_STATE_HOME=/data/state

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/', timeout=3)" || exit 1

CMD ["python", "server.py"]
