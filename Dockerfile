# Base image pakai PowerShell
FROM mcr.microsoft.com/powershell:7.4-alpine-3.18

# Set working directory
WORKDIR /app

# Copy semua file ke container
COPY . .

# Jalankan script PowerShell
CMD ["pwsh", "-File", "system-health.ps1"]
