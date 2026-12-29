
-- Удаление лишнего столбца
alter table russia_cpi_2011_2025 drop column "Column16"

select
*
from russia_cpi_2011_2025

-- Создание представления russia_cpi_annual
create view russia_cpi_annual as
select
2011 as year,
"2011" as cpi
from russia_cpi_2011_2025
union all
select
2012 as year,
"2012" as cpi
from russia_cpi_2011_2025
union all
select
2013 as year,
"2013" as cpi
from russia_cpi_2011_2025
union all
select
2014 as year,
"2014" as cpi
from russia_cpi_2011_2025
union all
select
2015 as year,
"2015" as cpi
from russia_cpi_2011_2025
union all
select
2016 as year,
"2016" as cpi
from russia_cpi_2011_2025
union all
select
2017 as year,
"2017" as cpi
from russia_cpi_2011_2025
union all
select
2018 as year,
"2018" as cpi
from russia_cpi_2011_2025
union all
select
2019 as year,
"2019" as cpi
from russia_cpi_2011_2025
union all
select
2020 as year,
"2020" as cpi
from russia_cpi_2011_2025
union all
select
2021 as year,
"2021" as cpi
from russia_cpi_2011_2025
union all
select
2022 as year,
"2022" as cpi
from russia_cpi_2011_2025
union all
select
2023 as year,
"2023" as cpi
from russia_cpi_2011_2025
union all
select
2024 as year,
"2024" as cpi
from russia_cpi_2011_2025
union all
select
2025 as year,
"2025" as cpi
from russia_cpi_2011_2025;

-- Создание представления russia_inflation_analysis
-- Создание рекурсивного СТЕ для расчета накопительной инфляции

create view russia_inflation_analysis as
with RECURSIVE cpi_base as(
select 
*,
cpi - 100  as inflation_pct,
cpi / 100 as cpi_factor
from russia_cpi_annual),

cpi_cumulative as(
select
year,
cpi_factor as cumulative_factor
from cpi_base
where year = 2011
UNION all
select
b.year,
b.cpi_factor * c.cumulative_factor as cumulative_factor
from cpi_base b
    join cpi_cumulative c  on b.year = c.year+1
)

select
cb.year,
cb.cpi,
cb.inflation_pct,
cb.cpi_factor,
cc.cumulative_factor
from cpi_base cb
    join cpi_cumulative cc on cb.year=cc.year

select * from russia_urals_usd_rub
 
-- Создание представления russia_urals_usd_rub_annual
create view russia_urals_usd_rub_annual as
select 
year,
avg(urals_usd) as avg_urals_usd,
avg(usd_rub) as avg_usd_rub,
max(case when month = 12 then urals_usd end) as dec_urals_usd,
max(case when month = 12 then usd_rub end) as dec_usd_rub
from russia_urals_usd_rub
group by 1
order by year;

--- Создание представления federal_budget_macro_forecasts_annual
create view federal_budget_macro_forecasts_annual as
select 
* 
from federal_budget_macro_forecasts
where (budget_year = funding_year and scenario = 'baseline') 
      or (budget_year = 2027 and funding_year between 2028 
      and 2029 and scenario = 'baseline') 

select * from  russia_urals_usd_rub_annual      

--Создание представления russia_oil_usd_rub_comparison
create view russia_oil_usd_rub_comparison as
select 
funding_year as year,
oil_price_usd as planned_oil_usd,
oil_price_usd * usd_rub as planned_oil_rub,
avg_urals_usd,
avg_urals_usd * avg_usd_rub as avg_urals_rub,
dec_urals_usd,
dec_urals_usd * dec_usd_rub as dec_urals_rub,
usd_rub as planned_usd_rub,
avg_usd_rub,
dec_usd_rub,
oil_price_basis,
source_stage
from  russia_urals_usd_rub_annual ur
     right join federal_budget_macro_forecasts_annual m on ur.year=m.funding_year

     
select 
*
from federal_budget_macro_forecasts_annual

--Создание представления russia_macroeconomic_annual
create view russia_macroeconomic_annual as
select 
*
from russia_oil_usd_rub_comparison com
     left join russia_gdp_annual g USING (year)
     left join (
     select 
     funding_year as year, 
     gdp_billion_rub as planned_gdp_billion_rub
     from federal_budget_macro_forecasts_annual)t using (year);

---Создание представления russia_macroeconomic_final
create view russia_macroeconomic_final as
select 
* 
from russia_macroeconomic_annual m
    left join russia_inflation_analysis i using(year);

-- Пересчет показателей с учетом инфляции
-- Создание представления russia_macroeconomic_adjusted
create view russia_macroeconomic_adjusted as 
with adjustment_factor_2025 as(
select
*,
(select cumulative_factor from russia_macroeconomic_final where year = 2025) / cumulative_factor as adjustment_factor_2025
from russia_macroeconomic_final)

select 
*,
planned_oil_rub * adjustment_factor_2025 as planned_oil_real_rub_2025,
avg_urals_rub * adjustment_factor_2025 as avg_urals_real_rub_2025,
dec_urals_rub * adjustment_factor_2025 as dec_urals_real_rub_2025
from adjustment_factor_2025;


-- Расчет плановой инфляции 2026-2029 
-- Создание представления russia_inflation_forecast
create view russia_inflation_forecast as
with RECURSIVE cpi_base_1 as(
select 
funding_year,
inflation_pct,
1 + (inflation_pct / 100.0) as forecast_cpi_factor
from federal_budget_macro_forecasts_annual
where funding_year between 2026 and 2029),

cpi_cumulative_1 as(
select
funding_year as year,
forecast_cpi_factor as cumulative_factor
from cpi_base_1
where funding_year = 2026
UNION all
select
b.funding_year as year,
b.forecast_cpi_factor * c.cumulative_factor as cumulative_factor
from cpi_base_1 b
    join cpi_cumulative_1 c  on b.funding_year = c.year+1)

select
cb.funding_year as year,
cb.inflation_pct,
cb.forecast_cpi_factor,
cc.cumulative_factor as forecast_cumulative_factor,
1/ cc.cumulative_factor as  forecast_adjustment_factor_2025
from cpi_base_1 cb
    join cpi_cumulative_1 cc on cb.funding_year=cc.year;


--- Расчет коэффициента adjustment_factor_2025 с учетом пересчета в ценах 2025 года
-- Создание представления russia_inflation_actual_adjusted
create view russia_inflation_actual_adjusted as
with adjustment_factor_2025_1 as(
select
*,
(select cumulative_factor from russia_inflation_analysis where year = 2025) / cumulative_factor as adjustment_factor_2025
from russia_inflation_analysis)

select 
*
from adjustment_factor_2025_1;


-- !!! Создание представления russia_inflation_adjustment_annual ( универсальный справочник инфляции + пересчет в ценах 2025 года)
create view russia_inflation_adjustment_annual as
select 
year,
adjustment_factor_2025 as adjustment_factor_2025,
'actual'::text as inflation_type
from russia_inflation_actual_adjusted
union all 
select 
year,
forecast_adjustment_factor_2025 as adjustment_factor_2025,
'forecast'::text as inflation_type
from russia_inflation_forecast;

-- Создание представления russia_macroeconomic_adjusted_final
-- Пересчет стоиости нефти с учетом инфляции
create view russia_macroeconomic_adjusted_final as
select 
*,
planned_oil_rub * adjustment_factor_2025 as planned_oil_real_rub_2025,
avg_urals_rub * adjustment_factor_2025  as avg_urals_real_rub_2025,
dec_urals_rub * adjustment_factor_2025 as dec_urals_real_rub_2025
from russia_macroeconomic_final
    left join russia_inflation_adjustment_annual using (year)
    
-- Пересчет итоговых показателей ФБ ( плановые расходы) с учетом инфляции
    
select
*
from federal_budget_macro_forecasts_annual
