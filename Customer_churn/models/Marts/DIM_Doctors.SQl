{{ config(materialized = 'table') }}

with raw_departments as (select * from {{ref('INT_Hospital_Billing')}})

select distinct department_key,department,doctor_name from raw_departments
where department is not null