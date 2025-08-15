FROM node:20-alpine

# Kullanıcı/grup oluştur
RUN addgroup -S app && adduser -S app -G app

WORKDIR /work

# Hoppscotch CLI'yi root olarak kur (global)
RUN npm i -g @hoppscotch/cli@latest

# Rapor klasörü
RUN mkdir -p /work/reports

# Artık non-root kullanıcıya geç
USER app

# Script'i kopyala
COPY --chown=app:app run.sh /work/run.sh

ENTRYPOINT ["sh", "/work/run.sh"]
