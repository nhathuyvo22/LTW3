package com.example.orderservice.dto;

public record UserDto(
        Long id,
        String fullName,
        String email,
        String phone,
        String address
) {
}
