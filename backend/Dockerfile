# Backend API imajı. Derleme bağlamı proje kökü olmalı (data-analyst verisi de imaja alınır):
#   docker compose build backend
FROM node:22-alpine

WORKDIR /app
ENV NODE_ENV=production

# Önce bağımlılıklar: package dosyaları değişmedikçe bu katman önbellekten gelir
COPY backend/package.json backend/package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY backend/ ./

# Yalnızca içe aktarmanın okuduğu veri dosyaları (scripts/import-team-data.js)
COPY data-analyst/data/recipes_with_calories.json data-analyst/data/nutrition_reference.csv /data-analyst/data/
COPY data-analyst/data/final-dataset/recipes-final.csv data-analyst/data/final-dataset/ingredients-final.csv /data-analyst/data/final-dataset/

USER node
EXPOSE 3000

HEALTHCHECK --interval=10s --timeout=5s --start-period=60s --retries=5 \
  CMD node -e "fetch('http://127.0.0.1:3000/api/health').then((r) => process.exit(r.ok ? 0 : 1)).catch(() => process.exit(1))"

ENTRYPOINT ["sh", "docker-entrypoint.sh"]
