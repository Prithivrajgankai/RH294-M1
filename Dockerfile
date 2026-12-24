FROM docker.io/library/nginx:alpine

RUN mkdir -p /var/www/html

COPY Rhce/ /var/www/html/Rhce/

RUN sed -i 's|/usr/share/nginx/html|/var/www/html|g' /etc/nginx/conf.d/default.conf

RUN sed -i '/location \/ {/a\        autoindex on;' /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
