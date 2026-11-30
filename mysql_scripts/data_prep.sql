

select * from bill_clean limit 5;


-- =========================================================================================================
-- Q1. How much will goods movement grow in each state over the next 2 years, relative to its economic size?
-- =========================================================================================================

-- Need:
-- 1. state, year and month as time frame , assets total all 3
-- 2. gsdp of the last month, to calculate gsdp growth with forecasting

-- --------------------------------------------
-- Q1 - Data Creation
-- --------------------------------------------


-- Total Assets
create view total_assets as(
    select
        `state`,
        str_to_date(concat_ws('-', `year`, `month`, 1), '%Y-%m-%d') as `date`,
        round((`intra_asset(c)` + `out_asset(c)` + `in_asset(c)`),2) as `total_asset(c)`
    from bill_clean
);

-- Last Year GSDP
create view last_gsdp as(
    select 
        * 
        from gsdp_clean 
        where fy_start = (
            select 
                max(fy_start) 
            from gsdp_clean
        )
);



-- =========================================================================================================
-- Q2. Which states receive more goods than they send out, making them strong demand points for distribution?
-- =========================================================================================================

-- Need:
-- 1. Inwards and outwards supply amount difference 
-- 2. gsdp and population of the same timeframe

-- --------------------------------------------
-- Q2 - Data Creation
-- --------------------------------------------

select * from bill_clean limit 5;

create view differences as(
    with agg as(
    select 
        state,
        fy_start,
        sum(`out_asset(c)`) as `export`,
        sum(`in_asset(c)`) as `import`
    from bill_clean
    group by state, fy_start
)
    select 
        state, 
        fy_start, 
        round(`export` - `import`,2) as `difference(c)` 
    from agg
);


select * from gsdp_clean order by state asc limit 5;

select * from population_clean order by state asc limit 5;