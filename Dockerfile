FROM oven/bun:1-alpine AS build
WORKDIR /app/frontend
COPY frontend/package.json frontend/bun.lock frontend/.npmrc ./
RUN bun install --frozen-lockfile
COPY frontend/ .
RUN bun run build

FROM nginx:alpine
COPY nginix.config /etc/nginx/conf.d/default.conf
COPY --from=build /app/frontend/build /usr/share/nginx/html
EXPOSE 80