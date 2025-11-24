FROM nginx:stable-alpine

COPY web/ /etc/nginx/html/
COPY cert.pem /etc/nginx/
COPY cert.key /etc/nginx/
COPY nginx.conf /etc/nginx/

EXPOSE 80 443

CMD [ "nginx", "-g", "daemon off;" ]
