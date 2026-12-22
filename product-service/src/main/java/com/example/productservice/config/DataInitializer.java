package com.example.productservice.config;

import com.example.productservice.entity.Category;
import com.example.productservice.entity.Product;
import com.example.productservice.repository.CategoryRepository;
import com.example.productservice.repository.ProductRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.math.BigDecimal;

@Configuration
public class DataInitializer {

    @Bean
    public CommandLineRunner initProductData(CategoryRepository categoryRepository, ProductRepository productRepository) {
        return args -> {
            if (categoryRepository.count() > 0 || productRepository.count() > 0) {
                System.out.println(">>> [Product Service] Data already exists, skipping sample data initialization.");
                return;
            }

            Category electronics = categoryRepository.save(new Category("Electronics", "Thiết bị điện tử"));
            Category accessories = categoryRepository.save(new Category("Accessories", "Phụ kiện công nghệ"));

            productRepository.save(new Product("iPhone 15 Pro Max", "Apple Smartphone 256GB", new BigDecimal("29990000"), 50, electronics));
            productRepository.save(new Product("MacBook Pro M3", "Apple Laptop 14 inch", new BigDecimal("45990000"), 30, electronics));
            productRepository.save(new Product("Chuột Logitech MX Master 3S", "Chuột không dây công thái học", new BigDecimal("2490000"), 100, accessories));
            productRepository.save(new Product("Bàn phím cơ Keychron K2", "Bàn phím cơ Bluetooth", new BigDecimal("1890000"), 80, accessories));

            System.out.println(">>> [Product Service] Sample data initialized successfully!");
        };
    }
}
