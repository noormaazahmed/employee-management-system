package com.ems.servlet;

import com.ems.dao.EmployeeDAO;
import com.ems.model.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/viewEmployee")
public class ViewEmployeeServlet extends HttpServlet {

    private EmployeeDAO dao = new EmployeeDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Employee> list = dao.getAllEmployees();
        request.setAttribute("employees", list);
        request.getRequestDispatcher("employeeList.jsp").forward(request, response);
    }
}