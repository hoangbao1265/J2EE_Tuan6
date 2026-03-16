package com.example.demo.config;

import com.example.demo.model.Account;
import com.example.demo.model.Role;
import com.example.demo.repository.AccountRepository;
import com.example.demo.repository.RoleRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.util.HashSet;
import java.util.Set;

@Component
public class DatabaseSeeder implements CommandLineRunner {

    @Autowired
    private AccountRepository accountRepository;

    @Autowired
    private RoleRepository roleRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    public void run(String... args) throws Exception {
        // Tạo Role nếu chưa có
        if (roleRepository.count() == 0) {
            Role roleAdmin = new Role();
            roleAdmin.setName("ROLE_ADMIN");
            roleRepository.save(roleAdmin);

            Role roleUser = new Role();
            roleUser.setName("ROLE_USER");
            roleRepository.save(roleUser);
        }

        // Cập nhật hoặc tạo Account admin
        Role adminRole = roleRepository.findByName("ROLE_ADMIN");
        if (adminRole != null) {
            Account admin = accountRepository.findByLoginName("admin").orElse(new Account());
            admin.setLogin_name("admin");
            admin.setPassword(passwordEncoder.encode("123456"));
            Set<Role> roles = new HashSet<>();
            roles.add(adminRole);
            admin.setRoles(roles);
            accountRepository.save(admin);
        }
        
        // Cập nhật hoặc tạo Account user1
        Role userRole = roleRepository.findByName("ROLE_USER");
        if (userRole != null) {
            Account user = accountRepository.findByLoginName("user1").orElse(new Account());
            user.setLogin_name("user1");
            user.setPassword(passwordEncoder.encode("123456"));
            Set<Role> roles = new HashSet<>();
            roles.add(userRole);
            user.setRoles(roles);
            accountRepository.save(user);
        }
    }
}
