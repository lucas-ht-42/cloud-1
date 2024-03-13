FROM nginx:1.25-alpine

COPY ./conf/load-balancer.conf /etc/nginx/conf.d/load-balancer.conf

ENTRYPOINT ["nginx", "-g", "daemon off;"]
