#!/bin/bash

echo "=== BUILD & TEST SPRING BOOT==="

# Arreter le sript a la moindre erreur
set -e

echo "1) Build et tests Maven"
mvn clean test package

echo "2) Build image Docker"
docker build -t infoline-hello:latest .

echo "=== BUILD TERMINE AVEC SUCCES ==="
