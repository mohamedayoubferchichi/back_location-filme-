package com.locationfilms.dto;

public class JwtResponse {
    private String token;
    private String type = "Bearer";
    private UserDto user;
    
    public JwtResponse() {}
    
    public JwtResponse(String token, UserDto user) {
        this.token = token;
        this.user = user;
    }
    
    public JwtResponse(String token, String type, UserDto user) {
        this.token = token;
        this.type = type;
        this.user = user;
    }
    
    public String getToken() { return token; }
    public void setToken(String token) { this.token = token; }
    
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    
    public UserDto getUser() { return user; }
    public void setUser(UserDto user) { this.user = user; }
    
    @Override
    public String toString() {
        return "JwtResponse{" +
                "token='" + token + '\'' +
                ", type='" + type + '\'' +
                ", user=" + user +
                '}';
    }
}

