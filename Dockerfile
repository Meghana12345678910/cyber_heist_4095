FROM node:22-bookworm-slim AS frontend-build
WORKDIR /build/frontend
COPY frontend/package*.json ./
RUN npm ci
COPY frontend/ ./
RUN npm run build

FROM python:3.13-slim
WORKDIR /app/backend
COPY backend/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY backend/*.py ./
COPY --from=frontend-build /build/frontend/dist /app/web
ENV CYBERHEIST_AUTO_CREATE=0
CMD ["sh", "-c", "exec python -m uvicorn railway_app:app --host 0.0.0.0 --port \"${PORT:-8080}\""]
