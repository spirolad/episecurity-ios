package com.episecurity.epibrother.dto.response;

import com.episecurity.epibrother.model.enums.RoleType;

public class AuthResponse {

    private String token;
    private String type = "Bearer";
    private Long id;
    private String username;
    private String fullName;
    private RoleType role;
    private boolean mustChangePassword;

    public AuthResponse() {
    }

    public AuthResponse(String token, Long id, String username, String fullName, RoleType role) {
        this.token = token;
        this.type = "Bearer";
        this.id = id;
        this.username = username;
        this.fullName = fullName;
        this.role = role;
    }

    public AuthResponse(String token, Long id, String username, String fullName, RoleType role,
                        boolean mustChangePassword) {
        this(token, id, username, fullName, role);
        this.mustChangePassword = mustChangePassword;
    }

    public String getToken() {
        return token;
    }

    public void setToken(String token) {
        this.token = token;
    }

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public RoleType getRole() {
        return role;
    }

    public void setRole(RoleType role) {
        this.role = role;
    }

    public boolean isMustChangePassword() {
        return mustChangePassword;
    }

    public void setMustChangePassword(boolean mustChangePassword) {
        this.mustChangePassword = mustChangePassword;
    }
}
