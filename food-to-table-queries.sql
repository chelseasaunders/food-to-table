use food_to_table;

-- function: calculate the number of days since each harvest
select 
	batch_id, 
    harvest_date, 
    weight_lbs, 
    datediff(curdate(), harvest_date) as days_since_harvest
from harvest_info
order by days_since_harvest desc;

-- inner join: identify crops supplied by each farm
select 
	f.farm_name,
    c.crop_name, 
    h.harvest_date,
    h.weight_lbs
from farms f
	inner join harvest_info h 
		on f.farm_id = h.farm_id
	inner join crops c 
		on h.crop_id = c.crop_id
order by f.farm_name, c.crop_name;

-- conditional logic: put in order by weight
select 
	batch_id, 
    harvest_date, 
    weight_lbs, 
	case
		when weight_lbs < 50 then 'Small'
        when weight_lbs < 150 then 'Medium'
        else 'Large'
	end as batch_size
from harvest_info
order by batch_id;


-- outter join: which farms haven't supplied product yet
select 
	f.farm_id, 
    f.farm_name, 
    h.batch_id,
    h.harvest_date
from farms f 
	left join harvest_info h
		on f.farm_id = h.farm_id
where h.batch_id is null
order by f.farm_name;


-- aggregate/group by; how many lbs of produce each farm supplies
select 
	f.farm_id, 
    f.farm_name,
    sum(hi.weight_lbs) 
		as total_pounds
from farms f 
	inner join harvest_info hi
		on f.farm_id = hi.farm_id
group by f.farm_id, f.farm_name
order by total_pounds desc;


-- subquery: which batches are larger than the average
select
	batch_id, 
    farm_id, 
    harvest_date,
    weight_lbs
from harvest_info
where weight_lbs > (
	select
		avg(weight_lbs) 
			as avg_weight
	from harvest_info)
order by weight_lbs desc;


-- window function: rank farms by the total lbs produced

select 
	f.farm_id, 
	f.farm_name,
	sum(hi.weight_lbs) as total_pounds,
	rank() over(
		order by sum(hi.weight_lbs) desc
	) as farm_rank
from farms f 
	inner join harvest_info hi
		on f.farm_id = hi.farm_id
group by f.farm_id, f.farm_name
order by farm_rank desc;