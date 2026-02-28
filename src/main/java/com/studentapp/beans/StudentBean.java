package com.studentapp.beans;

import java.io.Serializable;

public class StudentBean implements Serializable {
    private String name;
    private String birthDate;
    
    public StudentBean() {
        this.name = "";
        this.birthDate = "";
    }
    
    // Getter y Setter para name
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    // Getter y Setter para birthDate
    public String getBirthDate() {
        return birthDate;
    }
    
    public void setBirthDate(String birthDate) {
        this.birthDate = birthDate;
    }
    
    // Método para calcular edad
    public int calculateAge() {
        if (birthDate == null || birthDate.isEmpty()) {
            return 0;
        }
        
        try {
            String[] parts = birthDate.split("-");
            int year = Integer.parseInt(parts[0]);
            int month = Integer.parseInt(parts[1]);
            int day = Integer.parseInt(parts[2]);
            
            java.util.Calendar today = java.util.Calendar.getInstance();
            int currentYear = today.get(java.util.Calendar.YEAR);
            int currentMonth = today.get(java.util.Calendar.MONTH) + 1;
            int currentDay = today.get(java.util.Calendar.DAY_OF_MONTH);
            
            int age = currentYear - year;
            if (currentMonth < month || (currentMonth == month && currentDay < day)) {
                age--;
            }
            return age;
        } catch (Exception e) {
            return 0;
        }
    }
}