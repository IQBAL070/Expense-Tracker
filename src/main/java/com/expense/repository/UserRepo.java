package com.expense.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.expense.entity.User;

public interface UserRepo extends JpaRepository<User, Integer>{



	
	Optional<User> findByUserName(String userName);


	Optional<User> findByUserNameAndPassword(String userName, String password);
	
	

}
