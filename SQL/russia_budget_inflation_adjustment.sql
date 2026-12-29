-- Инфляция и накопленная инфляция 2011-2025
select * from russia_inflation_analysis

-- !!!!Фактические доходы, расходы, дефицит и профицит 2011-2025
select * from budget_actual_annual

-- !!! Доходы и расходы 2011-2025 (СОКРАЩЕННЫЕ по первой секции)
select * from budget_actual_comparison

-- Расходы федерального бюджета план 2011-2029 (полная таблица)
select * from budget_plan_all

-- Расходы федерального бюджета план 2011-2029 (полная таблица)
select * from budget_subsections_comparison

-- !!!!Нормализованные плановые расходы за 2011–2029 годы 
select * from budget_subsections_normalized

-- Прогнозные доходы, расходы и макроэкономические показатели
select * from federal_budget_macro_forecasts_annual

-- Инфляция 2011-2025 без накопительного эффекта (данные Росстат)
select * from russia_cpi_annual

-- Инфляция 2011-2025 с учетом накопительного эффекта (данные Росстат)
select * from russia_inflation_analysis

-- Tаблица 2011-2029 стоимость нефти в руб и долларах, курс доллара к рублю,ВВП,ВВП в пересчете в цены 2021 года, пересчитанный ВВП в ценах 2021 (2011-2029)
select * from russia_macroeconomic_annual

-- !!!!Нефть, курс доллара, ВВП, прогнозные показатели и инфляция 2011-2029 (ИТОГОВАЯ ТАБЛИЦА)
select * from russia_macroeconomic_final

-- Первоначальная таблица стоимости нефти и среднего цены нефти и среднего курса доллара к рублю 2011-2029
select * from russia_oil_usd_rub_comparison

-- Первая таблица со средней стоимостью нефти, средним курсом доллара и декабрьскими показателями нефти и курса доллара 2011-2025
select * from russia_urals_usd_rub_annual

-- Таблица - универсальный справочник инфляции + пересчет в ценах 2025 года)
select * from russia_inflation_adjustment_annual

--- !!! Таблица с долей скрытых и открытых расходов ФБ russia_budget_disclosure_annual
select * from russia_budget_disclosure_annual

-- !!! Таблица расходов ФБ план-факт по секциям russia_budget_sections_comparison
select * from russia_budget_sections_comparison

-- большая итоговая таблица доходов, расходов, дефицита и исполнения бюджета за 2011–2029 годы russia_budget_execution_annual
select * from russia_budget_execution_annual

-- !!! Фонд национального благососостояния РФ 2011-2026 (ноябрь)
select * from nwf_annual

-- Объединение таблиц

create view russia_budget_actual_master as
select
*
from budget_actual_annual
     left join russia_macroeconomic_final using (year);

-- Создание представления russia_budget_actual_adjusted
create view russia_budget_actual_adjusted as 
with common_table as(
select 
*,
(select cumulative_factor from russia_macroeconomic_final where year = 2025) / cumulative_factor as adjustment_factor_2025
from russia_budget_actual_master)

select 
*,
amount * adjustment_factor_2025 as amount_real_2025
from common_table

-- Создание представления russia_budget_plan_adjusted (перевод в миллиарды рублей колонки с суммой)
create view russia_budget_plan_adjusted as
with table_1 as(
select 
*
from budget_subsections_normalized n 
     left join russia_macroeconomic_final f on n.funding_year=f.year)
select 
name,
section_code,
subsection_code,
funding_year,
amount_thousand_rub,
amount_thousand_rub / 1000000 as amount_billion_rub,
planned_oil_usd,
planned_oil_rub,
avg_urals_usd,
avg_urals_rub,
dec_urals_usd,
dec_urals_rub,
planned_usd_rub,
avg_usd_rub,
oil_price_basis,
source_stage,
gdp_nominal_billion_rub,
gdp_constant_2021_billion_rub,
gdp_volume_index,
gdp_deflator_index,
planned_gdp_billion_rub,
cpi,
inflation_pct,
cpi_factor,
cumulative_factor
from table_1

-- Присоединение данных об инфляции к общей таблице
-- Создание представления russia_budget_plan_final ( пересчет сумм с учетом инфляции)
create view russia_budget_plan_final as
select 
*,
amount_billion_rub * adjustment_factor_2025 as amount_real_2025
from russia_budget_plan_adjusted f
     left join russia_inflation_adjustment_annual s on f.funding_year=s.year;

-- Пересчет итоговой таблицы с сокращенными статьями расходоы ФБ с учетом инфляции
-- Создание предсатвления russia_budget_sections_final
create view russia_budget_sections_final as
select
case 
	when name like 'В С Е Г О' then 'ВСЕГО'
    when name like 'ОБСЛУЖИВАНИЕ ГОСУДАРСТВЕННОГО И МУНИЦИПАЛЬНОГО ДОЛГА' then 'ОБСЛУЖИВАНИЕ ГОСУДАРСТВЕННОГО (МУНИЦИПАЛЬНОГО) ДОЛГА'
    when name like 'МЕЖБЮДЖЕТНЫЕ ТРАНСФЕРТЫ ОБЩЕГО ХАРАКТЕРА БЮДЖЕТАМ СУБЪЕКТОВ РОССИЙСКОЙ ФЕДЕРАЦИИ И МУНИЦИПАЛЬНЫХ ОБРАЗОВАНИЙ' then 'МЕЖБЮДЖЕТНЫЕ ТРАНСФЕРТЫ ОБЩЕГО ХАРАКТЕРА БЮДЖЕТАМ БЮДЖЕТНОЙ СИСТЕМЫ РОССИЙСКОЙ ФЕДЕРАЦИИ' else name end,
section_code,
funding_year,
adjustment_factor_2025,
inflation_type,
amount_thousand_rub,
amount_thousand_rub / 1000000 as amount_billion_rub,
(amount_thousand_rub / 1000000) * adjustment_factor_2025 as amount_real_2025
from budget_plan_all f
    left join russia_inflation_adjustment_annual s on f.funding_year=s.year
where (section_code != '' 
      and subsection_code = ''
      or (name like 'В С Е Г О' or name like 'ВСЕГО'))
      and (budget_year = funding_year or budget_year = 2027)
order by funding_year;


-- Создание справочника наименований статей бюджета расходов

create table budget_indicators_mapping (
    indicator text primary key,
    indicator_name_ru text not null,
    indicator_group text not null,
    section_code text);

insert into budget_indicators_mapping
    (indicator, indicator_name_ru, indicator_group, section_code)
values
-- Расходы бюджета
('expenses_total', 'Расходы бюджета — всего', 'expense', null),
('general_public_services', 'Общегосударственные вопросы', 'expense', '01'),
('national_defense', 'Национальная оборона', 'expense', '02'),
('national_security', 'Национальная безопасность и правоохранительная деятельность', 'expense', '03'),
('national_economy', 'Национальная экономика', 'expense', '04'),
('housing_utilities', 'Жилищно-коммунальное хозяйство', 'expense', '05'),
('environmental_protection', 'Охрана окружающей среды', 'expense', '06'),
('education', 'Образование', 'expense', '07'),
('culture_cinematography', 'Культура, кинематография', 'expense', '08'),
('healthcare', 'Здравоохранение', 'expense', '09'),
('social_policy', 'Социальная политика', 'expense', '10'),
('physical_culture_sports', 'Физическая культура и спорт', 'expense', '11'),
('mass_media', 'Средства массовой информации', 'expense', '12'),
('debt_service', 'Обслуживание государственного долга', 'expense', '13'),
('interbudgetary_transfers', 'Межбюджетные трансферты общего характера', 'expense', '14'),
-- Доходы бюджета
('revenue_total', 'Доходы бюджета — всего', 'revenue', null),
('oil_gas_revenue', 'Нефтегазовые доходы', 'revenue', null),
('non_oil_gas_revenue', 'Ненефтегазовые доходы', 'revenue', null),
('domestic_revenue', 'Внутренние доходы', 'revenue', null),
('import_revenue', 'Доходы от импорта', 'revenue', null),
('other_revenue', 'Прочие доходы', 'revenue', null),
('profit_tax', 'Налог на прибыль', 'revenue', null),
('personal_income_tax', 'Налог на доходы физических лиц', 'revenue', null),
('domestic_vat', 'НДС на внутренние товары и услуги', 'revenue', null),
('import_vat', 'НДС на импортируемые товары', 'revenue', null),
('domestic_excise', 'Внутренние акцизы', 'revenue', null),
('import_excise', 'Акцизы на импортируемые товары', 'revenue', null),
('import_duties', 'Ввозные таможенные пошлины', 'revenue', null),
-- Баланс бюджета
('budget_balance (-/+)', 'Дефицит / профицит бюджета', 'balance', null),
('non_oil_gas_deficit', 'Ненефтегазовый дефицит', 'balance', null),
-- Источники финансирования
('deficit_financing_total', 'Источники финансирования дефицита — всего', 'financing', null),
('domestic_financing', 'Внутреннее финансирование', 'financing', null),
('external_financing', 'Внешнее финансирование', 'financing', null),
('domestic_financing_excl_balances', 'Внутреннее финансирование без учёта изменения остатков', 'financing', null),
('domestic_borrowing', 'Внутренние заимствования', 'financing', null),
('external_borrowing', 'Внешние заимствования', 'financing', null),
('domestic_debt_repayment', 'Погашение внутреннего долга', 'financing', null),
('external_debt_repayment', 'Погашение внешнего долга', 'financing', null),
('other_domestic_financing', 'Прочие источники внутреннего финансирования', 'financing', null),
('other_external_financing', 'Прочие источники внешнего финансирования', 'financing', null),
('change_in_account_balances', 'Изменение остатков средств на счетах', 'financing', null),
('exchange_rate_difference', 'Курсовая разница', 'financing', null),
('budget_loans', 'Бюджетные кредиты', 'financing', null),
('loans_granted', 'Предоставленные кредиты', 'financing', null),
('loans_repaid', 'Возврат кредитов', 'financing', null),
('asset_sale_proceeds', 'Поступления от продажи активов', 'financing', null),
-- Государственный долг
('domestic_debt_balance', 'Объём внутреннего государственного долга', 'debt', null);

select
    indicator_group,
    count(*) as indicator_count
from budget_indicators_mapping
group by indicator_group
order by indicator_group;


--Сравнение плановых и фактических расходов по разделам ФБ 
select 
*
from russia_budget_sections_final 
order by 3,2

--Создание представления russia_budget_actual_final (наименования разделов сопоставлены со справочником  и все суммы пересчитаны с учетом инфляции)
create view russia_budget_actual_final as
select 
f.year,
f.indicator,
s.indicator_name_ru,
s.indicator_group,
s.section_code,
f.amount,
f.amount_real_2025,
f.planned_oil_usd,
f.oil_price_basis,
f.avg_urals_usd,
f.avg_urals_rub,
f.dec_urals_usd,
f.dec_urals_rub,
f.planned_usd_rub,
f.avg_usd_rub,
f.dec_usd_rub,
f.gdp_nominal_billion_rub,
f.gdp_constant_2021_billion_rub,
f.gdp_volume_index,
f.gdp_deflator_index,
f.planned_gdp_billion_rub,
f.cpi,
f.inflation_pct,
f.cpi_factor,
f.cumulative_factor,
f.adjustment_factor_2025
from russia_budget_actual_adjusted f
    left join budget_indicators_mapping s on f.indicator=s.indicator
order by f.year,s.section_code;

select * from russia_budget_sections_final

--Пересчет плановых доходов и расходов с учетом инфляции, создание представления russia_budget_plan_totals_final
create view russia_budget_plan_totals_final as
with table_1 as(
select
funding_year as year,
revenue_billion_rub,
expense_billion_rub,
oil_gas_revenue_billion_rub,
non_oil_gas_revenue_billion_rub,
source_file
from federal_budget_macro_forecasts_annual),

table_2 as(
select  
name,
funding_year,
amount_billion_rub as open_expense_billion_rub,
amount_real_2025 as open_expense_real_2025
from russia_budget_sections_final 
where name like 'ВСЕГО')

select 
f.year,
revenue_billion_rub,
revenue_billion_rub * t.adjustment_factor_2025 as revenue_bill_rub_2025,
expense_billion_rub,
expense_billion_rub * t.adjustment_factor_2025 as expense_bill_rub_2025,
oil_gas_revenue_billion_rub,
oil_gas_revenue_billion_rub * t.adjustment_factor_2025 as oil_gas_revenue_bill_rub_2025,
non_oil_gas_revenue_billion_rub,
non_oil_gas_revenue_billion_rub * t.adjustment_factor_2025 as non_oil_gas_revenue_bill_rub_2025,
source_file,
t.adjustment_factor_2025,
open_expense_billion_rub,
open_expense_real_2025
from table_1 f
    left join table_2 s on f.year=s.funding_year
    left join russia_inflation_adjustment_annual t on f.year=t.year;

-- Сравнение плановых и фактических показателей ФБ
-- Создание представления russia_budget_execution_annual
create view russia_budget_execution_annual as
with table_3 as(
select 
year,
MAX(case 
	when indicator like 'revenue_total' then amount end) as revenue_actual ,
MAX(case 
	when indicator like 'expenses_total' then amount end) as expense_actual,
MAX(case 
	when indicator like 'revenue_total' then amount_real_2025 end) as revenue_actual_real_2025 ,
MAX(case 
	when indicator like 'expenses_total' then amount_real_2025 end) as expense_actual_real_2025
from russia_budget_actual_final 
where indicator like 'revenue_total' or  indicator like 'expenses_total'
group by 1),


table_4 as(
select
year,
revenue_billion_rub as revenue_plan,
revenue_bill_rub_2025 as revenue_plan_real_2025 ,
expense_billion_rub as expense_plan,
expense_bill_rub_2025 as expense_plan_real_2025,
open_expense_real_2025 as open_expense_real_2025_plan
from russia_budget_plan_totals_final)

select 
*,
revenue_actual - revenue_plan as revenue_diff,
revenue_actual_real_2025 - revenue_plan_real_2025 as revenue_diff_real_2025,
expense_actual - expense_plan as expense_diff,
expense_actual_real_2025 - expense_plan_real_2025 as expense_diff_real_2025,
revenue_plan - expense_plan as budget_balance_plan,
revenue_actual - expense_actual as budget_balance_actual,
revenue_plan_real_2025 - expense_plan_real_2025 as budget_balance_plan_real_2025,
revenue_actual_real_2025 - expense_actual_real_2025 as budget_balance_actual_real_2025,
revenue_actual *100.0 / revenue_plan as revenue_execution_pct,
expense_actual *100.0 / expense_plan  as expense_execution_pct
from table_3 f
    right join table_4 s using (year);


select * from russia_budget_actual_final 
select * from russia_budget_plan_totals_final