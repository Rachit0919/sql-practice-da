USE company;
CREATE TABLE user(
	user_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INTEGER CHECK (age>=18),
    city varchar(50)
);

INSERT INTO user(user_id, name, email, age, city)
	VALUE(1, 'Rachit', 'rachit@gmail.com', 21, 'noida'),
		 (2, 'Ansh', 'ansh@yahoo.com', 20, 'noida'),
         (3, 'Manish', 'manish@outlook.com', 25, 'Meerut'),
         (4, 'Rachit', 'vansh@gmail.com', 23, 'Mujjafarnagar');
         
         
-- change the city to Noida where city is noida
SET SQL_SAFE_UPDATES = 0;
update user
set city = 'Noida'
where city = 'noida';


-- change name to Vansh where user id is 4

update user
set name = 'Vansh'
where user_id = 4;
         
SELECT * FROM user;