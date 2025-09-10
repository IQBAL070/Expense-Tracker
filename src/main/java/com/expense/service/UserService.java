package com.expense.service;

import com.expense.entity.User;

public interface UserService {
	
	boolean save(User user);

	boolean login(String userName, String password);

	User findByUserName(String userName);
	

}
