FROM python:3.11-slim

WORKDIR /app

# Agg writes chart files with no display. PYTHONPATH lets the smoke test import src/.
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    MPLBACKEND=Agg \
    PYTHONPATH=/app/src

RUN apt-get update \
    && apt-get install -y --no-install-recommends make \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt Makefile ./
RUN make install

COPY src/ src/

CMD ["make", "run"]
