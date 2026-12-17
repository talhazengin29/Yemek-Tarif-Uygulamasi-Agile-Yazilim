# Backend imajı — Node.js (BACKEND_RUNTIME=node). Test/canlı ortam ve "docker compose --profile full" için.
# Beklenti: backend/package.json içinde "start" scripti var ve uygulama process.env.PORT'u dinliyor.
FROM node:24-alpine

WORKDIR /app
ENV NODE_ENV=production

COPY package*.json ./
RUN if [ -f package-lock.json ]; then npm ci --omit=dev; else npm install --omit=dev; fi

COPY . .

USER node
EXPOSE 3000
CMD ["npm", "start"]
