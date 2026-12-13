FROM node:22-slim

# ffmpeg converts the live stream to MP3; unzip extracts the project archive.
RUN apt-get update \
 && apt-get install -y --no-install-recommends ffmpeg unzip ca-certificates \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY bimot-hamashiach.zip /tmp/bimot-hamashiach.zip
RUN unzip -q /tmp/bimot-hamashiach.zip -d /app && rm /tmp/bimot-hamashiach.zip

WORKDIR /app/bimot-hamashiach
EXPOSE 3000
CMD ["node", "server.js"]
