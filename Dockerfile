FROM python:3.13-slim
WORKDIR /app
COPY pyproject.toml ./
COPY src ./src
RUN pip install --no-cache-dir .
USER 65534
CMD ["uvicorn", "hello.main:app", "--host", "0.0.0.0", "--port", "8000"]
