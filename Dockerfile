# Build stage
FROM mcr.microsoft.com/dotnet/sdk:9.0 AS build
WORKDIR /src

# Copy project file and restore dependencies
COPY ["first-mvc-container-app.csproj", "./"]
RUN dotnet restore "first-mvc-container-app.csproj"

# Copy everything else and build
COPY . .
RUN dotnet build "first-mvc-container-app.csproj" -c Release -o /app/build

# Publish the application
FROM build AS publish
RUN dotnet publish "first-mvc-container-app.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Runtime stage
FROM mcr.microsoft.com/dotnet/aspnet:9.0 AS final
WORKDIR /app
COPY --from=publish /app/publish .

# Expose the default port for ASP.NET Core
EXPOSE 8080

# Set the entrypoint
ENTRYPOINT ["dotnet", "first-mvc-container-app.dll"]