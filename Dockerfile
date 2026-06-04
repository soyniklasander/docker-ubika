FROM python:3.11-slim

WORKDIR /app

RUN pip install --no-cache-dir requests cryptography

COPY tacto_client.py api_server.py ./

EXPOSE 9180

CMD ["python3", "api_server_docker.py"]
