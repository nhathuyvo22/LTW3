Write-Host "=== 1. Test GET Products from Product Service (8081) ===" -ForegroundColor Cyan
$products = Invoke-RestMethod -Uri "http://localhost:8081/api/products" -Method Get
$products | Format-Table -Property id, name, price, stockQuantity, categoryName

Write-Host "=== 2. Test POST Create Order from Order Service (8082) ===" -ForegroundColor Cyan
$orderPayload = @{
    customerName = "Nguyen Van A"
    customerEmail = "nguyenvana@gmail.com"
    items = @(
        @{ productId = 1; quantity = 2 },
        @{ productId = 3; quantity = 1 }
    )
} | ConvertTo-Json -Depth 5

$createdOrder = Invoke-RestMethod -Uri "http://localhost:8082/api/orders" -Method Post -ContentType "application/json" -Body $orderPayload
Write-Host "Created Order:" -ForegroundColor Green
$createdOrder | Format-List -Property id, orderNumber, customerName, totalAmount, status
Write-Host "Order Items:" -ForegroundColor Green
$createdOrder.items | Format-Table -Property productId, productName, price, quantity, subtotal

Write-Host "=== 3. Verify stock in Product Service (8081) after Order ===" -ForegroundColor Cyan
$p1 = Invoke-RestMethod -Uri "http://localhost:8081/api/products/1" -Method Get
$p3 = Invoke-RestMethod -Uri "http://localhost:8081/api/products/3" -Method Get
Write-Host "Product 1 ($($p1.name)) stock remaining: $($p1.stockQuantity) (was 50)" -ForegroundColor Yellow
Write-Host "Product 3 ($($p3.name)) stock remaining: $($p3.stockQuantity) (was 100)" -ForegroundColor Yellow
