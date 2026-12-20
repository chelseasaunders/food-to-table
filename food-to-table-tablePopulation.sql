-- POPULATING TABLES

use food_to_table;

insert into farms
	(farm_name, contact_name, city, state, phone)
values
	('Old McDonald's, 'Mac Donald', 'Boise', 'ID', '208-123-4567'),
    ('Donald Duck Farms', 'Donald Duck', 'Nampa', 'ID', '208-321-6547'),
    ('Dasiy Duck's Place', 'Daisy Duck', 'Nampa', 'ID', '208-654-6544'),
    ('Mother Hen', 'Henny Penny', 'Melba', 'ID', '208-987-9877'),
    ('Green Acres', 'John Smith', 'Middleton', 'ID', '208-654-9877'),
    ('Meadowbrook Farms', 'John Doe', 'Nyssa', 'OR', '541-123-4561'),
    ('Sagebrush Farms', 'Jane Smith', 'Caldwell', 'ID', '208-321-2587'),
    ('Willow Creek Farms', 'Willow Brooke', 'Willow Creek', 'OR', '541-999-9999'),
    ('Happy Place', 'Georgie Fred', 'Middleton', 'ID', '208-456-7899');
    
    
insert into crop_categories
	(category_name, description)
values
	('Root Vegetables', 'Vegetables grown underground'),
    ('Leafy Greens', 'Vegetables grown for their edible leaves'),
    ('Fruit', 'Fresh seasonal orchard or garden fruit'),
    ('Fruiting Vegetables', 'Vegetables grown for their edible fruit'),
    ('Alliums', 'Vegetables belonging to the onion family'),
    ('Cruciferous', 'Cool-season hearty vegetables from the mustard family'),
    ('Culinary Herbs', 'Fresh herbs'),
    ('Berries and Melons', 'Sweet summer berries and vining melons');
    
insert into crops
	(category_id, crop_name)
values
	(1, 'Carrots'),
    (1, 'Potatoes'),
    (1, 'Beets'),
    (1, 'Radishes'),
    (2, 'Romaine Lettuce'),
    (2, 'Spinach'),
    (2, 'Kale'),
    (2, 'Swiss Chard'),
    (3, 'Apples'),
    (3, 'Peaches'),
    (3, 'Pears'),
    (3, 'Plums'),
    (4, 'Tomatoes'),
    (4, 'Bell Peppers'),
    (4, 'Cucumbers'),
    (4, 'Zucchini'),
    (4, 'Yellow Squash'),
    (5, 'Yellow Onions'),
    (5, 'Red Onions'),
    (5, 'Garlic'),
    (6, 'Broccoli'),
    (6, 'Cauliflower'),
    (6, 'Green Cabbage'),
    (6, 'Brussels Sprouts'),
    (7, 'Sweet Basil'),
    (7, 'Cilantro'),
    (7, 'Thyme'),
    (7, 'Flat-leaf Parsley'),
    (8, 'Watermelon'), 
    (8, 'Cantaloupe'),
    (8, 'Christmas Mellon'),
    (8, 'Honeydew Mellon'),
    (8, 'Raspberries'), 
    (8, 'Strawberries'),
    (8, 'Blackberries'), 
    (8, 'Blueberries');
    

insert into harvest_info
	(farm_id, crop_id, harvest_date, weight_lbs)
values
	-- old McDonalds
    (1, 1, '2026-08-03', 250.00),
    (1, 4, '2026-08-03', 25.50), 
    (1, 15, '2026-08-10', 120.25),
    (1, 26, '2026-08-12', 10.00),
    (1, 27, '2026-08-12', 8.00),
    
    -- donald duck farms
    (2, 2, '2026-08-01', 500.00),
    (2, 22, '2026-08-07', 210.00),
    (2, 16, '2026-08-07', 56.00),
    
    
    -- daisy ducks place
    (3, 35, '2026-08-18', 25.00),
    (3, 36, '2026-08-18', 28.00),
    (3, 29, '2026-08-22', 150.00),
    (3, 30, '2026-08-22', 90.00),
    
    -- mother hen
    (4, 9, '2026-09-25', 75.00),
    (4, 10, '2026-08-15', 65.00),
    (4, 11, '2026-08-15', 55.00),
    (4, 12, '2026-09-18', 35.00),
    
    -- green acres
    (5, 13, '2026-07-11', 55.00),
    (5, 14, '2026-07-13', 95.00),
    (5, 23, '2026-08-28', 325.00),
    (5, 24, '2026-08-29', 295.00),
    
    -- meadowbrook farms
    (6, 2, '2026-10-10', 2500.00),
    (6, 3, '2026-10-15', 550.00),
    (6, 4, '2026-07-01', 375.00),
    
    -- sagebrush farms
    (7, 19, '2026-08-01', 425.00),
    (7, 20, '2026-08-02', 380.00),
    (7, 26, '2026-08-02', 25.00),
    
    -- willowcreek farms
    (8, 31, '2026-09-10', 390.00),
    (8, 32, '2026-09-15', 325.00),
    (8, 33, '2026-09-19', 85.00),
    (8, 19, '2026-09-10', 280.00);
    
    
insert into delivery_areas
	(zone_name, delivery_day, delivery_fee)
values
	('Boise and Mt. Home', 'Wednesday', 3.50),
    ('Nampa and Emmette', 'Tuesday', 4.75),
    ('Weiser and Payette', 'Friday', 5.00),
    ('Middleton and Star', 'Monday', 6.00),
    ('Caldwell and Wilder', 'Thursday', 2.50),
    ('Ontario and Nyssa', 'Saturday', 2.00);
    
    
insert into  box_sizes
	(size_name, weekly_price, description)
values
	('Small', 25.00, 'Weekly produce for 1-2 people'),
    ('Medium', 40.00, 'Weekly produce for 3-4 people'),
    ('Large', 55.00, 'Weekly produce for 5-6 people');
    

insert into customers
	(zone_id, size_id, first_name, last_name,
    email, phone, street_address, city, state, 
    zip_code, subscription_start, subscription_status)
values
	(1, 2, 'Freddy', 'Fred', 'fred@email.com', '208-555-5555', 
    '123 Main', 'Boise', 'ID', '98798', '2026-03-03', 'Active'),
    
    (6, 3, 'Conny', 'Cowboy', 'connie@email.com', '541-777-7777',
    'Dirt Ln', 'Ontario', 'OR', '97979', '2026-10-10', 'Active'),
    
    (4, 1, 'Hoity', 'Toity', 'hoity@email.com', '208-911-9111', 
    'Temple Ln', 'Middleton', 'ID', '65465', '2025-01-01', 'Paused'),
    
    (5, 2, 'John', 'Doe', 'john@email.com', '208-801-8181',
    '23 Lane Ave', 'Wilder', 'ID', '84050', '2026-08-11', 'Active'),
    
    (2, 1, 'Sally', 'Smith', 'sally@email.com', '208-888-5555',
    '1st st.', 'Emmette', 'ID', '65465', '2026-03-10', 'Paused'),
    
    (1, 1, 'Captain', 'America', 'captain@email.com', '564-456-4564',
    '123 Airforce Ln', 'Mt. Home', 'ID', '32132-1234', '2026-11-11', 'Active'),
    
    (3, 3, 'Wolverine', 'Red', 'wolverine@email.com', '123-456-7890', 
    '123 Stopsign Rd', 'Weiser', 'ID', '35735', '2026-05-29', 'Paused'),
    
    (3, 1, 'Farmer', 'Joe', 'joe@email.com', '321-123-3211', 
    'Farmer Ln', 'Payette', 'ID', '55566', '2024-02-20', 'Active'),
    
    (6, 2, 'Juan', 'Pablo', 'juan@email.com', '911-911-9111',
    'Rodio Ln', 'Nyssa', 'OR', '91119', '2026-11-19', 'Active'),
    
    (2, 1, 'Stressed-out', 'Sammy', 'sammy@email.com', '321-321-3322',
    '55 City St.', 'Nampa', 'ID', '85285', '2026-04-21', 'Active'),
    
    (4, 3, 'Cute', 'Karen', 'karen@email.com', '333-444-5555', 
    '77 Ritz Ct.', 'Star', 'ID', '65465-6545', '2026-03-03', 'Paused'),
    
    (4, 1, 'Cammy', 'Californian', 'implant@email.com', '666-555-7777',
    'Pleasant Ln', 'Middleton', 'ID', '15915-9845', '2026-03-09', 'Active'),
    
    (5, 2, 'Harry', 'Henry', 'henry@email.com', '025-202-2350', 
    '98 Fast Ln', 'Caldwell', 'ID', '89513', '2026-10-09', 'Active'),
    
    (1, 1, 'Raymond', 'Run', 'ray@email.com', '321-025-8520', 
    '98 Airport Way', 'Boise', 'ID', '85202', '2026-03-31', 'Active');
    

insert into weekly_boxes
	(size_id, distribution_date)
values
	(1, '2026-08-05'),
    (2, '2026-08-05'),
    (3, '2026-08-05'),
    
    (1, '2026-08-11'),
    (2, '2026-08-11'),
    (3, '2026-08-11'),
    
    (1, '2026-08-18'),
    (2, '2026-08-18'),
    (3, '2026-08-18'),
    
    (1, '2026-08-24'),
    (2, '2026-08-24'),
    (3, '2026-08-24'),
    
    (1, '2026-08-31'),
    (2, '2026-08-31'),
    (3, '2026-08-31'),
    
    (1, '2026-09-05'),
    (2, '2026-09-05'),
    (3, '2026-09-05'),
    
    (1, '2026-09-11'),
    (2, '2026-09-11'),
    (3, '2026-09-11'),
    
    (1, '2026-09-18'),
    (2, '2026-09-18'),
    (3, '2026-09-18'),
    
    (1, '2026-09-24'),
    (2, '2026-09-24'),
    (3, '2026-09-24'),
    
	(1, '2026-10-05'),
    (2, '2026-10-05'),
    (3, '2026-10-05'),
    
    (1, '2026-10-11'),
    (2, '2026-10-11'),
    (3, '2026-10-11'),
    
    (1, '2026-10-18'),
    (2, '2026-10-18'),
    (3, '2026-10-18'),
    
    (1, '2026-10-24'),
    (2, '2026-10-24'),
    (3, '2026-10-24'),
    
    (1, '2026-10-31'),
    (2, '2026-10-31'),
    (3, '2026-10-31'),
    
    (1, '2026-11-05'),
    (2, '2026-11-05'),
    (3, '2026-11-05'),
    
    (1, '2026-11-11'),
    (2, '2026-11-11'),
    (3, '2026-11-11'),
    
    (1, '2026-11-18'),
    (2, '2026-11-18'),
    (3, '2026-11-18'),
    
    (1, '2026-11-24'),
    (2, '2026-11-24'),
    (3, '2026-11-24'),
    
    (1, '2026-12-05'),
    (2, '2026-12-05'),
    (3, '2026-12-05'),
    
    (1, '2026-12-11'),
    (2, '2026-12-11'),
    (3, '2026-12-11'),
    
    (1, '2026-12-18'),
    (2, '2026-12-18'),
    (3, '2026-12-18'),
    
    (1, '2026-12-23'),
    (2, '2026-12-23'),
    (3, '2026-12-23');
    
    
insert into box_content
    (box_id, batch_id, quantity_lbs)
values
    -- week 1 small
    (1, 1, 1.00),
    (1, 2, 0.50),
    (1, 6, 3.00),
    (1, 17, 1.00),
    (1, 24, 1.50),
    (1, 25, 0.25),

    -- week 1 medium
    (2, 1, 2.00),
    (2, 2, 0.75),
    (2, 6, 4.00),
    (2, 17, 2.00),
    (2, 24, 2.00),
    (2, 25, 0.50),

    -- week 1 large
    (3, 1, 3.00),
    (3, 2, 1.00),
    (3, 6, 5.00),
    (3, 17, 3.00),
    (3, 24, 3.00),
    (3, 25, 0.75),

    -- week 2 small
    (4, 3, 1.00),
    (4, 6, 2.00),
    (4, 7, 1.00),
    (4, 8, 1.50),
    (4, 18, 1.00),
    (4, 24, 1.50),

    -- week 2 medium
    (5, 3, 2.00),
    (5, 6, 3.00),
    (5, 7, 2.00),
    (5, 8, 2.50),
    (5, 18, 2.00),
    (5, 24, 2.50),

    -- week 2 large
    (6, 3, 3.00),
    (6, 6, 5.00),
    (6, 7, 3.00),
    (6, 8, 3.50),
    (6, 18, 3.00),
    (6, 24, 3.50),

    -- week 3 small
    (7, 3, 1.00),
    (7, 4, 0.25),
    (7, 9, 0.50),
    (7, 10, 0.50),
    (7, 14, 1.50),
    (7, 15, 1.50),

    -- week 3 medium
    (8, 3, 2.00),
    (8, 4, 0.50),
    (8, 9, 0.75),
    (8, 10, 0.75),
    (8, 14, 2.50),
    (8, 15, 2.50),

    -- week 3 large
    (9, 3, 3.00),
    (9, 4, 0.75),
    (9, 9, 1.00),
    (9, 10, 1.00),
    (9, 14, 3.50),
    (9, 15, 3.50),

    -- week 4 small
    (10, 1, 1.00),
    (10, 6, 2.00),
    (10, 11, 3.00),
    (10, 12, 2.00),
    (10, 24, 1.00),
    (10, 25, 0.25),

    -- week 4 medium
    (11, 1, 2.00),
    (11, 6, 3.00),
    (11, 11, 4.00),
    (11, 12, 3.00),
    (11, 24, 2.00),
    (11, 25, 0.50),

    -- week 4 large
    (12, 1, 3.00),
    (12, 6, 5.00),
    (12, 11, 5.00),
    (12, 12, 4.00),
    (12, 24, 3.00),
    (12, 25, 0.75),

    -- week 5 small
    (13, 1, 1.00),
    (13, 6, 2.00),
    (13, 19, 1.50),
    (13, 20, 1.00),
    (13, 24, 1.00),
    (13, 25, 0.25),

    -- week 5 medium
    (14, 1, 2.00),
    (14, 6, 3.00),
    (14, 19, 2.50),
    (14, 20, 2.00),
    (14, 24, 2.00),
    (14, 25, 0.50),

    -- week 5 large
    (15, 1, 3.00),
    (15, 6, 5.00),
    (15, 19, 3.50),
    (15, 20, 3.00),
    (15, 24, 3.00),
    (15, 25, 0.75);


-- customer deliveries
insert into deliveries
	(subscriber_id, box_id, delivery_date,
    delivery_status, delivery_notes)
values
	-- week 1
	(1, 2, '2026-08-05', 'Delivered', null),
    (3, 1, '2026-08-10', 'Delivered', null),
    (5, 1, '2026-08-11', 'Delivered', null),
    (7, 3, '2026-08-07', 'Delivered', null),
    (8, 1, '2026-08-07', 'Delivered', null),
    (10, 1, '2026-08-11', 'Delivered', null),
    (11, 3, '2026-08-10', 'Delivered', null),
    (12, 1, '2026-08-10', 'Delivered', null), 
    (14, 1, '2026-08-05', 'Delivered', null),
    
    -- week 2
    (1, 5, '2026-08-12', 'Delivered', null),
    (3, 4, '2026-08-17', 'Delivered', null), 
    (4, 5, '2026-08-13', 'Delivered', null),
    (5, 4, '2026-08-11', 'Skipped', 'Customer requested skip'),
    (7, 6, '2026-08-14', 'Delivered', null), 
    (8, 4, '2026-08-14', 'Delivered', null), 
    (10, 4, '2026-08-11', 'Delivered', null), 
    (11, 6, '2026-08-17', 'Delivered', null), 
    (12, 4, '2026-08-17', 'Delivered', null),
    (14, 4, '2026-08-12', 'Delivered', null),
    
    -- week 3
    (1, 8, '2026-08-19', 'Delivered', null),
    (3, 7, '2026-08-24', 'Skipped', 'Subscription paused'), 
    (4, 8, '2026-08-20', 'Delivered', null), 
    (5, 7, '2026-08-18', 'Skipped', 'Subscription paused'), 
    (7, 9, '2026-08-21', 'Delivered', null),
    (8, 7, '2026-08-21', 'Delivered', null), 
    (10, 7, '2026-08-18', 'Delivered', null), 
    (11, 9, '2026-08-24', 'Skipped', 'Customer on vacation'), 
    (12, 7, '2026-08-24', 'Delivered', null), 
    (14, 7, '2026-08-19', 'Delivered', null),
    
    -- week 4
    (1, 11, '2026-08-26', 'Delivered', null),
    (3, 10, '2026-08-24', 'Skipped', 'Subscription paused'), 
    (4, 11, '2026-08-27', 'Delivered', null),
    (5, 10, '2026-08-25', 'Skipped', 'Subscription paused'), 
    (7, 12, '2026-08-28', 'Skipped', 'Subscription paused'), 
    (8, 10, '2026-08-28', 'Delivered', null),
    (10, 10, '2026-08-25', 'Delivered', null),
    (11, 12, '2026-08-24', 'Skipped', 'Subscription paused'), 
    (12, 10, '2026-08-24', 'Delivered', null),
    (14, 10, '2026-08-26', 'Delivered', null),
    
    -- week 5
    (1, 14, '2026-08-28', 'Delivered', null), 
    (3, 13, '2026-08-31', 'Skipped', 'Subscription paused'), 
    (4, 14, '2026-09-03', 'Delivered', null),
    (5, 13, '2026-09-01', 'Skipped', 'Subscription paused'), 
    (7, 15, '2026-09-04', 'Skipped', 'Subscription paused'),
    (8, 13, '2026-09-04', 'Delivered', null), 
    (10, 13, '2026-09-01', 'Delivered', null),
    (11, 15, '2026-08-31', 'Skipped', 'Subcription paused'), 
    (12, 13, '2026-08-31', 'Delivered', null),
    (14, 13, '2026-09-02', 'Delivered', null);
    






select 'farms' as table_name, count(*) as total_records
from farms
union all
select 'crop_categories', count(*) from crop_categories
union all
select 'crops', count(*) from crops
union all
select 'harvest_info', count(*) from harvest_info
union all
select 'delivery_areas', count(*) from delivery_areas
union all
select 'box_sizes', count(*) from box_sizes
union all
select 'customers', count(*) from customers
union all
select 'weekly_boxes', count(*) from weekly_boxes
union all
select 'box_content', count(*) from box_content
union all
select 'deliveries', count(*) from deliveries;