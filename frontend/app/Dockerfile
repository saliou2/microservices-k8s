# Étape 1: Build
FROM node:18-alpine as build

WORKDIR /app

COPY app/package*.json ./
RUN npm install

COPY app/ ./
RUN npm run build

# Étape 2: Production avec Nginx
FROM nginx:alpine

COPY --from=build /app/build /usr/share/nginx/html

# Configuration Nginx personnalisée
RUN echo 'server { \
    listen 80; \
    location / { \
        root /usr/share/nginx/html; \
        index index.html index.htm; \
        try_files $uri $uri/ /index.html; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
