FROM nginx:1.25-alpine

COPY ./conf/wordpress.conf /etc/nginx/conf.d/wordpress.conf

ENTRYPOINT ["nginx", "-g", "daemon off;"]
