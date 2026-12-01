@echo off
echo Starting Product Service on Port 8081...
start "Product Service (8081)" cmd /k ".\mvnw.cmd spring-boot:run -pl product-service"

timeout /t 5 /nobreak >nul

echo Starting Order Service on Port 8082...
start "Order Service (8082)" cmd /k ".\mvnw.cmd spring-boot:run -pl order-service"

timeout /t 5 /nobreak >nul

echo Starting User Service on Port 8083...
start "User Service (8083)" cmd /k ".\mvnw.cmd spring-boot:run -pl user-service"

echo.
echo All services are starting in separate windows!
echo Product Service: http://localhost:8081/api/products
echo Order Service: http://localhost:8082/api/orders
echo User Service: http://localhost:8083
echo.
pause
