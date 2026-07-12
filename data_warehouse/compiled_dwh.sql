if object_id ('silver.crm_cust_info') is not null
 drop table silver.crm_cust_info


create table silver.crm_cust_info
(
cst_id int,
cst_key nvarchar(50),
cst_firstname nvarchar(50),
cst_lastname nvarchar(50),
cst_marital_status nvarchar(50),
cst_gndr nvarchar(50),
cst_create_date date,
dwh_create_date datetime2 default getdate()
)






if object_id ('silver.crm_prd_info') is not null
 drop table silver.crm_prd_info


create table silver.crm_prd_info

(prd_id int,
cat_id nvarchar(50),
prd_key nvarchar(50),
prd_nm nvarchar(50),
prd_cost int,
prd_line nvarchar(50),
prd_start_dt date,
prd_end_dt date,
dwh_create_date date default getdate()
)



if object_id ('silver.crm_sales_details') is not null
 drop table silver.crm_sales_details


create table silver.crm_sales_details
(
sls_ord_num nvarchar(50),
sls_prd_key nvarchar(50),
sls_cust_id int,
sls_order_dt date,
sls_ship_dt date,
sls_due_dt date,
sls_sales int,
sls_quantity int,
sls_price int,
dwh_create_date datetime2 default getdate()

)


if object_id ('silver.erp_cust_az12') is not null
 drop table silver.erp_cust_az12


create table silver.erp_cust_az12

(
CID nvarchar(50),
BDATE date,
GEN nvarchar(50),
dwh_create_date datetime2 default getdate()
)

if object_id ('silver.erp_loc_a101') is not null
 drop table silver.erp_loc_a101

create table silver.erp_loc_a101
(
CID nvarchar(50),
CNTRY nvarchar(50),
dwh_create_date datetime2 default getdate()
)

if object_id ('silver.erp_px_cat_g1v2') is not null
 drop table silver.erp_px_cat_g1v2


create table silver.erp_px_cat_g1v2
(
ID nvarchar(50),
CAT nvarchar(50),
SUBCAT nvarchar(50),
MAINTENANCE  nvarchar(50),
dwh_create_date datetime2 default getdate()
)



-- Moving transformed data of crm_cust_info from broze to silver layer

insert into silver.crm_cust_info(
cst_id,
cst_key,
cst_firstname,
cst_lastname,
cst_marital_status,
cst_gndr,
cst_create_date)

select 
cst_id,
cst_key,
case when cst_firstname is not null then trim(cst_firstname)
     else 'NA'
end as  cst_firstname,

case when cst_lastname is not null then trim(cst_lastname)
     else 'NA'
end as cst_lastname,


case when upper(trim(cst_marital_status))='S' then 'Single'
     when upper(trim(cst_marital_status))='M' then 'Married'
     else 'NA'
end  cst_marital_status,
 
case when cst_gndr='F' then 'Female'
     when cst_gndr ='M' then 'Male'
     else 'NA'
end cst_gndr,

 cst_create_date

from
(
select 
*,
row_number() over(partition by cst_id order by cst_create_date desc) dupl_check
from bronze.crm_cust_info
) s 
where dupl_check=1


select *
from silver.crm_cust_info




insert into silver.crm_sales_details    
(

sls_ord_num,
sls_prd_key,
sls_cust_id,
sls_order_dt,
sls_ship_dt,
sls_due_dt,
sls_sales,
sls_quantity,
sls_price
)




--  Mving from the bronze layer of crm_sales_detils to silvver layer 

select 

sls_ord_num,
sls_prd_key,
sls_cust_id,

case when sls_order_dt =0 or len(sls_order_dt) != 8 then null
     else cast(cast(sls_order_dt as varchar) as date)  
end as sls_order_dt,

case when sls_ship_dt =0 or len(sls_ship_dt) != 8 then null
     else cast(cast(sls_ship_dt as varchar) as date)
end as sls_ship_dt,

case when sls_due_dt =0 or len(sls_due_dt) != 8 then null
     else cast(cast(sls_due_dt as varchar) as date)
end as sls_due_dt,

case when sls_sales<=0 or sls_sales is null then sls_quantity*sls_price
     else sls_sales
end as sls_sales,

sls_quantity,

case when sls_price<=0 or sls_price is null then sls_sales/nullif(sls_quantity,0)
     else sls_price
end as sls_price

from bronze.crm_sales_details

-- Moving from the bronze layer of erp_cust_az12 to silver layer 

truncate table silver.erp_cust_az12 
insert into silver.erp_cust_az12 
(CID,
BDATE,
GEN)

select 


case when CID like 'NAS%' then substring(CID,4, len(CID))
     else trim(CID)
end as cid,

case when BDATE > getdate() or BDATE <cast(cast(1924-01-01 as varchar) as date) then null
     else BDATE
end as bdate,

case when upper(trim(GEN)) in ('F' , 'FEMALE') then 'Female'
    when upper(trim(GEN)) in ('M' , 'MALE') then 'Male'
    when len(GEN)=0 then 'NA'
    else 'NA'
end as gen

from bronze.erp_cust_az12

