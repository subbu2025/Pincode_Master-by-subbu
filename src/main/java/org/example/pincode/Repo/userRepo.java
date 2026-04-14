package org.example.pincode.Repo;

import org.example.pincode.entity.user;
import org.springframework.data.jpa.repository.JpaRepository;

public interface userRepo extends JpaRepository<user, Long> {

    user findByUsernameAndPassword(String username, String password);

}