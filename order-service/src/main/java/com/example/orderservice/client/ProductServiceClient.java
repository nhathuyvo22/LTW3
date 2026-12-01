package com.example.orderservice.client;

import com.example.orderservice.dto.ProductDto;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.RestTemplate;

@Component
public class ProductServiceClient {

    private final RestTemplate restTemplate;
    private final String productServiceUrl;

    public ProductServiceClient(RestTemplate restTemplate, @Value("${product.service.url}") String productServiceUrl) {
        this.restTemplate = restTemplate;
        this.productServiceUrl = productServiceUrl;
    }

    public ProductDto getProductById(Long productId) {
        try {
            String url = productServiceUrl + "/" + productId;
            return restTemplate.getForObject(url, ProductDto.class);
        } catch (HttpClientErrorException.NotFound ex) {
            throw new RuntimeException("Product not found with id: " + productId);
        } catch (Exception ex) {
            throw new RuntimeException("Failed to call Product Service: " + ex.getMessage());
        }
    }

    public void reduceStock(Long productId, Integer quantity) {
        try {
            String url = productServiceUrl + "/" + productId + "/reduce-stock?quantity=" + quantity;
            restTemplate.put(url, null);
        } catch (Exception ex) {
            throw new RuntimeException("Failed to reduce stock for product id " + productId + ": " + ex.getMessage());
        }
    }
}
