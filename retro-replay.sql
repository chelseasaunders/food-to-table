use `retro-replay-w8`;

create table if not exists trade_in(
	trade_in_id int primary key auto_increment,
    customer_id int,
    game_id int, 
    `condition` varchar(100), 
    trade_in_value decimal(10, 2),
    trade_in_date datetime default current_timestamp,
    
    foreign key (customer_id) 
		references customers(customer_id),
        
	foreign key (game_id)
		references games(game_id)
);

alter table sales 
add column trade_in_id int null,
add constraint fk_sale_trade_in
foreign key (trade_in_id)
references trade_in(trade_in_id);

select * from customers;
select * from games;
select * from sales;

start transaction;

insert into trade_in
	(customer_id, game_id, `condition`,
    trade_in_value, trade_in_date)
values
	(2, 2, 'Well-worn', 10.00, now());
    
set @trade_in_id = LAST_INSERT_ID();

insert into sales
	(sale_id, sale_date, unit_price, discount,
    customer_id, store_id, cashier_id, inventory_id, trade_in_id)
values
	(12, curdate(), 54.99, 10.00, 2, 1, 1, 2, @trade_in_id); 
    
commit;

-- putting the tradein and sale together in one transaction makes sure both are completed successfully or neigher
-- are saved. If something goes wrong, the store can't do something like give a discount without recording that they 
-- traded in a game. this keeps both actions together and helps maintain accurate records and prevents mistakes. 