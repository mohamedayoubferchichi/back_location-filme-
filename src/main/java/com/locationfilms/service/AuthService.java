package com.locationfilms.service;

import com.locationfilms.dto.JwtResponse;
import com.locationfilms.dto.LoginRequest;
import com.locationfilms.dto.RegisterRequest;
import com.locationfilms.dto.UserDto;
import com.locationfilms.entity.User;
import com.locationfilms.config.JwtUtil;
import com.locationfilms.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
public class AuthService {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private JwtUtil jwtUtil;

    @Autowired
    private PasswordEncoder passwordEncoder;

    public JwtResponse register(RegisterRequest request) {
        if (!request.getPassword().equals(request.getConfirmPassword())) {
            throw new RuntimeException("Les mots de passe ne correspondent pas");
        }

        if (userRepository.existsByNom(request.getNom())) {
            throw new RuntimeException("Nom d'utilisateur déjà pris");
        }

        if (request.getEmail() != null && !request.getEmail().isEmpty()) {
            if (userRepository.existsByEmail(request.getEmail())) {
                throw new RuntimeException("Email déjà utilisé");
            }
        }

        User user = new User();
        user.setNom(request.getNom());
        user.setMotDePasse(passwordEncoder.encode(request.getPassword()));
        user.setEmail(request.getEmail());
        user.setPrenom(request.getPrenom());
        user.setTelephone(request.getTelephone());
        user.setAdresse(request.getAdresse());
        user.setRole("client");

        user = userRepository.save(user);

        String token = jwtUtil.generateToken(user.getNom(), user.getRole());

        return new JwtResponse(token, convertToDto(user));
    }

    public JwtResponse login(LoginRequest request) {
        User user = userRepository.findByNom(request.getNom())
                .orElseThrow(() -> new RuntimeException("Nom ou mot de passe incorrect"));

        if (!passwordEncoder.matches(request.getPassword(), user.getMotDePasse())) {
            throw new RuntimeException("Nom ou mot de passe incorrect");
        }

        String token = jwtUtil.generateToken(user.getNom(), user.getRole());

        return new JwtResponse(token, convertToDto(user));
    }

    public JwtResponse adminLogin(LoginRequest request) {
        User user = userRepository.findByNom(request.getNom())
                .orElseThrow(() -> new RuntimeException("Admin non trouvé"));

        if (!user.getRole().equals("admin")) {
            throw new RuntimeException("Accès admin requis");
        }

        if (!passwordEncoder.matches(request.getPassword(), user.getMotDePasse())) {
            throw new RuntimeException("Nom ou mot de passe incorrect");
        }

        String token = jwtUtil.generateToken(user.getNom(), user.getRole());

        return new JwtResponse(token, convertToDto(user));
    }

    private UserDto convertToDto(User user) {
        UserDto dto = new UserDto();
        dto.setId(user.getId());
        dto.setNom(user.getNom());
        dto.setEmail(user.getEmail());
        dto.setPrenom(user.getPrenom());
        dto.setTelephone(user.getTelephone());
        dto.setAdresse(user.getAdresse());
        dto.setRole(user.getRole());
        dto.setCreatedAt(user.getCreatedAt());
        return dto;
    }
}
