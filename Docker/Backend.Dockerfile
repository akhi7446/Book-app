# Stage 1: Build
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy the exact csproj and restore
COPY BookApp/BookApp/BookApp.Api.csproj ./BookApp.Api.csproj
RUN dotnet restore BookApp.Api.csproj

# Copy all backend source files
COPY BookApp/. ./

# Publish
RUN dotnet publish BookApp/BookApp.Api.csproj -c Release -o /app/publish

# Stage 2: Runtime
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app

COPY --from=build /app/publish .

EXPOSE 5000
ENTRYPOINT ["dotnet", "BookApp.Api.dll"]

