# 🐳 Docker Commands

### Build Image

```bash
docker build -t insurance-api .
```

### Run Container

```bash
docker run -p 8000:8000 insurance-api
```

### Push to Docker Hub

```bash
docker tag insurance-api riteshkrkumarweb/docker_with_improved_fastapi_file:latest

docker push riteshkrkumarweb/docker_with_improved_fastapi_file:latest
```

### Pull from Docker Hub

```bash
docker pull riteshkrkumarweb/docker_with_improved_fastapi_file:latest
```

### Run Pulled Image

```bash
docker run -p 8000:8000 riteshkrkumarweb/docker_with_improved_fastapi_file:latest
```

## 🌐 API Documentation

Swagger UI:

```text
http://localhost:8000/docs
```

ReDoc:

```text
http://localhost:8000/redoc
```

## 🐳 Docker Hub Repository

```text
riteshkrkumarweb/docker_with_improved_fastapi_file
```


