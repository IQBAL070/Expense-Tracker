package com.expense.service;

import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.expense.entity.User;
import com.expense.exceptions.UserNotFound;
import com.expense.repository.UserRepo;

@Service
public class UserServiceImpl implements UserService {

@Autowired
private UserRepo userRep;


//method to save an user info into database
	@Override
	public boolean save(User user) {
		
		Optional<User> opt = userRep.findByUserName(user.getUserName());
		if(opt.isEmpty()) {
			userRep.save(user);
			return true;
		}
		
		return false;
	}

	

//	method to find to correct user-name and password 
	public boolean login(String un, String pwd) {
		return userRep.findByUserNameAndPassword(un, pwd).isPresent();
	}


//method to find User by user-name
	@Override
	public User findByUserName(String userName) {
		return userRep.findByUserName(userName).orElseThrow(() -> new UserNotFound("User Not Registered"));
	}
	
	


	

}
