FROM python:3.12-slim
WORKDIR /app
COPY server.py index.html ./
USER 10001:10001
EXPOSE 8000
CMD ["sh", "-c", "export PORT=${PORT:-8000} VISION_CLOUD=1; exec python -B -u server.py"]
