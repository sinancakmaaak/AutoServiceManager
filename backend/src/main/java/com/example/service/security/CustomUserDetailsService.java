// src/main/java/com/example/service/security/CustomUserDetailsService.java
package com.example.service.security;

import com.example.service.entity.User;
import com.example.service.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.*;
import org.springframework.stereotype.Service;

import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class CustomUserDetailsService implements UserDetailsService {

    private final UserRepository userRepo;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        System.out.println("===== LOADING USER: " + username + " =====");
        
        User user = userRepo.findByUsername(username)
            .orElseThrow(() -> new UsernameNotFoundException("User not found: " + username));

        var authorities = user.getRoles().stream()
            .map(r -> new SimpleGrantedAuthority("ROLE_" + r.getRoleName()))
            .collect(Collectors.toList());

        // PasswordHash'i direkt string olarak kullan (NoOpPasswordEncoder için)
        String password = new String(user.getPasswordHash());
        
        System.out.println("User found: " + user.getUsername());
        System.out.println("Password from DB: " + password);
        System.out.println("Authorities: " + authorities);
        
        return new org.springframework.security.core.userdetails.User(
            user.getUsername(),
            password,
            authorities
        );
    }
}
