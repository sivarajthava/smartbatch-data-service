package com.smartbadge.data.leave;


import org.springframework.data.mongodb.repository.MongoRepository;

import java.util.Optional;

public interface LeaveRepository extends MongoRepository<LeaveDocument, String> {
    Optional<LeaveDocument> findByStaffId(String staffId);
    boolean existsByStaffId(String staffId);
}
