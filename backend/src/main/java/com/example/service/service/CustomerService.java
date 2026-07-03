// src/main/java/com/example/service/service/CustomerService.java
package com.example.service.service;

import com.example.service.dto.CustomerDTO;
import com.example.service.entity.Customer;
import com.example.service.repository.CustomerRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
@Transactional
public class CustomerService {
    private final CustomerRepository repo;

    private CustomerDTO toDto(Customer c) {
        return CustomerDTO.builder()
            .customerID(c.getCustomerID())
            .fullName(c.getFullName())
            .email(c.getEmail())
            .phone(c.getPhone())
            .createdAt(c.getCreatedAt())
            .build();
    }

    public CustomerDTO create(CustomerDTO dto) {
        // Stored procedure yerine JPA save kullan
        Customer customer = new Customer();
        customer.setFullName(dto.getFullName());
        customer.setEmail(dto.getEmail());
        customer.setPhone(dto.getPhone());
        // CreatedAt zorunlu - şimdi set et
        customer.setCreatedAt(java.time.LocalDateTime.now());
        
        Customer saved = repo.save(customer);
        return toDto(saved);
    }

    @Transactional(readOnly = true)
    public List<CustomerDTO> listAll() {
        return repo.spListCustomers().stream().map(this::toDto).collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public CustomerDTO getById(Integer id) {
        return toDto(repo.spGetCustomerById(id));
    }

    public CustomerDTO update(Integer id, CustomerDTO dto) {
        repo.spUpdateCustomer(
            id,
            dto.getFullName(),
            dto.getEmail(),
            dto.getPhone(),
            null // tcNo not available in DTO
        );
        return toDto(repo.spGetCustomerById(id));
    }

    public void delete(Integer id) {
        repo.spDeleteCustomer(id);
    }
}
