# Multi-stage build for a production-ready Codegen application

# Frontend build stage
FROM node:20-alpine AS frontend-builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# Backend setup stage
FROM python:3.10-slim AS backend-builder
WORKDIR /app
COPY server/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Production stage
FROM node:20-alpine AS production
WORKDIR /app

# Install Python and required system dependencies
RUN apk add --no-cache python3 py3-pip

# Copy frontend build artifacts
COPY --from=frontend-builder /app/.next ./.next
COPY --from=frontend-builder /app/public ./public
COPY --from=frontend-builder /app/package*.json ./

# Copy Python dependencies and scripts
COPY --from=backend-builder /usr/local/lib/python3.10/site-packages /usr/local/lib/python3.10/site-packages
COPY server/*.py ./server/
COPY server/*.sql ./server/

# Install production Node.js dependencies
RUN npm ci --only=production

# Create necessary directories with proper permissions
RUN mkdir -p server/generated_files/selenium server/logs && \
    chmod -R 755 server

# Environment variables
ENV NODE_ENV=production \
    PORT=5500 \
    SERVER_PORT=4054

# Expose ports for frontend and backend
EXPOSE 5500 4054

# Set up entrypoint script
COPY docker-entrypoint.sh ./
RUN chmod +x docker-entrypoint.sh

ENTRYPOINT ["./docker-entrypoint.sh"]

