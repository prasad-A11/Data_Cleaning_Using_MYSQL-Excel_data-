create database excel;
use excel;
show tables;
select * from datacleaning;
desc datacleaning;

alter table datacleaning rename column Payment_Method to Payment_mode;
alter table datacleaning rename column City to Citys;
alter table datacleaning rename column Region to Regions;
alter table datacleaning rename column Product_Name to Product_Names;
desc datacleaning;

select *,date_format(str_to_date(order_date,'%m-%d-%Y'),'%Y-%m-%d') as d from datacleaning;

# data cleaning (order_date cloumn)  text to data...
set sql_safe_updates=0;
begin;
update datacleaning set order_date = date_format(str_to_date(order_date,'%d-%m-%Y'),'%Y-%m-%d');
commit;
rollback;
select * from datacleaning; 
desc datacleaning;
alter table datacleaning modify column order_date date;


# quantity convert text to int
select * from datacleaning;
desc datacleaning;
alter table datacleaning modify column quantity int;
select distinct quantity from datacleaning;

begin;
update datacleaning set quantity = (
case 
when quantity ='two' then 2
when quantity = 'one' then 1
when quantity = 'one0' then 10
else quantity
end
);
rollback;
select * from datacleaning;
commit;
desc datacleaning;

# pincode modifying 
alter table datacleaning modify column pincode int;
select * from datacleaning;
desc datacleaning;

begin;
update datacleaning set pincode=(
case
when citys = 'Hyderabad' then 500001
when citys = 'Chennai' then 600002
when citys = 'Bangalore' then 560001
when citys = 'Mumbai' then 400001
when citys = 'New delhi' then 110001
when citys = 'Pune' then 411001
when citys = 'Poona' then 411002
when citys = 'Kolkata' then 700001
when citys = 'Ahmedabad' then 380001
when citys = 'Jaipur' then 302001
when citys  = 'Kochi' then 682001
when citys = 'Indore' then 452001
when citys = 'Bhopal' then 462001
when citys = 'Nagpur' then 440001
when citys = 'Coimbatore' then 641001
when citys = 'Kovai' then 641002
when citys = 'Vijayawada' then 520001
when citys = 'Bezawada' then 5346382
when citys = 'Visakhapatnam' then 530001
when citys = 'Tiruchirapalli' then 620001
when citys = 'Madurai' then 625001
when citys = 'Warangal' then 506001
when citys = 'Orugallu' then 506002
when citys = 'Guntur' then 522001
end
);
select distinct citys from datacleaning;
select * from  datacleaning;
commit;




# cleaning citys columns....

select citys from datacleaning; 
select citys ,concat(upper(substr(citys,1,1)),lower(substr(citys,2))) from datacleaning;
update datacleaning set citys = concat(upper(substr(citys,1,1)),lower(substr(citys,2)));
select distinct citys from datacleaning;

begin;
update datacleaning set citys = (
case
when citys = 'Hyd' then 'Hyderabad'
when citys = 'Chen nai' then 'chennai'
when citys = 'Bengaluru' then 'Bangalore'
when citys = 'Banglore' then  'Bangalore'
when citys = 'Mumbai city' then 'Mumbai'
when citys = 'Mum bai' then 'Mumbai'
when citys = 'Delhi' then 'New delhi'
when citys  =  'Delhi ncr' then 'New delhi'
when citys  = 'Pune city' then 'Pune'
when citys = 'Ahemdabad' then 'Ahmedabad'
when citys = 'Ahmedabad city' then 'Ahmedabad'
when citys  = 'Jaipur city' then 'Jaipur'
when citys  = 'Jai pur'  then 'Jaipur'
when citys = 'Cochin' then 'Kochi'
when citys  = 'Kochin' then 'Kochi'
when citys = 'Kochi city' then 'Kochi'
else citys
end 
);
rollback;
commit;
desc datacleaning;
select * from datacleaning;
select distinct citys from datacleaning;

begin;
update datacleaning set citys = (
case 
when citys = 'Indore city' then 'Indore'
when citys = 'Indo re' then 'Indore'
when citys = 'Bhopal city' then 'Bhopal'
when citys =  'Bho pal' then 'Bhopal'
when citys = 'Nagpur city' then 'Nagpur'
when citys = 'Nag pur' then 'Nagpur'
when citys = 'Coimba tore' then 'Coimbatore'
when citys = 'Vijay wada' then 'Vijayawada'
when citys = 'Vizag' then 'Visakhapatnam'
when citys = 'Visakha patnam' then 'Visakhapatnam'
when citys = 'Trichy' then 'Tiruchirapalli' 
when citys = 'Tri chy' then 'Tiruchirapalli'
when citys = 'Madura i' then 'Madurai'
when citys = 'Madurai city' then 'Madurai'
when citys = 'Wara ngal' then 'Warangal'
when citys = 'Gun tur' then 'Guntur'
when citys = 'Guntur city' then 'Guntur'
when citys = 'city' then 'Guntur'
else citys
end
);
commit;
select * from datacleaning;
select distinct citys from datacleaning;
begin;
update datacleaning set citys=(
case
when citys = 'Calcutta' then 'Kolkata'
when citys = 'Kolk ata' then 'Kolkata'
else citys
end
);
commit;
select * from datacleaning;
select * from  datacleaning where Customer_Name  is null;
select * from datacleaning where Regions ='';
select * from datacleaning where Customer_name = '';

# updating the customer name where empty mstring is there
update datacleaning set customer_name = 'not avaliable' where customer_name  = '';


# data cleaning ...filling up the regions where the empty data...
select * from datacleaning;
select distinct regions from datacleaning;
select distinct citys from datacleaning;

begin;
update datacleaning set regions =(
case
when citys = 'hyderabad' then 'South'
when citys = 'chennai' then 'South'
when citys = 'bangalore' then 'South'
when citys  = 'Mumbai' then 'west'
when citys = 'New delhi' then 'North'
when citys = 'Pune' then 'North'
when citys = 'poona'  then 'east'
when citys  = 'Kolkata' then 'east'
when citys = 'Ahmedabad' then 'west'
when citys = 'jaipur' then 'North'
when citys = 'Kochi' then 'west'
when citys = 'indore' then 'west'
when citys = 'bhopal' then 'west'
when citys = 'nagpur' then 'west'
when citys = 'coimbatore' then 'south'
when citys = 'kovai' then 'south'
when citys = 'vijayawada' then 'east'
when citys = 'bezawada' then 'east'
when citys = 'visakhapatnam' then 'eats'
when citys = 'tiruchirapalli' then 'south'
when citys = 'madurai' then 'south'
when citys = 'warangal' then 'south'
when citys = 'Orugallu' then 'south'
when citys = 'guntur' then 'south'
else regions
end
);
commit;
desc datacleaning;
select regions from datacleaning where regions is null;
select regions from datacleaning  where regions = '';
select * from datacleaning;


# cleaning on payment _mode ..column
select distinct payment_mode from datacleaning;
begin;
update datacleaning set payment_mode =(
case
when payment_mode = 'Cahs' then 'Cash'
else payment_mode
end
);

commit;
update datacleaning set payment_mode = upper(payment_mode);
update datacleaning set payment_mode = 'UNKNOW' where payment_mode is null or payment_mode = '';
desc datacleaning;
select distinct delivery_status from datacleaning;

update datacleaning set delivery_status = (
case 
when payment_mode = 'Canceled' then 'Cancelled'
when payment_mode = 'delivereed' then 'Delivered'
else payment_mode 
end
);
set autocommit =0;
rollback;
select * from datacleaning;

select distinct delivery_status from datacleaning;
begin;
update datacleaning set delivery_status =(
case
when delivery_status = 'upi' then 'Delivered'
when delivery_status = 'online' then 'Cancelled'
when delivery_status = 'Unknow' then 'Pending'
when delivery_status = 'cash' then 'Pending'
when delivery_status = 'Card' then 'Delivered' 
end
);