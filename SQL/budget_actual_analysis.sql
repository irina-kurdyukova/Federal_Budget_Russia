ALTER TABLE budget_actual_revenue_expenses
RENAME COLUMN "change_in_account_balances "
TO change_in_account_balances;

-- Создание представления budget_actual_annual
CREATE VIEW budget_actual_annual AS
with quarter as(
select
*
from budget_actual_revenue_expenses
where quarter = '4')

SELECT
year,
'revenue_total' as indicator,
revenue_total as amount
FROM quarter
union all
select
year,
'oil_gas_revenue' as indicator,
oil_gas_revenue as amount
FROM quarter
union all
select
year,
'non_oil_gas_revenue' as indicator,
non_oil_gas_revenue as amount
FROM quarter
union all 
select 
year,
'domestic_revenue' as indicator,
domestic_revenue as amount
FROM quarter
union all 
select 
year,
'domestic_vat' as indicator,
domestic_vat as amount
FROM quarter
union all 
select 
year,
'domestic_excise' as indicator,
domestic_excise as amount
FROM quarter
union all 
select 
year,
'profit_tax' as indicator,
profit_tax as amount
FROM quarter
union all 
select 
year,
'personal_income_tax' as indicator,
personal_income_tax as amount
FROM quarter
union all 
select 
year,
'import_revenue' as indicator,
import_revenue as amount
FROM quarter
union all 
select 
year,
'import_vat' as indicator,
import_vat as amount
FROM quarter
union all 
select 
year,
'import_excise' as indicator,
import_excise as amount
FROM quarter
union all 
select 
year,
'import_duties' as indicator,
import_duties as amount
FROM quarter
union all 
select 
year,
'other_revenue' as indicator,
other_revenue as amount
FROM quarter
union all 
select 
year,
'expenses_total' as indicator,
expenses_total as amount
FROM quarter
union all 
select 
year,
'general_public_services' as indicator,
general_public_services as amount
FROM quarter
union all 
select 
year,
'national_defense' as indicator,
national_defense as amount
FROM quarter
union all 
select 
year,
'national_security' as indicator,
national_security as amount
FROM quarter
union all 
select 
year,
'national_economy' as indicator,
national_economy as amount
FROM quarter
union all 
select 
year,
'housing_utilities' as indicator,
housing_utilities as amount
FROM quarter
union all 
select 
year,
'environmental_protection' as indicator,
environmental_protection as amount
FROM quarter
union all 
select 
year,
'education' as indicator,
education as amount
FROM quarter
union all 
select 
year,
'culture_cinematography' as indicator,
culture_cinematography as amount
FROM quarter
union all 
select 
year,
'healthcare' as indicator,
healthcare as amount
FROM quarter
union all 
select 
year,
'social_policy' as indicator,
social_policy as amount
FROM quarter
union all 
select 
year,
'physical_culture_sports' as indicator,
physical_culture_sports as amount
FROM quarter
union all 
select 
year,
'mass_media' as indicator,
mass_media as amount
FROM quarter
union all 
select 
year,
'debt_service' as indicator,
debt_service as amount
FROM quarter
union all 
select 
year,
'interbudgetary_transfers' as indicator,
interbudgetary_transfers as amount
FROM quarter
union all 
select 
year,
'budget_balance (-/+)' as indicator,
"budget_balance (-/+)" as amount
FROM quarter
union all 
select 
year,
'non_oil_gas_deficit' as indicator,
non_oil_gas_deficit as amount
FROM quarter
union all 
select 
year,
'deficit_financing_total' as indicator,
deficit_financing_total as amount
FROM quarter
union all 
select 
year,
'domestic_financing' as indicator,
domestic_financing as amount
FROM quarter
union all 
select 
year,
'domestic_financing_excl_balances' as indicator,
domestic_financing_excl_balances as amount
FROM quarter
union all 
select 
year,
'domestic_debt_balance' as indicator,
domestic_debt_balance as amount
FROM quarter
union all 
select 
year,
'domestic_borrowing' as indicator,
domestic_borrowing as amount
FROM quarter
union all 
select 
year,
'domestic_debt_repayment' as indicator,
domestic_debt_repayment as amount
FROM quarter
union all 
select 
year,
'budget_loans' as indicator,
budget_loans as amount
FROM quarter
union all 
select 
year,
'loans_granted' as indicator,
loans_granted as amount
FROM quarter
union all 
select 
year,
'loans_repaid' as indicator,
loans_repaid as amount
FROM quarter
union all 
select 
year,
'asset_sale_proceeds' as indicator,
asset_sale_proceeds as amount
FROM quarter
union all 
select 
year,
'exchange_rate_difference' as indicator,
exchange_rate_difference as amount
FROM quarter
union all 
select 
year,
'change_in_account_balances' as indicator,
change_in_account_balances AS amount
FROM quarter
union all 
select 
year,
'other_domestic_financing' as indicator,
other_domestic_financing  as amount
FROM quarter
union all 
select 
year,
'external_financing' as indicator,
external_financing  as amount
FROM quarter
union all 
select 
year,
'external_borrowing' as indicator,
external_borrowing  as amount
FROM quarter
union all 
select 
year,
'external_debt_repayment' as indicator,
external_debt_repayment  as amount
FROM quarter
union all 
select 
year,
'other_external_financing' as indicator,
other_external_financing  as amount
FROM quarter;


select 
*
from budget_actual_annual;

-- Создание представления budget_actual_comparison
CREATE view budget_actual_comparison as
select 
indicator,
max(case when year = '2011' then amount else null end) as "2011",
max(case when year = '2012' then amount else null end) as "2012",
max(case when year = '2013' then amount else null end) as "2013",
max(case when year = '2014' then amount else null end) as "2014",
max(case when year = '2015' then amount else null end) as "2015",
max(case when year = '2016' then amount else null end) as "2016",
max(case when year = '2017' then amount else null end) as "2017",
max(case when year = '2018' then amount else null end) as "2018",
max(case when year = '2019' then amount else null end) as "2019",
max(case when year = '2020' then amount else null end) as "2020",
max(case when year = '2021' then amount else null end) as "2021",
max(case when year = '2022' then amount else null end) as "2022",
max(case when year = '2023' then amount else null end) as "2023",
max(case when year = '2024' then amount else null end) as "2024",
max(case when year = '2025' then amount else null end) as "2025"
from budget_actual_annual
group by 1;

select 
*
from budget_actual_comparison

-- Проверка доходов
select 
year,
SUM(amount)filter(where indicator = 'oil_gas_revenue') as oil_gas_revenue,
SUM(amount)filter(where indicator = 'non_oil_gas_revenue') as non_oil_gas_revenue,
SUM(amount)filter(where indicator = 'revenue_total') as revenue_total,
SUM(amount)filter(where indicator = 'oil_gas_revenue') + SUM(amount)filter(where indicator = 'non_oil_gas_revenue') - SUM(amount)filter(where indicator = 'revenue_total') as diff
from budget_actual_annual
group by year
order by year;

--Проверка расходов
with table_exp as(
select 
year,
SUM(amount)filter(where indicator = 'general_public_services') as general_public_services,
SUM(amount)filter(where indicator = 'national_defense') as national_defense,
SUM(amount)filter(where indicator = 'national_security') as national_security,
SUM(amount)filter(where indicator = 'national_economy') as national_economy,
SUM(amount)filter(where indicator = 'housing_utilities') as housing_utilities,
SUM(amount)filter(where indicator = 'environmental_protection') as environmental_protection,
SUM(amount)filter(where indicator = 'education') as education,
SUM(amount)filter(where indicator = 'culture_cinematography') as culture_cinematography,
SUM(amount)filter(where indicator = 'healthcare') as healthcare,
SUM(amount)filter(where indicator = 'social_policy') as social_policy,
SUM(amount)filter(where indicator = 'physical_culture_sports') as physical_culture_sports,
SUM(amount)filter(where indicator = 'mass_media') as mass_media,
SUM(amount)filter(where indicator = 'debt_service') as debt_service,
SUM(amount)filter(where indicator = 'interbudgetary_transfers') as interbudgetary_transfers,
(SUM(amount)filter(where indicator = 'general_public_services') +
SUM(amount)filter(where indicator = 'national_defense') +
SUM(amount)filter(where indicator = 'national_security') +
SUM(amount)filter(where indicator = 'national_economy') +
SUM(amount)filter(where indicator = 'housing_utilities') +
SUM(amount)filter(where indicator = 'environmental_protection') +
SUM(amount)filter(where indicator = 'education') +
SUM(amount)filter(where indicator = 'culture_cinematography') +
SUM(amount)filter(where indicator = 'healthcare') +
SUM(amount)filter(where indicator = 'social_policy') +
SUM(amount)filter(where indicator = 'physical_culture_sports') +
SUM(amount)filter(where indicator = 'mass_media') +
SUM(amount)filter(where indicator = 'debt_service') +
SUM(amount)filter(where indicator = 'interbudgetary_transfers')) as total_exp,
SUM(amount)filter(where indicator = 'expenses_total') as expenses_total
from budget_actual_annual
group by year
order by year),

select 
*,
total_exp - expenses_total as diff_exp
from table_exp

with diff_table as (
select 
year,
sum(case when indicator like 'revenue_total' then amount else null end) as revenue_total,
sum(case when indicator like 'expenses_total' then amount else null end) as expenses_total,
sum(case when indicator like 'budget_balance (-/+)' then amount else null end) as "budget_balance (-/+)",
sum(case when indicator like 'revenue_total' then amount else null end) - sum(case when indicator like 'expenses_total' then amount else null end) as diff_am
from budget_actual_annual
group by year)

select
year,
revenue_total,
expenses_total,
"budget_balance (-/+)",
diff_am,
"budget_balance (-/+)" - diff_am as diff_total
from diff_table
order by year;



