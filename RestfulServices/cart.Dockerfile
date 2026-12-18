WORKDIR /src

COPY . .

RUN dotnet restore \
    "CartService/CartService.API/CartService.API.csproj"

RUN dotnet publish \
    "CartService/CartService.API/CartService.API.csproj" \
    -c Release \
    -o /app/publish \
    --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final

WORKDIR /app

COPY --from=build /app/publish .

ENV ASPNETCORE_URLS=http://+:8080

EXPOSE 8080

ENTRYPOINT ["dotnet", "CartService.API.dll"]