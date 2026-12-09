package com.example.notificationservice.consumer;

import com.example.notificationservice.dto.OrderCreatedEvent;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.stereotype.Component;

@Component
public class OrderNotificationConsumer {

    private static final Logger log = LoggerFactory.getLogger(OrderNotificationConsumer.class);

    @RabbitListener(queues = "${app.rabbitmq.queue}")
    public void handleOrderCreatedEvent(OrderCreatedEvent event) {
        log.info("==================================================");
        log.info("[Notification Service] Nhận sự kiện đơn hàng mới!");
        log.info("Mã đơn hàng : {}", event.orderNumber());
        log.info("Khách hàng  : {} ({})", event.customerName(), event.customerEmail());
        log.info("Tổng tiền   : {} VND", event.totalAmount());
        log.info("Thời gian   : {}", event.orderDate());
        log.info("=> Đã gửi email xác nhận đơn hàng tới {}", event.customerEmail());
        log.info("==================================================");
    }
}
