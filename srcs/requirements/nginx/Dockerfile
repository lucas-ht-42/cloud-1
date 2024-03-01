FROM alpine:3.18

RUN apk update && apk upgrade &&        \
    apk add --no-cache                  \
            nginx                       \
                                        \
    && rm -f /var/cache/apk/*

ADD ./requirements/nginx/conf/default.conf /etc/nginx/http.d/default.conf

ENTRYPOINT ["nginx", "-g", "daemon off;"]
