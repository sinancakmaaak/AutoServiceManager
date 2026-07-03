// src/main/java/com/example/service/service/UserService.java
package com.example.service.service;

import com.example.service.dto.UserDTO;
import com.example.service.entity.User;
import com.example.service.entity.Role;
import com.example.service.repository.UserRepository;
import com.example.service.repository.RoleRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Set;
import java.util.HashSet;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class UserService {
    private final UserRepository repo;
    private final RoleRepository roleRepo;
    private final PasswordEncoder passwordEncoder;

    private UserDTO toDto(User u) {
        return UserDTO.builder()
            .userID(u.getUserID())
            .username(u.getUsername())
            .roles(
                u.getRoles().stream()
                 .map(r -> r.getRoleName())         // ← lambda ile rol adı alın
                 .collect(Collectors.toSet())
            )
            .build();
    }

    public UserDTO create(UserDTO dto) {
        Integer id = repo.spAddUser(dto.getUsername(), passwordEncoder.encode(dto.getPassword()));
        return toDto(repo.spGetUserById(id));
    }
    
    // Register için özel method
    public UserDTO createWithRoles(String username, String password, Set<String> roleNames) {
        // 1. User oluştur
        Integer userId = repo.spAddUser(username, passwordEncoder.encode(password));
        
        // 2. Rolleri bul ve ata
        User user = repo.spGetUserById(userId);
        Set<Role> roles = new HashSet<>();
        
        for (String roleName : roleNames) {
            // Role ismine göre rolü bul (JPA repository kullanarak)
            Optional<Role> roleOpt = roleRepo.findByRoleName(roleName);
            if (roleOpt.isPresent()) {
                roles.add(roleOpt.get());
            }
        }
        
        // 3. Rolleri ata ve kaydet
        user.setRoles(roles);
        User savedUser = repo.save(user);
        
        return toDto(savedUser);
    }

    public List<UserDTO> listAll() {
        return repo.spListUsers().stream()
                   .map(this::toDto)
                   .collect(Collectors.toList());
    }

    public UserDTO getById(Integer id) {
        return toDto(repo.spGetUserById(id));
    }
    
    // Register için ek metodlar
    public boolean existsByUsername(String username) {
        return repo.findByUsername(username).isPresent();
    }
    
    @Transactional
    public UserDTO createUser(String username, String password, String roleName) {
        try {
            // sp_NoHashRegister stored procedure'ünü çağır (düz metin şifre)
            repo.callNoHashRegisterProcedure(username, password, roleName, null, null, null);
            
            // Oluşturulan kullanıcıyı username ile bul
            Optional<User> userOpt = repo.findByUsername(username);
            if (userOpt.isPresent()) {
                return toDto(userOpt.get());
            } else {
                throw new RuntimeException("Kullanıcı oluşturuldu ancak bulunamadı");
            }
        } catch (Exception e) {
            throw new RuntimeException("Kullanıcı oluşturma hatası: " + e.getMessage(), e);
        }
    }
    
    @Transactional
    public UserDTO createUserWithCustomer(String username, String password, Integer customerId) {
        try {
            // sp_NoHashRegister stored procedure'ünü çağır (düz metin şifre)
            repo.callNoHashRegisterProcedure(username, password, "Customer", null, null, null);
            
            // Oluşturulan kullanıcıyı username ile bul
            Optional<User> userOpt = repo.findByUsername(username);
            if (userOpt.isPresent()) {
                User savedUser = userOpt.get();
                
                // Customer ID'yi güncelle
                savedUser.setCustomerID(customerId);
                savedUser = repo.save(savedUser);
                
                return toDto(savedUser);
            } else {
                throw new RuntimeException("Kullanıcı oluşturuldu ancak bulunamadı");
            }
        } catch (Exception e) {
            throw new RuntimeException("Kullanıcı oluşturma hatası: " + e.getMessage(), e);
        }
    }
    
    @Transactional
    public UserDTO createUserWithRole(String username, String password, String roleName, 
                                     String fullName, String email, String phone) {
        try {
            System.out.println("===== REGISTER DEBUG (NO HASH) =====");
            System.out.println("Username: " + username);
            System.out.println("Password: " + password);  // Düz metin
            System.out.println("Role: " + roleName);
            
            // sp_NoHashRegister stored procedure'ünü çağır (düz metin şifre)
            repo.callNoHashRegisterProcedure(username, password, roleName, fullName, email, phone);
            
            // Oluşturulan kullanıcıyı username ile bul
            Optional<User> userOpt = repo.findByUsername(username);
            if (userOpt.isPresent()) {
                System.out.println("User created successfully: " + userOpt.get().getUsername());
                return toDto(userOpt.get());
            } else {
                throw new RuntimeException("Kullanıcı oluşturuldu ancak bulunamadı");
            }
        } catch (Exception e) {
            System.out.println("Register error: " + e.getMessage());
            e.printStackTrace();
            throw new RuntimeException("Kullanıcı oluşturma hatası: " + e.getMessage(), e);
        }
    }
}
