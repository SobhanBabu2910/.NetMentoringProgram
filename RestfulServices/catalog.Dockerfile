# Stage 1: Build the application
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build

WORKDIR /src

COPY . .

RUN dotnet restore \
    "CatalogService/CatalogService.API/CatalogService.API.csproj"

RUN dotnet publish \
    "CatalogService/CatalogService.API/CatalogService.API.csproj" \
    -c Release \
    -o /app/publish \
    --no-restore