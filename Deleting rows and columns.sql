USE company;
SELECT * FROM employee2;
CREATE TABLE employee2(
	employee_id INT  PRIMARY KEY,
    name  VARCHAR(100) NOT NULL,
    position VARCHAR(50),
    department VARCHAR(50),
    hire_date DATE,
    salary NUMERIC(10,2)
);

INSERT INTO employee2(employee_id, name,position,department, hire_date, salary)
	VALUE
    (101, 'Rachit Joshi', 'Backend Developer', 'Software Engineer', '2025-07-10', 1200000),
    (102, 'Ansh Sisodia', 'Data Analyst', 'Data Science', '2025-07-10', 1500000),
    (103, 'Vansh kumar Baliyan', 'Software Developer', 'SDE', '2025-07-10', 1400000),
    (104, 'Manish Kashyap', 'Data Scientist', 'Data Science', '2025-07-10', 2000000);
    
    
    
    
-- Insert into table (105, 'Nitin', 'Tech Head', 'Development', '2025-07-10', 5000000);

insert into employee2 values(105, 'Nitin', 'Tech Head', 'Development', '2025-07-10', 5000000);

select * from employee2;


-- deletion of row
delete from employee2
where employee;

-- how to add a column
alter table employee2
add column resign_date date;

-- deleting column
alter table employee2
drop column resign_date;

DROP TABLE IF EXISTS  employee2;
DROP DATABASE IF EXISTS company2; -- this is not a created database, this is dummy database for just notes of the query  

    