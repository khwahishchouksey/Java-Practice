CREATE DATABASE IF NOT EXISTS PQR;

USE PQR;

create table test_run(
id INT primary key,
test_name varchar(50) not null,
module varchar(50),
Status varchar(50),
duration_ms time,
run_date date 
);
SELECT * FROM test_run;
insert into test_run
(id,test_name,module,Status,duration_ms,run_date)
values
(1, 'verify_login', 'Login', 'PASS', '00:00:05', '2026-12-20'),
(2, 'verify_password', 'Login', 'FAIL', '00:00:25', '2026-12-21'),
(3, 'check_logout', 'Login', 'PASS', '00:00:09', '2026-12-22'),
(4, 'verify_cart', 'Cart', 'SKIP', '00:00:18', '2026-12-23'),
(5, 'add_to_cart', 'Cart', 'FAIL', '00:00:30', '2026-12-24'),
(6, 'remove_from_cart', 'Cart', 'PASS', '00:00:11', '2026-12-25'),
(7, 'verify_payment', 'Payment', 'FAIL', '00:00:35', '2026-12-26'),
(8, 'check_card_details', 'Payment', 'PASS', '00:00:15', '2026-12-27'),
(9, 'verify_upi', 'Payment', 'SKIP', '00:00:22', '2026-12-28'),
(10, 'refund_payment', 'Payment', 'PASS', '00:00:08', '2026-12-29');

select * from test_run
where status = 'FAIL'
order by run_date desc;

select * from test_run
where duration_ms>'00:00:02';

select * from test_run
where test_name like 'verify%';

select * from test_run
order by duration_ms desc
limit 3;

update test_run
set status = 'PASS' where id = 4;

select * from test_run;

delete from test_run where id = 10;

 