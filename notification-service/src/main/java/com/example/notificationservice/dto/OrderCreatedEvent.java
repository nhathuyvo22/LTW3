package com.example.notificationservice.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public record OrderCreatedEvent(
        Long orderId,
        String orderNumber,
        Long userId,
        String customerName,
        String customerEmail,
        BigDecimal totalAmount,
        LocalDateTime orderDate
) {
}
