Write-Host "Installing DOOMSDAY KIT: PC..."

New-Item -ItemType Directory -Force -Path "data/ollama"
New-Item -ItemType Directory -Force -Path "data/qdrant"
New-Item -ItemType Directory -Force -Path "data/zim"
New-Item -ItemType Directory -Force -Path "data/kolibri"
New-Item -ItemType Directory -Force -Path "data/maps"
New-Item -ItemType Directory -Force -Path "data/tools"

Write-Host "Starting Docker Compose services..."
docker-compose up -d --build

Write-Host "DOOMSDAY KIT PC started successfully."
Write-Host "Access the Command Center at: http://localhost:8080"
