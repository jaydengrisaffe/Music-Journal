# Build stage
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

# Copy project file and restore dependencies
COPY src/MusicJournal/MusicJournal.csproj src/MusicJournal/
RUN dotnet restore src/MusicJournal/MusicJournal.csproj

# Copy the rest of the application
COPY src/MusicJournal/ src/MusicJournal/

# Publish the application
RUN dotnet publish src/MusicJournal/MusicJournal.csproj \
    -c Release \
    -o /app/publish \
    --no-restore

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app

COPY --from=build /app/publish .

EXPOSE 8080

ENV ASPNETCORE_URLS=http://+:8080

ENTRYPOINT ["dotnet", "MusicJournal.dll"]