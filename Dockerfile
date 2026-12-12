FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MARKETLAB_HOST=0.0.0.0 \
    MARKETLAB_PORT=8810 \
    MARKETLAB_TRUST_PROXY=1

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8810

CMD ["python", "app.py"]
