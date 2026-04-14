package org.example.pincode.Repo;

import org.example.pincode.entity.Pincodes;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PincodeRepo extends JpaRepository<Pincodes,Long> {
}
