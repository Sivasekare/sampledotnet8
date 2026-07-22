# Stage 1: Build
FROM public.ecr.aws/amazonlinux/amazonlinux:2023 AS builder

RUN dnf update -y && \
    dnf install -y dotnet-sdk-8.0 && \
    dnf clean all

WORKDIR /build

COPY --chown=root:root . .

RUN dotnet publish Sampledotnet8.csproj -c Release -o /app/publish --no-self-contained

# Stage 2: Runtime
FROM public.ecr.aws/amazonlinux/amazonlinux:2023

RUN dnf update -y && \
    dnf install -y aspnetcore-runtime-8.0 shadow-utils && \
    dnf clean all

RUN groupadd -r appuser && useradd -r -g appuser appuser

WORKDIR /app

COPY --chown=appuser:appuser --from=builder /app/publish .

USER appuser

EXPOSE 8080

ENV ASPNETCORE_URLS=http://+:8080

CMD ["dotnet", "Sampledotnet8.dll"]
