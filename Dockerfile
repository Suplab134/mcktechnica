# Multi-stage Dockerfile for Flutter Web on Coolify
FROM ghcr.io/cirruslabs/flutter:stable AS build

WORKDIR /app

# Cache Dart/Flutter dependencies first
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get

# Copy app source and build release web bundle
COPY . .
RUN flutter build web --release

# Serve static output with lightweight Nginx
FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build/web /usr/share/nginx/html

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
