package com.expense.service;

import com.expense.entity.Expense;

public interface ExpesneService {

	Integer saveExpense(Expense expense);
	Expense findById(Integer eid);
	String deleteExpense(Integer eid);
	
	String updateExpense(Expense expense);	
}
