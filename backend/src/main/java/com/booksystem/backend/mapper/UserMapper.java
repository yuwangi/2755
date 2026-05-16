package com.booksystem.backend.mapper;

import com.booksystem.backend.entity.User;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface UserMapper {
    User findByUsername(String username);
    void updatePassword(User user);
}
