USE db_1;
CREATE TABLE Employees
 (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    email VARCHAR(30),
    department VARCHAR(50),
    salary INT,
    city VARCHAR(50)
);

INSERT INTO Employees VALUES
(1, 'Amit Sharma', 'IT', 'amit.sharma@gmail.com', 50000, 'Mumbai'),
(2, 'Neha Verma', 'HR', 'neha.verma@gmail.com', 45000, 'Pune'),
(3, 'Rahul Singh', 'Finance', 'rahul.singh@gmail.com', 60000, 'Delhi'),
(4, 'Priya Mehta', 'IT', 'priya.mehta@gmail.com', 55000, 'Mumbai'),
(5, 'Karan Patel', 'Sales', 'karan.patel@gmail.com', 40000, 'Ahmedabad'),
(6, 'Sneha Iyer', 'HR', 'sneha.iyer@gmail.com', 48000, 'Chennai'),
(7, 'Vikas Gupta', 'Finance', 'vikas.gupta@gmail.com', 62000, 'Delhi'),
(8, 'Anjali Desai', 'IT', 'anjali.desai@gmail.com', 53000, 'Mumbai'),
(9, 'Rohit Kumar', 'Sales', 'rohit.kumar@gmail.com', 42000, 'Patna'),
(10, 'Pooja Nair', 'HR', 'pooja.nair@gmail.com', 47000, 'Kochi'),
(11, 'Arjun Reddy', 'IT', 'arjun.reddy@gmail.com', 58000, 'Hyderabad'),
(12, 'Meera Joshi', 'Finance', 'meera.joshi@gmail.com', 61000, 'Pune'),
(13, 'Suresh Yadav', 'Sales', 'suresh.yadav@gmail.com', 39000, 'Lucknow'),
(14, 'Kavita Singh', 'HR', 'kavita.singh@gmail.com', 46000, 'Delhi'),
(15, 'Nikhil Jain', 'IT', 'nikhil.jain@gmail.com', 57000, 'Jaipur'),
(16, 'Deepika Kapoor', 'Finance', 'deepika.kapoor@gmail.com', 63000, 'Chandigarh'),
(17, 'Manish Tiwari', 'Sales', 'manish.tiwari@gmail.com', 41000, 'Bhopal'),
(18, 'Ritika Shah', 'HR', 'ritika.shah@gmail.com', 49000, 'Ahmedabad'),
(19, 'Aditya Kulkarni', 'IT', 'aditya.kulkarni@gmail.com', 56000, 'Mumbai'),
(20, 'Simran Kaur', 'Finance', 'simran.kaur@gmail.com', 64000, 'Amritsar');
SELECT * FROM Employee;

USE db_1;
SELECT Emp_Dept, SUM(Emp_salary) AS Total_Salary
FROM Employee
GROUP BY Emp_dept;

SELECT city, SUM(EMP_salary) AS MAX_salary
FROM Employee 
GROUP BY city

SELECT City, AVG(salary) AS AVG_salary FROM Employee
GROUP BY City;
 
 SELECT Dept,COUNT(*) AS Total_Emp
 GROUP BY dept;
 
 SELECT Emp_dept,COUNT(*) AS Emp_total FROM employee
 GROUP BY dept HAVING COUNT(*)<3;
 
 SELECT Emp_Dept, COUNT(*) AS employee_Total
 FROM employee
 GROUP BY Emp_dept HAVING COUNT(*) >=5;
 USE db_new;
 SELECT *
 FROM Employee
 WHERE Emp_Salary>(SELECT AVG(Emp_Salary)FROM Employee);

 SELECT AVG(Emp_salary) AS AVG_salary
 FROM Employee;
 
 SELECT * FROM Employee WHERE Emp_city IN ("mumbai","pune");
 
 SELECT *FROM Employee WHERE Emp_city="mumbai"OR Emp_city= "pune";
 
 SELECT * FROM Employee WHERE Emp_salary BETWEEN 35000 AND 55000;
 
 SELECT Emp_Name, Emp_Salary, LEAD(Emp_Salary) OVER (ORDER BY Emp_Salary) AS Previous_Salary FROM Employee;
 
 
 
 
 
 
 
 
 #PRECTICE
 SELECT *
 FROM students_performance_new
 ORDER BY final_score DESC
 LIMIT 6;
 
 


SELECT count(*) Total_students
FROM students_performance_new;


 SELECT COUNT(*) 'MATHEMATICS students'
 FROM students_performance_new
 where Department = 'Mathematics';

SELECT  count(*) 'CS'
 FROM students_performance_new
 where Department = 'CS';
 
 
 SELECT *
 FROM students_performance_new
 where total_score >= 60;
 
 SELECT total_score
 FROM students_performance_new
 where total_score >= 90
 ORDER BY Total_score 
 limit 5;
 

 SELECT Attendance (%)
 FROM students_performance_new
 WHERE 'Attendance(%)' > ;




