FROM python:3.11-slim@sha256:2f356b4ecb0d1f8e6d2f0e0d9b7b1c4c6f7c6d8e9a0b1c2d3e4f5a6b7c8d9e0

RUN pip install --no-cache-dir pytest pytest-json-report

WORKDIR /app

COPY access.log /app/access.log
