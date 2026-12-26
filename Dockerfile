FROM python:3.12-slim

ARG APP_UID=1000
ARG APP_GID=1000

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV HOME=/app/data
ENV HF_HOME=/app/data/.cache/huggingface
ENV TMPDIR=/tmp

RUN apt-get update && apt-get install -y --no-install-recommends \
    tesseract-ocr \
    poppler-utils \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN python -m pip install --no-cache-dir \
        --extra-index-url https://download.pytorch.org/whl/cpu \
        "torch==2.15.0+cpu" \
    && python -m pip install --no-cache-dir -r requirements.txt

COPY src/ ./src/

RUN groupadd --gid "${APP_GID}" datheon \
    && useradd --uid "${APP_UID}" --gid datheon \
        --create-home --shell /usr/sbin/nologin datheon \
    && mkdir -p /app/data \
    && chown -R "${APP_UID}:${APP_GID}" /app/data /home/datheon

USER ${APP_UID}:${APP_GID}

EXPOSE 8000

CMD ["uvicorn", "src.api:app", "--host", "0.0.0.0", "--port", "8000"]
