package com.expense.exceptions;


public class UserNotFound extends RuntimeException {
	
	private String msg;

	public UserNotFound() {
	}

	public UserNotFound(String msg) {
		this.msg = msg;
	}

	public String getMsg() {
		return this.getMsg();
	}
}
