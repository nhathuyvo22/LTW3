Write-Host "=== 1. Check Eureka Registry (8761) ===" -ForegroundColor Cyan
try {
    $eureka = Invoke-RestMethod -Uri "http://localhost:8761/eureka/apps" -Method Get -Headers @{ Accept = "application/json" }
    $eureka.applications.application | ForEach-Object {
        [PSCustomObject]@{
            Service   = $_.name
            Instances = ($_.instance | Measure-Object).Count
            Status    = ($_.instance | ForEach-Object { $_.status }) -join ", "
            Ports     = ($_.instance | ForEach-Object { $_.port.'$' }) -join ", "
        }
    } | Format-Table -AutoSize
} catch {
    Write-Host "Cannot reach Eureka Server: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "=== 2. Test GET Users from User Service (8083) ===" -ForegroundColor Cyan
$users = Invoke-RestMethod -Uri "http://localhost:8083/api/users" -Method Get
$users | Format-Table -Property id, fullName, email

Write-Host "=== 3. Test GET Products from Product Service (8081) ===" -ForegroundColor Cyan
$products = Invoke-RestMethod -Uri "http://localhost:8081/api/products" -Method Get
$products | Format-Table -Property id, name, price, stockQuantity, categoryName

Write-Host "=== 4. Test POST Create Order from Order Service (8082) ===" -ForegroundColor Cyan
$userId = if ($users.Count -gt 0) { $users[0].id } else { 1 }
$p1Before = Invoke-RestMethod -Uri "http://localhost:8081/api/products/1" -Method Get
$p3Before = Invoke-RestMethod -Uri "http://localhost:8081/api/products/3" -Method Get

$orderPayload = @{
    userId = $userId
    items = @(
        @{ productId = 1; quantity = 2 },
        @{ productId = 3; quantity = 1 }
    )
} | ConvertTo-Json -Depth 5

$createdOrder = Invoke-RestMethod -Uri "http://localhost:8082/api/orders" -Method Post -ContentType "application/json" -Body $orderPayload
Write-Host "Created Order:" -ForegroundColor Green
$createdOrder | Format-List -Property id, orderNumber, userId, customerName, customerEmail, totalAmount, status
Write-Host "Order Items:" -ForegroundColor Green
$createdOrder.items | Format-Table -Property productId, productName, price, quantity, subtotal

Write-Host "=== 5. Verify stock in Product Service (8081) after Order ===" -ForegroundColor Cyan
$p1After = Invoke-RestMethod -Uri "http://localhost:8081/api/products/1" -Method Get
$p3After = Invoke-RestMethod -Uri "http://localhost:8081/api/products/3" -Method Get
Write-Host "Product 1 ($($p1After.name)) stock remaining: $($p1After.stockQuantity) (was $($p1Before.stockQuantity))" -ForegroundColor Yellow
Write-Host "Product 3 ($($p3After.name)) stock remaining: $($p3After.stockQuantity) (was $($p3Before.stockQuantity))" -ForegroundColor Yellow

Write-Host "=== 6. Check Notification Service logs for RabbitMQ event ===" -ForegroundColor Cyan
Write-Host "Run: docker logs notification-service --tail 25" -ForegroundColor DarkGray
