package com.example.userservice.config;

import com.example.userservice.entity.User;
import com.example.userservice.repository.UserRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class DataInitializer {

    @Bean
    public CommandLineRunner initUserData(UserRepository userRepository) {
        return args -> {
            if (!userRepository.existsByEmail("nguyenvana@gmail.com")) {
                userRepository.save(new User("Nguyen Van A", "nguyenvana@gmail.com", "0901234567", "TP. Ho Chi Minh"));
            }
            if (!userRepository.existsByEmail("tranthib@gmail.com")) {
                userRepository.save(new User("Tran Thi B", "tranthib@gmail.com", "0912345678", "Ha Noi"));
            }
            if (!userRepository.existsByEmail("levanc@gmail.com")) {
                userRepository.save(new User("Le Van C", "levanc@gmail.com", "0987654321", "Da Nang"));
            }
            System.out.println(">>> [User Service] Sample users initialized successfully!");
        };
    }
}
