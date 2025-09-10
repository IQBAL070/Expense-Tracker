package com.expense.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.expense.entity.Expense;
import com.expense.entity.User;
import com.expense.service.ExpesneService;
import com.expense.service.UserService;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;



@Controller
@RequestMapping("/")
public class ExpenseTracker {
	
	@Autowired
	private UserService userService;
	
	@Autowired
	private ExpesneService expenseServ;
	
	
	
	
	
	
//	method to register the new user with checking for the already register user 
	@PostMapping("/register")
	public String registerUser(User user,Model model) {
		
		boolean saved = userService.save(user);
	
		if(saved) {
			model.addAttribute("succmsg", "Register successfully");
		}
		else
			{model.addAttribute("errmsg", "User Already registered");}
		
		return "register.jsp"; 
	}

	
	
	
	
	
	
//	create a API to login the registered USERS WID PROPER UN & PWD
	
	@PostMapping("/login")
	public String loginUser(HttpServletRequest request,Model model) {
		
		String un= request.getParameter("username");
		String pwd= request.getParameter("password");
		
		boolean login= userService.login(un, pwd);
		if(login) {
			HttpSession session = request.getSession(true);
			session.setAttribute("username", un);
			return "welcome.jsp";
		}
		else {
			model.addAttribute("errmsg", "Invalid credential ");
			return "login.jsp";
		}
		
	}
	
	
	
	
	
	
//	create an API for ADD EXPENSE 
	@PostMapping("/addexp")
	public String addExpense(Expense expense,Model model,HttpServletRequest request){
		
		HttpSession session  = request.getSession(false);
		
		String userName = (String) session.getAttribute("username");
		
		
		User user  = userService.findByUserName(userName);
		
		expense.setUser(user);
				
		Integer eid = expenseServ.saveExpense(expense);
		
		model.addAttribute("succmsg", "expense added succesfully with id : "+eid);
		
		
		return "welcome.jsp";
	}
	
	
	
	
	
//	 DELETE EXPENSE API
	@GetMapping("/delexp")
	public String deleteExp(@RequestParam Integer eid ,Model model) {
		
		String message = expenseServ.deleteExpense(eid);
		model.addAttribute("msg", message);
		
		return "welcome.jsp";
	}
	
	
//	Get EXPENSE BY USERS
	@GetMapping("/explist")
	public String getExpenseByUser(Model model,HttpServletRequest request) {
		HttpSession session = request.getSession(false);
		String userName = (String) session.getAttribute("username");
		User user =  userService.findByUserName(userName);
		
		model.addAttribute("exps", user.getExpenses());
		return "expenseList.jsp";
			
	}
	
	
	
	
//	UPDATE AN EXPENSE USING API 
	@GetMapping("/updexp")
	public String updateExpensePage(@RequestParam Integer eid, Model model) {
		Expense expense = expenseServ.findById(eid);
		model.addAttribute("exp", expense);
		return "updateExpense.jsp";
	}
	
	@PostMapping("/updexp")
	public String updateExpense(Model model,Expense expense) {
		
		String message = expenseServ.updateExpense(expense);
		model.addAttribute("succmsg", message);
		
		return "welcome.jsp";
	}
		
		
//	API FOR USER LOGOUT
	@GetMapping("/logout")
	public String logout(HttpServletRequest request,Model model) {
		
		HttpSession session = request.getSession(false);
		session.invalidate();
		return"login.jsp";
	}
	
	
	
	
	
	
	
	
	
//	ADD EXPENSE PAGE
	@GetMapping("/addexp")
	public String addExpense(Model model){
		model.addAttribute("expense", new Expense());
		return "addExpense.jsp";
		
	}
//	LOGIN PAGE
	@GetMapping("/login")
	public String loginPage(){
	return "login.jsp";
	}
	
//	INDEX PAGE
	@GetMapping("/")
	public String getMethodName() {
		System.out.println("hello");
		return "index.jsp";
	}
	
//	REGISTER PAGE
	@GetMapping("/register")
	public String registerPage(Model model) {
		model.addAttribute("user",new User());
		return "register.jsp";
	}
	
//	INDEX PAGE
	@GetMapping("/index")
	public String indexPage() {
		return "index.jsp";
	}
	
//	WELCOME PAGE
	@GetMapping("/welcome")
	public String welcomePage() {
		return "welcome.jsp";
	}
	
	
	
	
	

}
