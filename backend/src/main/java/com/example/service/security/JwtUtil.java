// File: C:\Users\sinan\Masaüstü\service\src\main\java\com\example\service\security\JwtUtil.java
package com.example.service.security;

import io.jsonwebtoken.*;
import io.jsonwebtoken.io.Decoders;
import io.jsonwebtoken.security.Keys;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.security.Key;
import java.util.Date;

@Component
public class JwtUtil {

    // Base64 olarak encode edilmiş en az 256 bit (32 byte) uzunluğunda bir secret
    @Value("${jwt.secret}")
    private String base64Secret;

    // Token geçerlilik süresi (ms)
    @Value("${jwt.expiration}")
    private long expirationMs;

    // Secret’ı Key’e dönüştüren yardımcı
    private Key getSigningKey() {
        byte[] keyBytes = Decoders.BASE64.decode(base64Secret);
        return Keys.hmacShaKeyFor(keyBytes);
    }

    /** 
     * Yeni JWT oluşturur.
     * @param username Kullanıcı adı (subject)
     * @param role Rol bilgisi (claim)
     * @return Signed JWT string
     */
    public String generateToken(String username, String role) {
        Date now = new Date();
        Date expiry = new Date(now.getTime() + expirationMs);

        return Jwts.builder()
                .setSubject(username)
                .claim("role", role)
                .setIssuedAt(now)
                .setExpiration(expiry)
                .signWith(getSigningKey(), SignatureAlgorithm.HS256)
                .compact();
    }

    /**
     * Gelen JWT’nin imzasını ve süresini doğrular.
     */
    public boolean validateToken(String token) {
        try {
            Jwts.parserBuilder()
                .setSigningKey(getSigningKey())
                .build()
                .parseClaimsJws(token);
            return true;
        } catch (JwtException | IllegalArgumentException ex) {
            // loglama yapabilirsiniz: log.error("Invalid JWT: {}", ex.getMessage());
            return false;
        }
    }

    /** 
     * Token’dan subject (username) bilgisini okur.
     */
    public String getUsername(String token) {
        Claims claims = Jwts.parserBuilder()
                             .setSigningKey(getSigningKey())
                             .build()
                             .parseClaimsJws(token)
                             .getBody();
        return claims.getSubject();
    }

    /** 
     * Token’dan rol bilgisini okur.
     */
    public String getRole(String token) {
        Claims claims = Jwts.parserBuilder()
                             .setSigningKey(getSigningKey())
                             .build()
                             .parseClaimsJws(token)
                             .getBody();
        return claims.get("role", String.class);
    }
}
