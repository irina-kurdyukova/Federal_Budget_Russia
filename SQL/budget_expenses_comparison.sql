select 
count(*) as cnt
from federal_budget fb 

select
*
from federal_budget fb 

select 
count(*)
from budget_plan_2011 bp 

-- горизонтальное объединение таблиц по одному показателю "ВСЕГО" (2011-2027)    
select 
b_11.name,
b_11.amount_thousand_rub as "2011",
b_12.amount_thousand_rub as "2012",
b_13.amount_thousand_rub as "2013",
b_14.amount_thousand_rub as "2014",
b_15.amount_thousand_rub as "2015",
b_16.amount_thousand_rub as "2016",
b_17.amount_thousand_rub as "2017",
b_18.amount_thousand_rub as "2018",
b_19.amount_thousand_rub as "2019",
b_20.amount_thousand_rub as "2020",
b_21.amount_thousand_rub as "2021",
b_22.amount_thousand_rub as "2022",
b_23.amount_thousand_rub as "2023",
b_24.amount_thousand_rub as "2024",
b_25.amount_thousand_rub as "2025",
b_26.amount_thousand_rub as "2026",
b_27.amount_thousand_rub as "2027",
b_28.amount_thousand_rub as "2028",
b_29.amount_thousand_rub as "2029"
from budget_plan_2011 b_11
    join budget_plan_2012 b_12 on b_11.section_code=b_12.section_code 
                               and b_11.subsection_code=b_12.subsection_code
    join budget_plan_2013 b_13 on b_11.section_code=b_13.section_code 
                               and b_11.subsection_code=b_13.subsection_code
    join budget_plan_2014 b_14 on b_11.section_code=b_14.section_code 
                               and b_11.subsection_code=b_14.subsection_code
    join budget_plan_2015 b_15 on b_11.section_code=b_15.section_code 
                               and b_11.subsection_code=b_15.subsection_code
    join budget_plan_2016 b_16 on b_11.section_code=b_16.section_code 
                               and b_11.subsection_code=b_16.subsection_code
    join budget_plan_2017 b_17 on b_11.section_code=b_17.section_code 
                               and b_11.subsection_code=b_17.subsection_code
    join budget_plan_2018 b_18 on b_11.section_code=b_18.section_code 
                               and b_11.subsection_code=b_18.subsection_code
    join budget_plan_2019 b_19 on b_11.section_code=b_19.section_code 
                               and b_11.subsection_code=b_19.subsection_code
    join budget_plan_2020 b_20 on b_11.section_code=b_20.section_code 
                              and b_11.subsection_code=b_20.subsection_code
    join budget_plan_2021 b_21 on b_11.section_code=b_21.section_code 
                               and b_11.subsection_code=b_21.subsection_code
    join budget_plan_2022 b_22 on b_11.section_code=b_22.section_code 
                               and b_11.subsection_code=b_22.subsection_code
    join budget_plan_2023 b_23 on b_11.section_code=b_23.section_code 
                               and b_11.subsection_code=b_23.subsection_code
    join budget_plan_2024 b_24 on b_11.section_code=b_24.section_code 
                               and b_11.subsection_code=b_24.subsection_code
    join budget_plan_2025 b_25 on b_11.section_code=b_25.section_code 
                               and b_11.subsection_code=b_25.subsection_code
    join budget_plan_2026 b_26 on b_11.section_code=b_26.section_code 
                               and b_11.subsection_code=b_26.subsection_code
    join budget_plan_2027 b_27 on b_11.section_code=b_27.section_code 
                               and b_11.subsection_code=b_27.subsection_code
    join budget_plan_2027 b_28 on b_11.section_code=b_28.section_code 
                               and b_11.subsection_code=b_28.subsection_code
    join budget_plan_2027 b_29 on b_11.section_code=b_29.section_code 
                               and b_11.subsection_code=b_29.subsection_code
 where b_11.name like 'ВСЕГО' and b_11.funding_year = 2011
   and b_12.name like 'ВСЕГО' and b_12.funding_year = 2012
   and b_13.name like 'ВСЕГО' and b_13.funding_year = 2013
   and b_14.name like 'ВСЕГО' and b_14.funding_year = 2014
   and b_15.name like 'ВСЕГО' and b_15.funding_year = 2015
   and b_16.name like 'ВСЕГО' and b_16.funding_year = 2016
   and b_17.name like 'ВСЕГО' and b_17.funding_year = 2017
   and b_18.name like 'ВСЕГО' and b_18.funding_year = 2018
   and b_19.name like 'ВСЕГО' and b_19.funding_year = 2019
   and b_20.name like 'ВСЕГО' and b_20.funding_year = 2020
   and b_21.name like 'ВСЕГО' and b_21.funding_year = 2021
   and b_22.name like 'ВСЕГО' and b_22.funding_year = 2022
   and b_23.name like 'ВСЕГО' and b_23.funding_year = 2023
   and b_24.name like 'ВСЕГО' and b_24.funding_year = 2024
   and b_25.name like 'ВСЕГО' and b_25.funding_year = 2025
   and b_26.name like 'В С Е Г О' and b_26.funding_year = 2026
   and b_27.name like 'ВСЕГО' and b_27.funding_year = 2027
   and b_28.name like 'ВСЕГО' and b_28.funding_year = 2028
   and b_29.name like 'ВСЕГО' and b_29.funding_year = 2029
   


-- вертикальное объединение таблиц и создание представления (2011-2027)
CREATE VIEW budget_plan_all as  
select * from budget_plan_2011
UNION ALL
select * from budget_plan_2012
UNION ALL
select * from budget_plan_2013
UNION ALL
select * from budget_plan_2014
UNION ALL
select * from budget_plan_2015
UNION ALL
select * from budget_plan_2016
UNION ALL
select * from budget_plan_2017
UNION ALL
select * from budget_plan_2018
UNION ALL
select * from budget_plan_2019
UNION ALL
select * from budget_plan_2020
UNION ALL
select * from budget_plan_2021
UNION ALL
select * from budget_plan_2022
UNION ALL
select * from budget_plan_2023
UNION ALL
select * from budget_plan_2024
UNION ALL
select * from budget_plan_2025
UNION ALL
select * from budget_plan_2026
UNION ALL
select * from budget_plan_2027;

-- проверка полноты данных
select 
count(*),
min(funding_year),
max(funding_year)
from budget_plan_all

select
budget_year,
funding_year,
amount_thousand_rub
from budget_plan_all
where ((name like 'В С Е Г О' or name like 'ВСЕГО') and budget_year = funding_year)
or ((name like 'В С Е Г О' or name like 'ВСЕГО') and budget_year = 2027)
order by funding_year;

-- создание единой таблицы расходов 2011-2029

with main_table as(
select
case 
	when name like 'В С Е Г О' then 'ВСЕГО'
    when name like 'ОБСЛУЖИВАНИЕ ГОСУДАРСТВЕННОГО И МУНИЦИПАЛЬНОГО ДОЛГА' then 'ОБСЛУЖИВАНИЕ ГОСУДАРСТВЕННОГО (МУНИЦИПАЛЬНОГО) ДОЛГА'
    when name like 'МЕЖБЮДЖЕТНЫЕ ТРАНСФЕРТЫ ОБЩЕГО ХАРАКТЕРА БЮДЖЕТАМ СУБЪЕКТОВ РОССИЙСКОЙ ФЕДЕРАЦИИ И МУНИЦИПАЛЬНЫХ ОБРАЗОВАНИЙ' then 'МЕЖБЮДЖЕТНЫЕ ТРАНСФЕРТЫ ОБЩЕГО ХАРАКТЕРА БЮДЖЕТАМ БЮДЖЕТНОЙ СИСТЕМЫ РОССИЙСКОЙ ФЕДЕРАЦИИ' else name end,
section_code,
max(case 
	when funding_year = 2011 then amount_thousand_rub else null end) as "2011",
max(case
	when funding_year = 2012 then amount_thousand_rub else null end) as "2012",
max(case
	when funding_year = 2013 then amount_thousand_rub else null end) as "2013",
max(case
	when funding_year = 2014 then amount_thousand_rub else null end) as "2014",
max(case
	when funding_year = 2015 then amount_thousand_rub else null end) as "2015",
max(case
	when funding_year = 2016 then amount_thousand_rub else null end) as "2016",
max(case
	when funding_year = 2017 then amount_thousand_rub else null end) as "2017",
max(case
	when funding_year = 2018 then amount_thousand_rub else null end) as "2018",
max(case
	when funding_year = 2019 then amount_thousand_rub else null end) as "2019",
max(case
	when funding_year = 2020 then amount_thousand_rub else null end) as "2020",
max(case
	when funding_year = 2021 then amount_thousand_rub else null end) as "2021",
max(case
	when funding_year = 2022 then amount_thousand_rub else null end) as "2022",
max(case
	when funding_year = 2023 then amount_thousand_rub else null end) as "2023",
max(case
	when funding_year = 2024 then amount_thousand_rub else null end) as "2024",
max(case
	when funding_year = 2025 then amount_thousand_rub else null end) as "2025",
max(case
	when funding_year = 2026 then amount_thousand_rub else null end) as "2026",
max(case
	when funding_year = 2027 then amount_thousand_rub else null end) as "2027",
max(case
	when funding_year = 2028 then amount_thousand_rub else null end) as "2028",
max(case
	when funding_year = 2029 then amount_thousand_rub else null end) as "2029"
from budget_plan_all
where (section_code != '' 
      and subsection_code = ''
      or (name like 'В С Е Г О' or name like 'ВСЕГО'))
      and (budget_year = funding_year or budget_year = 2027)
group by 1,2)
      
select 
'ИТОГО'::text as name,
'':: text as section_code,
sum("2011")as "2011",
sum("2012")as "2012",
sum("2013")as "2013",
sum("2014")as "2014",
sum("2015")as "2015",
sum("2016")as "2016",
sum("2017")as "2017",
sum("2018")as "2018",
sum("2019")as "2019",
sum("2020")as "2020",
sum("2021")as "2021",
sum("2022")as "2022",
sum("2023")as "2023",
sum("2024")as "2024",
sum("2025")as "2025",
sum("2026")as "2026",
sum("2027")as "2027",
sum("2028")as "2028",
sum("2029")as "2029"
from main_table
where name != 'ВСЕГО'
group by 1

union all

select 
*
from main_table
order by 1;

-- создание представления budget_sections_comparison
CREATE VIEW budget_sections_comparison as 
with main_table as(
select
case 
	when name like 'В С Е Г О' then 'ВСЕГО'
    when name like 'ОБСЛУЖИВАНИЕ ГОСУДАРСТВЕННОГО И МУНИЦИПАЛЬНОГО ДОЛГА' then 'ОБСЛУЖИВАНИЕ ГОСУДАРСТВЕННОГО (МУНИЦИПАЛЬНОГО) ДОЛГА'
    when name like 'МЕЖБЮДЖЕТНЫЕ ТРАНСФЕРТЫ ОБЩЕГО ХАРАКТЕРА БЮДЖЕТАМ СУБЪЕКТОВ РОССИЙСКОЙ ФЕДЕРАЦИИ И МУНИЦИПАЛЬНЫХ ОБРАЗОВАНИЙ' then 'МЕЖБЮДЖЕТНЫЕ ТРАНСФЕРТЫ ОБЩЕГО ХАРАКТЕРА БЮДЖЕТАМ БЮДЖЕТНОЙ СИСТЕМЫ РОССИЙСКОЙ ФЕДЕРАЦИИ' else name end,
section_code,
max(case 
	when funding_year = 2011 then amount_thousand_rub else null end) as "2011",
max(case
	when funding_year = 2012 then amount_thousand_rub else null end) as "2012",
max(case
	when funding_year = 2013 then amount_thousand_rub else null end) as "2013",
max(case
	when funding_year = 2014 then amount_thousand_rub else null end) as "2014",
max(case
	when funding_year = 2015 then amount_thousand_rub else null end) as "2015",
max(case
	when funding_year = 2016 then amount_thousand_rub else null end) as "2016",
max(case
	when funding_year = 2017 then amount_thousand_rub else null end) as "2017",
max(case
	when funding_year = 2018 then amount_thousand_rub else null end) as "2018",
max(case
	when funding_year = 2019 then amount_thousand_rub else null end) as "2019",
max(case
	when funding_year = 2020 then amount_thousand_rub else null end) as "2020",
max(case
	when funding_year = 2021 then amount_thousand_rub else null end) as "2021",
max(case
	when funding_year = 2022 then amount_thousand_rub else null end) as "2022",
max(case
	when funding_year = 2023 then amount_thousand_rub else null end) as "2023",
max(case
	when funding_year = 2024 then amount_thousand_rub else null end) as "2024",
max(case
	when funding_year = 2025 then amount_thousand_rub else null end) as "2025",
max(case
	when funding_year = 2026 then amount_thousand_rub else null end) as "2026",
max(case
	when funding_year = 2027 then amount_thousand_rub else null end) as "2027",
max(case
	when funding_year = 2028 then amount_thousand_rub else null end) as "2028",
max(case
	when funding_year = 2029 then amount_thousand_rub else null end) as "2029"
from budget_plan_all
where (section_code != '' 
      and subsection_code = ''
      or (name like 'В С Е Г О' or name like 'ВСЕГО'))
      and (budget_year = funding_year or budget_year = 2027)
group by 1,2)
      
select 
'ИТОГО'::text as name,
'':: text as section_code,
sum("2011")as "2011",
sum("2012")as "2012",
sum("2013")as "2013",
sum("2014")as "2014",
sum("2015")as "2015",
sum("2016")as "2016",
sum("2017")as "2017",
sum("2018")as "2018",
sum("2019")as "2019",
sum("2020")as "2020",
sum("2021")as "2021",
sum("2022")as "2022",
sum("2023")as "2023",
sum("2024")as "2024",
sum("2025")as "2025",
sum("2026")as "2026",
sum("2027")as "2027",
sum("2028")as "2028",
sum("2029")as "2029"
from main_table
where name != 'ВСЕГО'
group by 1

union all

select 
*
from main_table
order by 1;


-- создание представления budget_subsections_comparison
CREATE VIEW budget_subsections_comparison as 
select
*
from budget_plan_all

-- проверка наименований статей расходов на уникальность
with all_section as(
select 
*
from budget_subsections_comparison
where section_code != ''
    and subsection_code != ''
    and target_code = ''
    and expense_type_code = ''
    and (budget_year = funding_year or budget_year = '2027')
    and (funding_year  between  '2011' and'2029')
order by section_code,subsection_code,budget_year,funding_year),

changed_subsections as(
select
section_code,
subsection_code,
count(distinct name)
from all_section
group by section_code,subsection_code
having count(distinct name) > 1)

select 
distinct name,
all_s.section_code,
all_s.subsection_code
from all_section all_s 
     join changed_subsections cs on all_s.section_code=cs.section_code 
     and all_s.subsection_code=cs.subsection_code
order by 2,3

-- Унификация наименований подразделов бюджета
with unique_section as(
select 
case 
	when name like 'Функционирование Правительства Российской Федерации, высших исполнительных органов государственной власти субъектов Российской Федерации, местных администраций' then 'Функционирование Правительства Российской Федерации, высших исполнительных органов субъектов Российской Федерации, местных администраций'
	when name like 'Обеспечение деятельности финансовых, налоговых и таможенных органов и органов финансового (финансово- бюджетного) надзора' then 'Обеспечение деятельности финансовых, налоговых и таможенных органов и органов финансового (финансово-бюджетного) надзора'
	when name like 'Реализация международных обязательств в сфере военно- технического сотрудничества' then 'Реализация международных обязательств в сфере военно-технического сотрудничества'
	when name like 'Органы прокуратуры' then 'Органы прокуратуры и следствия'
	when name like 'Войска национальной гвардии Российской Федерации' then 'Внутренние войска/Войска национальной гвардии Российской Федерации'
	when name like 'Внутренние войска' then 'Внутренние войска/Войска национальной гвардии Российской Федерации'
	when name like 'Гражданская оборона' then 'Защита населения и территории от чрезвычайных ситуаций природного и техногенного характера, гражданская оборона'
	when name like 'Обеспечение пожарной безопасности' then 'Защита населения и территории от чрезвычайных ситуаций природного и техногенного характера, пожарная безопасность'
	when name like 'Воспроизводство минерально- сырьевой базы' then 'Воспроизводство минерально-сырьевой базы'
	when name like 'Другие вопросы в области жилищно- коммунального хозяйства' then 'Другие вопросы в области жилищно-коммунального хозяйства'
	when name like 'Дополнительное образование детей' then 'Дополнительное образование детей/Начальное профессиональное образование'
	when name like 'Начальное профессиональное образование' then 'Дополнительное образование детей/Начальное профессиональное образование'
	when name like 'Высшее образование' then 'Высшее и послевузовское профессиональное образование'
	when name like 'Молодежная политика' then 'Молодежная политика и оздоровление детей'
	when name like 'Обслуживание государственного (муниципального) внутреннего долга' then 'Обслуживание государственного внутреннего и муниципального долга'
	when name like 'Обслуживание государственного внешнего долга' then 'Обслуживание государственного (муниципального) внешнего долга'
	else name end as name,
section_code,
subsection_code,
funding_year,
amount_thousand_rub
from budget_plan_all
where section_code != ''
    and subsection_code != ''
    and target_code = ''
    and expense_type_code = ''
    and (budget_year = funding_year or budget_year = '2027')
    and (funding_year  between  '2011' and'2029')
order by section_code,subsection_code,funding_year)

select 
section_code,
subsection_code,
funding_year,
count(*)
from unique_section
group by 1,2,3
having count(*) > 1

--- Создание представления с унифицированными наименованиями статей расходов
CREATE VIEW budget_subsections_normalized AS
select 
case 
	when name like 'Функционирование Правительства Российской Федерации, высших исполнительных органов государственной власти субъектов Российской Федерации, местных администраций' then 'Функционирование Правительства Российской Федерации, высших исполнительных органов субъектов Российской Федерации, местных администраций'
	when name like 'Обеспечение деятельности финансовых, налоговых и таможенных органов и органов финансового (финансово- бюджетного) надзора' then 'Обеспечение деятельности финансовых, налоговых и таможенных органов и органов финансового (финансово-бюджетного) надзора'
	when name like 'Реализация международных обязательств в сфере военно- технического сотрудничества' then 'Реализация международных обязательств в сфере военно-технического сотрудничества'
	when name like 'Органы прокуратуры' then 'Органы прокуратуры и следствия'
	when name like 'Войска национальной гвардии Российской Федерации' then 'Внутренние войска/Войска национальной гвардии Российской Федерации'
	when name like 'Внутренние войска' then 'Внутренние войска/Войска национальной гвардии Российской Федерации'
	when name like 'Гражданская оборона' then 'Защита населения и территории от чрезвычайных ситуаций природного и техногенного характера, гражданская оборона'
	when name like 'Обеспечение пожарной безопасности' then 'Защита населения и территории от чрезвычайных ситуаций природного и техногенного характера, пожарная безопасность'
	when name like 'Воспроизводство минерально- сырьевой базы' then 'Воспроизводство минерально-сырьевой базы'
	when name like 'Другие вопросы в области жилищно- коммунального хозяйства' then 'Другие вопросы в области жилищно-коммунального хозяйства'
	when name like 'Дополнительное образование детей' then 'Дополнительное образование детей/Начальное профессиональное образование'
	when name like 'Начальное профессиональное образование' then 'Дополнительное образование детей/Начальное профессиональное образование'
	when name like 'Высшее образование' then 'Высшее и послевузовское профессиональное образование'
	when name like 'Молодежная политика' then 'Молодежная политика и оздоровление детей'
	when name like 'Обслуживание государственного (муниципального) внутреннего долга' then 'Обслуживание государственного внутреннего и муниципального долга'
	when name like 'Обслуживание государственного внешнего долга' then 'Обслуживание государственного (муниципального) внешнего долга'
	else name end as name,
section_code,
subsection_code,
funding_year,
amount_thousand_rub
from budget_plan_all
where section_code != ''
    and subsection_code != ''
    and target_code = ''
    and expense_type_code = ''
    and (budget_year = funding_year or budget_year = '2027')
    and (funding_year  between  '2011' and'2029')
order by section_code,subsection_code,funding_year;


--- Разворот таблицы вправо по годам
select
name,
section_code,
subsection_code,
max(case 
	when funding_year = 2011 then amount_thousand_rub else null end) as "2011",
max(case
	when funding_year = 2012 then amount_thousand_rub else null end) as "2012",
max(case
	when funding_year = 2013 then amount_thousand_rub else null end) as "2013",
max(case
	when funding_year = 2014 then amount_thousand_rub else null end) as "2014",
max(case
	when funding_year = 2015 then amount_thousand_rub else null end) as "2015",
max(case
	when funding_year = 2016 then amount_thousand_rub else null end) as "2016",
max(case
	when funding_year = 2017 then amount_thousand_rub else null end) as "2017",
max(case
	when funding_year = 2018 then amount_thousand_rub else null end) as "2018",
max(case
	when funding_year = 2019 then amount_thousand_rub else null end) as "2019",
max(case
	when funding_year = 2020 then amount_thousand_rub else null end) as "2020",
max(case
	when funding_year = 2021 then amount_thousand_rub else null end) as "2021",
max(case
	when funding_year = 2022 then amount_thousand_rub else null end) as "2022",
max(case
	when funding_year = 2023 then amount_thousand_rub else null end) as "2023",
max(case
	when funding_year = 2024 then amount_thousand_rub else null end) as "2024",
max(case
	when funding_year = 2025 then amount_thousand_rub else null end) as "2025",
max(case
	when funding_year = 2026 then amount_thousand_rub else null end) as "2026",
max(case
	when funding_year = 2027 then amount_thousand_rub else null end) as "2027",
max(case
	when funding_year = 2028 then amount_thousand_rub else null end) as "2028",
max(case
	when funding_year = 2029 then amount_thousand_rub else null end) as "2029"
from budget_subsections_normalized
group by name,section_code,subsection_code
order by section_code,subsection_code;









