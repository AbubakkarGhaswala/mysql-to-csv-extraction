
INSERT INTO customers VALUES
(1,'Rahul Sharma','rahul@gmail.com','Mumbai','Maharashtra','2026-01-15'),
(2,'Priya Patel','priya@gmail.com','Surat','Gujarat','2026-02-10'),
(3,'Amit Shah','amit@gmail.com','Ahmedabad','Gujarat','2026-01-25'),
(4,'Sneha Verma','sneha@gmail.com','Delhi','Delhi','2026-03-05'),
(5,'Arjun Singh','arjun@gmail.com','Jaipur','Rajasthan','2026-02-18'),
(6,'Riya Mehta','riya@gmail.com','Pune','Maharashtra','2026-01-20'),
(7,'Karan Joshi','karan@gmail.com','Bengaluru','Karnataka','2026-03-10'),
(8,'Neha Gupta','neha@gmail.com','Lucknow','Uttar Pradesh','2026-04-02'),
(9,'Manish Kumar','manish@gmail.com','Patna','Bihar','2026-01-08'),
(10,'Anjali Desai','anjali@gmail.com','Vadodara','Gujarat','2026-02-28'),
(11,'Rohit Sharma','rohit@gmail.com','Indore','Madhya Pradesh','2026-03-15'),
(12,'Pooja Jain','pooja@gmail.com','Bhopal','Madhya Pradesh','2026-02-12'),
(13,'Yash Patel','yash@gmail.com','Rajkot','Gujarat','2026-04-08'),
(14,'Simran Kaur','simran@gmail.com','Chandigarh','Punjab','2026-03-01'),
(15,'Vivek Mishra','vivek@gmail.com','Kanpur','Uttar Pradesh','2026-01-17'),
(16,'Nisha Kapoor','nisha@gmail.com','Delhi','Delhi','2026-04-12'),
(17,'Deep Patel','deep@gmail.com','Surat','Gujarat','2026-05-01'),
(18,'Ayesha Khan','ayesha@gmail.com','Hyderabad','Telangana','2026-03-22'),
(19,'Sahil Arora','sahil@gmail.com','Ludhiana','Punjab','2026-02-05'),
(20,'Ishita Roy','ishita@gmail.com','Kolkata','West Bengal','2026-01-30');


INSERT INTO orders (order_id, customer_id, product_name, quantity, price, order_date)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM seq WHERE n < 600
)
SELECT 
    n AS order_id,
    ((n - 1) % 20) + 1 AS customer_id,
    CASE (n % 5)
        WHEN 1 THEN 'Nike Air Max'
        WHEN 2 THEN 'Adidas Superstar'
        WHEN 3 THEN 'Puma RS-X'
        WHEN 4 THEN 'Reebok Classic'
        ELSE 'Vans Old Skool'
    END AS product_name,
    ((n % 3) + 1) AS quantity,
    CASE (n % 5)
        WHEN 1 THEN 4999
        WHEN 2 THEN 3999
        WHEN 3 THEN 5999
        WHEN 4 THEN 3499
        ELSE 2999
    END AS price,
    DATE_ADD('2026-06-01', INTERVAL FLOOR((n - 1) / 10) DAY) AS order_date
FROM seq;
