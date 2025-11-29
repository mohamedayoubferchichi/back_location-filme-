package com.locationfilms.repository;

import com.locationfilms.entity.User;
import org.springframework.data.mongodb.repository.MongoRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRepository extends MongoRepository<User, String> {
    Optional<User> findByNom(String nom);
    Optional<User> findByEmail(String email);
    boolean existsByNom(String nom);
    boolean existsByEmail(String email);
}

