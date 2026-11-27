create database company;
USE company;
CREATE TABLE user1(
	user_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INTEGER CHECK (age>=18),
    city varchar(50)
);


INSERT INTO  user1(user_id, name, email, age, city)
	VALUE(1, 'Rachit', 'rachit@gmail.com', 21, 'noida'),
		 (2, 'Ansh', 'ansh@yahoo.com', 20, 'noida'),
         (3, 'Manish', 'manish@outlook.com', 25, 'Meerut'),
         (4, 'Vansh', 'vansh@gmail.com', 23, 'Mujjafarnagar');
         
         
         
         
-- changin the existing column name or attribute name
alter table user1
rename column user_Id to employee_id;


-- changing data type of any column / attribute


-- changing the constraint of the column, be carefull it will overwrite the previous data type of the column, so always check the original or previous data type of the 
-- column before writing it in the query of setting constraints
alter table user1
modify column age smallint;


-- check constraint 

-- When you add a CHECK constraint without naming it, the database auto-generates a constraint name.
-- Later, if you want to drop or modify it, you must first find that auto name, which is inconvenient.
-- So it’s better to give the constraint a name yourself.


ALTER TABLE user1
ADD CHECK ( age>=20);

    
-- 2nd way    why we are making custom constraint name bcoz of it is Easy to Read & Understand
-- Custom names make your schema self-documenting.
ALTER TABLE user1
ADD CONSTRAINT check_age CHECK (age >= 17);


-- drop the check constraint

alter table user1
drop constraint check_age;


-- setting default value

alter table user1
modify column age int default 21;

-- here we have written int again as we've already given int datatype to age but when we use modify column we've to give previous datatype and constraint if any alter
-- because it replaces the old with the new one

-- unique constraint
-- 1 way

alter table user1
add unique(email);

-- 2nd way
alter table user1
modify column email varchar(255) unique;

-- -- adding primary key
-- single column primary key

alter table user1
add primary key(user_id);


-- primary key made up of 2 column (Composite key)
ALTER TABLE user1
ADD PRIMARY KEY (user_id, name);

-- removin primmary key
ALTER TABLE user1
DROP PRIMARY KEY;


-- change the table name
alter table user1
rename table1;





select * from user1;




