# Use official PowerShell image
FROM mcr.microsoft.com/powershell:7.4

# Set working directory
WORKDIR /app

# Copy all files into container
COPY . .

# Run PowerShell script when container starts
CMD ["pwsh", "-File", "system-health.ps1"]
