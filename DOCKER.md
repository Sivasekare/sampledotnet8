# Docker Instructions — sampledotnet8

## Overview

ASP.NET Core 8.0 Razor Pages web application containerized on Amazon Linux 2023.

## Build

```bash
# From the root of the extracted source archive:
docker build -t sampledotnet8 .
```

## Run

```bash
docker run -p 8080:8080 sampledotnet8
```

The application will be available at: http://localhost:8080

## Environment Variables

| Variable | Required | Default | Description |
|---|---|---|---|
| `ASPNETCORE_ENVIRONMENT` | No | `Production` | Controls environment-specific behavior (`Development`, `Staging`, `Production`) |
| `ASPNETCORE_URLS` | No | `http://+:8080` | URL(s) the application listens on |

## Notes

- The application runs as a non-root user (`appuser`) for security.
- Data Protection keys are stored in-memory by default. For production deployments, configure a persistent key store (e.g., AWS Systems Manager Parameter Store or Amazon S3) to ensure keys survive container restarts.
- For secret management in ECS, use [AWS Secrets Manager integration](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/secrets-envvar-secrets-manager.html).
- For secret management in EKS, use [AWS Secrets Manager or KMS encryption](https://docs.aws.amazon.com/eks/latest/userguide/security-k8s.html).
