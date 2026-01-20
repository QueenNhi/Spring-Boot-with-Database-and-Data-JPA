package com.example.lab5_spring_form.controller;

import com.example.lab5_spring_form.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

import java.util.HashMap;
import java.util.Map;

@Controller
public class EmployeeController {

    @GetMapping("/add-employee")
    public String showForm(Model model) {
        model.addAttribute("employee", new Employee());

        // Dữ liệu cho Select Box (Phòng ban)
        Map<String, String> depts = new HashMap<>();
        depts.put("CNTT", "Công nghệ thông tin");
        depts.put("NS", "Nhân sự");
        depts.put("KD", "Kinh doanh");
        model.addAttribute("deptList", depts);

        // Dữ liệu cho Checkbox (Kỹ năng)
        Map<String, String> skills = new HashMap<>();
        skills.put("Java", "Java Core");
        skills.put("C#", "C# .Net");
        skills.put("Python", "Python AI");
        model.addAttribute("skillList", skills);

        return "add-employee";
    }

    @PostMapping("/save-employee")
    public String saveEmployee(@ModelAttribute("employee") Employee emp, Model model) {
        model.addAttribute("employee", emp);
        return "result";
    }
}
