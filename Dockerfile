FROM alpine:3.25.1

LABEL org.opencontainers.image.authors="genzouw <genzouw@gmail.com>"

# apk add は指定したパッケージと依存だけを入れ、ベースイメージに入っている busybox などは更新しない。
# 修正版のあるパッケージを取り込むため、apk upgrade も実行する。
RUN apk upgrade --no-cache \
  && apk add --no-cache \
    sqlite \
  && addgroup -g 1000 -S sqlite \
  && adduser -D -u 1000 -S -G sqlite sqlite \
  && mkdir -p /data \
  && chown sqlite:sqlite /data \
  ;

WORKDIR /data

USER sqlite

ENTRYPOINT ["sqlite3"]
