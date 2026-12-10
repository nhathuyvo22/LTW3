
@echo off
title LTW3 - Microservices Launcher

echo ==========================================
echo       STARTING LTW3 MICROSERVICES
echo ==========================================

echo.
echo [1/4] Starting Product Service on Port 8081...
start "Product Service (8081)" cmd /k ".\mvnw.cmd spring-boot:run -pl product-service"

timeout /t 5 /nobreak >nul

echo [2/4] Starting User Service on Port 8083...
start "User Service (8083)" cmd /k ".\mvnw.cmd spring-boot:run -pl user-service"

timeout /t 5 /nobreak >nul

echo [3/4] Starting Notification Service on Port 8084...
start "Notification Service (8084)" cmd /k ".\mvnw.cmd spring-boot:run -pl notification-service"

timeout /t 5 /nobreak >nul

echo [4/4] Starting Order Service on Port 8082...
start "Order Service (8082)" cmd /k ".\mvnw.cmd spring-boot:run -pl order-service"

echo.
echo ==========================================
echo       ALL SERVICES ARE STARTING!
echo ==========================================
echo.
echo Product Service      : http://localhost:8081/api/products
echo Order Service        : http://localhost:8082/api/orders
echo User Service         : http://localhost:8083
echo Notification Service : http://localhost:8084
echo.
echo RabbitMQ Dashboard   : http://localhost:15672
echo RabbitMQ Port        : 5672
echo.
echo NOTE: RabbitMQ Docker container must be running!
echo.
pause
