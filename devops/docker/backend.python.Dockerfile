# Backend imajı — Python/FastAPI (BACKEND_RUNTIME=python). Test/canlı ortam ve "docker compose --profile full" için.
# Beklenti: backend/requirements.txt içinde fastapi + uvicorn var; uygulama nesnesi APP_MODULE ile verilir
# (varsayılan app.main:app → backend/app/main.py içindeki "app").
FROM python:3.12-slim

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN useradd --create-home --uid 10001 app
USER app
EXPOSE 3000
# Shell biçimi: PORT ve APP_MODULE çalışma anında ortam değişkeninden okunur.
CMD uvicorn "${APP_MODULE:-app.main:app}" --host 0.0.0.0 --port "${PORT:-3000}"
