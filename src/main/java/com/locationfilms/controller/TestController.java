package com.locationfilms.controller;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api")
@Tag(name = "Test", description = "API de test")
@CrossOrigin(origins = "http://localhost:3000")
public class TestController {
    
    @GetMapping("/test")
    @Operation(summary = "Test de l'API")
    public ResponseEntity<Map<String, Object>> test() {
        return ResponseEntity.ok(Map.of(
            "message", "API fonctionne correctement",
            "timestamp", new java.util.Date()
        ));
    }
}

