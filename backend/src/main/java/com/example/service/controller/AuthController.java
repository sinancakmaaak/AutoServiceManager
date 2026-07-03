package com.example.service.controller;

import com.example.service.dto.UserDTO;
import com.example.service.dto.CustomerDTO;
import com.example.service.service.UserService;
import com.example.service.service.CustomerService;
import com.example.service.security.JwtUtil;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
@CrossOrigin(origins = "http://localhost:3000") // Frontend için CORS
public class AuthController {

    private final AuthenticationManager authenticationManager;
    private final UserDetailsService userDetailsService;
    private final JwtUtil jwtUtil;
    private final UserService userService;
    private final CustomerService customerService;

    @GetMapping("/test")
    public ResponseEntity<?> test() {
        System.out.println("Auth test endpoint çağrıldı!");
        return ResponseEntity.ok(Map.of("message", "Auth controller çalışıyor"));
    }
    
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody LoginRequest loginRequest) {
        System.out.println("===== LOGIN ATTEMPT =====");
        System.out.println("Username: " + loginRequest.getUsername());
        System.out.println("Password length: " + (loginRequest.getPassword() != null ? loginRequest.getPassword().length() : "null"));
        
        try {
            System.out.println("1. Authentication başlıyor...");
            
            // Kullanıcıyı doğrula
            Authentication authentication = authenticationManager.authenticate(
                new UsernamePasswordAuthenticationToken(
                    loginRequest.getUsername(),
                    loginRequest.getPassword()
                )
            );
            
            System.out.println("2. Authentication BAŞARILI!");
            System.out.println("3. UserDetails yükleniyor...");

            // JWT token oluştur
            UserDetails userDetails = userDetailsService.loadUserByUsername(loginRequest.getUsername());
            System.out.println("4. UserDetails yüklendi: " + userDetails.getUsername());
            System.out.println("5. Authorities: " + userDetails.getAuthorities());
            
            String role = userDetails.getAuthorities().iterator().next().getAuthority().replace("ROLE_", "");
            System.out.println("6. Role: " + role);
            
            String token = jwtUtil.generateToken(userDetails.getUsername(), role);
            System.out.println("7. JWT Token oluşturuldu: " + (token != null ? "SUCCESS" : "FAILED"));

            // Response oluştur
            Map<String, Object> response = new HashMap<>();
            response.put("token", token);
            response.put("user", Map.of(
                "username", userDetails.getUsername(),
                "roles", userDetails.getAuthorities().stream()
                    .map(auth -> auth.getAuthority().replace("ROLE_", ""))
                    .collect(Collectors.toList())
            ));
            response.put("roles", userDetails.getAuthorities().stream()
                .map(auth -> auth.getAuthority().replace("ROLE_", ""))
                .collect(Collectors.toList()));

            System.out.println("8. Response hazırlandı, gönderiliyor...");
            return ResponseEntity.ok(response);
        } catch (Exception e) {
            System.out.println("LOGIN HATASI: " + e.getMessage());
            e.printStackTrace();
            Map<String, String> error = new HashMap<>();
            error.put("message", "Kullanıcı adı veya şifre hatalı: " + e.getMessage());
            return ResponseEntity.status(401).body(error);
        }
    }

    @PostMapping("/register")
    public ResponseEntity<?> register(@RequestBody RegisterRequest registerRequest) {
        System.out.println("===== REGISTER ENDPOINT ÇAĞRILDI =====");
        System.out.println("Username: " + registerRequest.getUsername());
        System.out.println("Email: " + registerRequest.getEmail());
        System.out.println("Role: " + registerRequest.getRole());
        
        try {
            // Kullanıcı zaten var mı kontrol et
            if (userService.existsByUsername(registerRequest.getUsername())) {
                Map<String, String> error = new HashMap<>();
                error.put("message", "Bu kullanıcı adı zaten kullanılıyor");
                return ResponseEntity.status(400).body(error);
            }

            // Role'e göre kullanıcı oluştur
            UserDTO createdUser = null;
            
            if ("Customer".equals(registerRequest.getRole())) {
                // Customer için stored procedure ile direkt kayıt
                createdUser = userService.createUserWithRole(
                    registerRequest.getUsername(),
                    registerRequest.getPassword(),
                    registerRequest.getRole(),
                    registerRequest.getFirstName() + " " + registerRequest.getLastName(),
                    registerRequest.getEmail(),
                    registerRequest.getPhone()
                );
            } else {
                // Diğer roller için stored procedure ile kayıt
                createdUser = userService.createUserWithRole(
                    registerRequest.getUsername(),
                    registerRequest.getPassword(),
                    registerRequest.getRole(),
                    null, // FullName - ServiceManager ve Mechanic için opsiyonel
                    null, // Email - ServiceManager için opsiyonel
                    null  // Phone - opsiyonel
                );
            }

            Map<String, Object> response = new HashMap<>();
            response.put("message", "Kayıt başarılı");
            response.put("user", Map.of(
                "username", createdUser.getUsername(),
                "userId", createdUser.getUserID()
            ));
            
            return ResponseEntity.ok(response);
            
        } catch (Exception e) {
            System.out.println("Register hatası: " + e.getMessage());
            e.printStackTrace();
            Map<String, String> error = new HashMap<>();
            error.put("message", "Kayıt sırasında hata: " + e.getMessage());
            return ResponseEntity.status(400).body(error);
        }
    }

    @PostMapping("/refresh")
    public ResponseEntity<?> refresh(@RequestHeader("Authorization") String authHeader) {
        try {
            String token = authHeader.substring(7); // "Bearer " kısmını çıkar
            if (jwtUtil.validateToken(token)) {
                String username = jwtUtil.getUsername(token);
                String role = jwtUtil.getRole(token);
                String newToken = jwtUtil.generateToken(username, role);
                
                Map<String, String> response = new HashMap<>();
                response.put("token", newToken);
                return ResponseEntity.ok(response);
            } else {
                Map<String, String> error = new HashMap<>();
                error.put("message", "Token geçersiz");
                return ResponseEntity.status(401).body(error);
            }
        } catch (Exception e) {
            Map<String, String> error = new HashMap<>();
            error.put("message", "Token yenilenemedi");
            return ResponseEntity.status(401).body(error);
        }
    }

    // Login request DTO
    public static class LoginRequest {
        private String username;
        private String password;

        public String getUsername() { return username; }
        public void setUsername(String username) { this.username = username; }
        public String getPassword() { return password; }
        public void setPassword(String password) { this.password = password; }
    }
    
    // Register request DTO
    public static class RegisterRequest {
        private String username;
        private String email;
        private String firstName;
        private String lastName;
        private String password;
        private String role;
        private String phone;

        public String getUsername() { return username; }
        public void setUsername(String username) { this.username = username; }
        public String getEmail() { return email; }
        public void setEmail(String email) { this.email = email; }
        public String getFirstName() { return firstName; }
        public void setFirstName(String firstName) { this.firstName = firstName; }
        public String getLastName() { return lastName; }
        public void setLastName(String lastName) { this.lastName = lastName; }
        public String getPassword() { return password; }
        public void setPassword(String password) { this.password = password; }
        public String getRole() { return role; }
        public void setRole(String role) { this.role = role; }
        public String getPhone() { return phone; }
        public void setPhone(String phone) { this.phone = phone; }
    }
} 