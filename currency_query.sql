use multicurrencyexchangedb;

create table currencyy(currency_id int primary key , currency_code varchar(50), currency_name varchar(50), exchange_rate decimal(8,7));
INSERT INTO `multicurrencyexchangedb`.`currencyy` (`currency_id`, `currency_code`, `currency_name`, `exchange_rate`) VALUES ('1', 'THB', 'Thailand', '2.86');
INSERT INTO `multicurrencyexchangedb`.`currencyy` (`currency_id`, `currency_code`, `currency_name`, `exchange_rate`) VALUES ('2', 'VND', 'Vietnam', '0.00037');
INSERT INTO `multicurrencyexchangedb`.`currencyy` (`currency_id`, `currency_code`, `currency_name`, `exchange_rate`) VALUES ('3', 'JPY', 'Japan', '0.59');
INSERT INTO `multicurrencyexchangedb`.`currencyy` (`currency_id`, `currency_code`, `currency_name`, `exchange_rate`) VALUES ('4', 'NPR', 'Nepal', '0.63');
select * from currencyy;

create table customers(customer_id int primary key , customer_name varchar(50), city varchar(20));
INSERT INTO `multicurrencyexchangedb`.`customers` (`customer_id`, `customer_name`, `city`) VALUES ('1', 'Parth', 'Pune');
INSERT INTO `multicurrencyexchangedb`.`customers` (`customer_id`, `customer_name`, `city`) VALUES ('2', 'Chinmay', 'Coorg');
INSERT INTO `multicurrencyexchangedb`.`customers` (`customer_id`, `customer_name`, `city`) VALUES ('3', 'Shreya', 'Shimla');
INSERT INTO `multicurrencyexchangedb`.`customers` (`customer_id`, `customer_name`, `city`) VALUES ('4', 'Yashraj', 'Kashmir');
select * from customers;

create table transactionss(txn_id int primary key, currency_id int, customer_id int, amount decimal(8,2), txn_date date,
foreign key (currency_id) references currencyy(currency_id),
foreign key (customer_id) references customers(customer_id));
INSERT INTO `multicurrencyexchangedb`.`transactionss` (`txn_id`, `currency_id`, `customer_id`, `amount`, `txn_date`) VALUES ('1', '1', '1', '500', '2026-06-11');
INSERT INTO `multicurrencyexchangedb`.`transactionss` (`txn_id`, `currency_id`, `customer_id`, `amount`, `txn_date`) VALUES ('2', '2', '2', '600', '2026-06-14');
INSERT INTO `multicurrencyexchangedb`.`transactionss` (`txn_id`, `currency_id`, `customer_id`, `amount`, `txn_date`) VALUES ('3', '3', '3', '400', '2026-06-13');
INSERT INTO `multicurrencyexchangedb`.`transactionss` (`txn_id`, `currency_id`, `customer_id`, `amount`, `txn_date`) VALUES ('4', '4', '4', '300', '2026-06-15');
select * from transactionss;

select customer_name,currency_code,amount,exchange_rate,(amount*exchange_rate) as INR_amount,txn_date from transactionss
join customers on customers.customer_id=transactionss.customer_id
join currencyy on currencyy.currency_id=transactionss.currency_id;

select customer_name,sum(amount*exchange_rate) as total_amount from transactionss 
join customers on customers.customer_id=transactionss.customer_id
join currencyy on currencyy.currency_id=transactionss.currency_id
group by customer_name 
order by total_amount asc;

select customer_name,sum(amount*exchange_rate) as total_amount from transactionss 
join customers on customers.customer_id=transactionss.customer_id
join currencyy on currencyy.currency_id=transactionss.currency_id
group by customer_name 
order by total_amount desc;

update customers set city="Kerala" where customer_id=4;

delete from transactionss where txn_id=3;