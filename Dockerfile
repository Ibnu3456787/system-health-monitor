FROM mcr.microsoft.com/powershell:7.4-debian-12
WORKDIR /app
COPY . .
CMD ["pwsh", "-File", "system-health.ps1"]
