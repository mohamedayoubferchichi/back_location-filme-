package com.locationfilms.service;

import com.locationfilms.dto.UserDto;
import com.locationfilms.entity.User;
import com.locationfilms.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
public class UserService {
    
    @Autowired
    private UserRepository userRepository;
    
    public List<UserDto> getAllUsers() {
        return userRepository.findAll().stream()
                .map(this::convertToDto)
                .collect(Collectors.toList());
    }
    
    public Optional<UserDto> getUserById(String id) {
        return userRepository.findById(id)
                .map(this::convertToDto);
    }
    
    public UserDto updateUser(String id, UserDto userDto) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Utilisateur non trouvé"));
        
        if (userDto.getNom() != null) {
            if (!userDto.getNom().equals(user.getNom()) && userRepository.existsByNom(userDto.getNom())) {
                throw new RuntimeException("Nom d'utilisateur déjà pris");
            }
            user.setNom(userDto.getNom());
        }
        
        if (userDto.getEmail() != null) {
            if (!userDto.getEmail().equals(user.getEmail()) && userRepository.existsByEmail(userDto.getEmail())) {
                throw new RuntimeException("Email déjà utilisé");
            }
            user.setEmail(userDto.getEmail());
        }
        
        if (userDto.getPrenom() != null) user.setPrenom(userDto.getPrenom());
        if (userDto.getTelephone() != null) user.setTelephone(userDto.getTelephone());
        if (userDto.getAdresse() != null) user.setAdresse(userDto.getAdresse());
        if (userDto.getRole() != null) user.setRole(userDto.getRole());
        
        user = userRepository.save(user);
        return convertToDto(user);
    }
    
    public void deleteUser(String id) {
        if (userRepository.findById(id).isEmpty()) {
            throw new RuntimeException("Utilisateur non trouvé");
        }
        userRepository.deleteById(id);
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
