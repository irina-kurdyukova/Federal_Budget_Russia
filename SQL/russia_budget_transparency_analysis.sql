-- Выявление доли скрытых расходов и выявление разницы между доходами и расходами в ценах 2025
create view russia_budget_disclosure_annual as
select 
year,
expense_plan_real_2025,
open_expense_real_2025_plan,
round(expense_plan_real_2025 - open_expense_real_2025_plan,2) as undisclosed_expense_real_2025,
round(open_expense_real_2025_plan *100.0 / expense_plan_real_2025,2) as open_expense_pct,
round((expense_plan_real_2025 - open_expense_real_2025_plan) *100 / expense_plan_real_2025,2) as undisclosed_expense_pct
from russia_budget_execution_annual;

-- Соединение таблиц с расходами ФБ по разделам ( план-факт) в пересчете на цены 2025 г
-- Создание представления russia_budget_sections_comparison
create view russia_budget_sections_comparison as 
with actual as(
select 
year,
indicator,
indicator_name_ru, 
section_code,
amount,
amount_real_2025
from russia_budget_actual_final
where section_code is not null),

plan as(
select 
funding_year,
name,
section_code,
amount_billion_rub,
amount_real_2025
from russia_budget_sections_final
where name != 'ВСЕГО'
order by funding_year,section_code)

select 
funding_year,
p.section_code,
p.name,
p.amount_billion_rub as amount_plan,
a.amount as amount_actual,
p.amount_real_2025 as amount_plan_real_2025,
a.amount_real_2025 as amount_actual_real_2025
from plan p
    left join actual a on p.funding_year=a.year and p.section_code=a.section_code;

----Данные фонда национального благосостояния РФ
create view nwf_annual as
select 
EXTRACT(YEAR FROM period::date)::int AS year,
nwf_total,
nwf_other_assets,
nwf_total - nwf_other_assets as nwf_liquid
from nwf_monthly_new
WHERE EXTRACT(MONTH FROM period::date) = 12
order by year;

-- Данные Резервного фонда по 2018 г

create table reserve_fund_annual(
year integer PRIMARY KEY,
reserve_fund numeric(15,2));

--- заполнение таблицы
insert into reserve_fund_annual(year,reserve_fund)
VALUES
    (2011, 811.52),
    (2012, 1885.68),
    (2013, 2859.72),
    (2014, 4945.49),
    (2015, 3640.57),
    (2016, 972.13),
    (2017, 0.00);

select 
*
from reserve_fund_annual




