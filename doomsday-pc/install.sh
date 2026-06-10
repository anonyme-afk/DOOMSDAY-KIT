#!/bin/bash
echo "Installing DOOMSDAY KIT: PC..."
mkdir -p data/ollama
mkdir -p data/qdrant
mkdir -p data/zim
mkdir -p data/kolibri
mkdir -p data/maps
mkdir -p data/tools

echo "Starting Docker Compose services..."
docker-compose up -d --build

echo "DOOMSDAY KIT PC started successfully."
echo "Access the Command Center at: http://localhost:8080"
