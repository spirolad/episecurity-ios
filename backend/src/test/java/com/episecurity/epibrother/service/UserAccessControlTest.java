package com.episecurity.epibrother.service;

import com.episecurity.epibrother.model.entity.User;
import com.episecurity.epibrother.model.enums.RoleType;
import com.episecurity.epibrother.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class UserAccessControlTest {

    private UserService userService;
    private User alice;
    private User bob;
    private User manager;
    private User admin;
    private User stranger;

    @BeforeEach
    void setUp() {
        UserRepository repo = mock(UserRepository.class);
        userService = new UserService(repo, new BCryptPasswordEncoder());

        manager = user(2L, "manager", RoleType.MANAGER, null);
        admin = user(3L, "admin", RoleType.ADMIN, null);
        alice = user(1L, "alice", RoleType.EMPLOYEE, manager);
        bob = user(4L, "bob", RoleType.EMPLOYEE, manager);
        User otherManager = user(5L, "other_manager", RoleType.MANAGER, null);
        stranger = user(6L, "stranger", RoleType.EMPLOYEE, otherManager);

        List<User> all = List.of(alice, manager, admin, bob, otherManager, stranger);
        when(repo.findAll()).thenReturn(all);
        for (User u : all) {
            when(repo.findByUsername(u.getUsername())).thenReturn(Optional.of(u));
            when(repo.findById(u.getId())).thenReturn(Optional.of(u));
        }
        when(repo.findByManagerId(2L)).thenReturn(List.of(alice, bob));
        when(repo.findByManagerId(5L)).thenReturn(List.of(stranger));
    }

    private User user(Long id, String username, RoleType role, User manager) {
        User u = new User(username, "pwd", role, username);
        u.setId(id);
        u.setManager(manager);
        return u;
    }

    @Test
    void employeeCannotReadProfileOutsideHisTeam() {
        ResponseStatusException ex = assertThrows(ResponseStatusException.class,
                () -> userService.getUserByIdAuthorized(stranger.getId(), "alice"));
        assertEquals(404, ex.getStatusCode().value());
    }

    @Test
    void employeeCanReadSelfColleagueManagerAndAdmin() {
        assertEquals("alice", userService.getUserByIdAuthorized(1L, "alice").getUsername());
        assertEquals("bob", userService.getUserByIdAuthorized(4L, "alice").getUsername());
        assertEquals("manager", userService.getUserByIdAuthorized(2L, "alice").getUsername());
        assertEquals("admin", userService.getUserByIdAuthorized(3L, "alice").getUsername());
    }

    @Test
    void adminCanReadAnyProfile() {
        assertEquals("stranger", userService.getUserByIdAuthorized(6L, "admin").getUsername());
    }
}
