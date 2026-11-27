CREATE DATABASE customer_details;
USE customer_details;

CREATE TABLE customer_contacts (
  customer_id INT,
  customer_name VARCHAR(50),
  phone_primary VARCHAR(15),
  phone_secondary VARCHAR(15),
  phone_emergency VARCHAR(15),
  email_official VARCHAR(50),
  email_personal VARCHAR(50)
);	

INSERT INTO customer_contacts (customer_id, customer_name, phone_primary, phone_secondary, phone_emergency, email_official, email_personal) VALUES
(1, 'Aditi Sharma',  '9876543210', NULL,         NULL,          'aditi@company.com', NULL),
(2, 'Ravi Verma',    NULL,         NULL,         '9990011122',  NULL,                'ravi.verma@gmail.com'),
(3, 'Seema Gupta',   NULL,         '8765432109', NULL,          NULL,                NULL),
(4, 'Karan Singh',   NULL,         NULL,         NULL,          NULL,                NULL),
(5, 'Neha Reddy',    '9080706050', NULL,         NULL,          'neha@company.com',  'neha.reddy@yahoo.com');

--  Basic:
-- Show each customer's name and the first available phone number (try phone_primary, then phone_secondary, then phone_emergency).

select customer_name,
	coalesce(phone_primary, phone_secondary, phone_emergency) as 'first_availabe_phone_number'
from customer_contacts;


-- Show each customer's name and the available email (prefer email_official, else email_personal).

select customer_name,
	coalesce( email_official, email_personal) as 'Available_email'
from customer_contacts;



-- Show all customers who have no available contact at all (no phones and no emails).

select customer_name
from customer_contacts
where coalesce(email_official, email_personal ,phone_primary, phone_secondary, phone_emergency) is null;



-- Display a column called has_contact that shows 'Yes' if any phone or email is present, otherwise 'No'.
select customer_name,
	case
		when coalesce(email_official, email_personal ,phone_primary, phone_secondary, phone_emergency) is null then 'NO'
        else 'Yes'
	end as has_contact
from customer_contacts;

select * from customer_contacts;