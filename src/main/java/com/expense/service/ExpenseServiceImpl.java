package com.expense.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.expense.entity.Expense;
import com.expense.repository.ExpenseRepo;

@Service
public class ExpenseServiceImpl implements ExpesneService {

	@Autowired
	private ExpenseRepo expenseRepo;
	
	
	
	@Override
	public Integer saveExpense(Expense expense) {
	return	expenseRepo.save(expense).getEid();
	}



	@Override
	public Expense findById(Integer eid) {
		return expenseRepo.findById(eid).get();
	}			
	
	
	public String deleteExpense(Integer eid) {
		
		expenseRepo.deleteById(eid);
		return "Deleted Successfully";	
	}



	@Override
	public String updateExpense(Expense expense) {

		Expense exp = findById(expense.getEid());
		exp.setName(expense.getName());
		exp.setDesciption(expense.getDesciption());
		exp.setAmount(expense.getAmount());
		expenseRepo.save(exp);
		
		return "Updated Successfully";
	}



	
	
	

	
	
}
