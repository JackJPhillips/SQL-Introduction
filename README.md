# SQL Introduction

This project was completed as part of a Data Technician bootcamp, focusing on developing core SQL skills to extract, analyze, and interpret insights from retail and sales datasets.

## Project Overview

Using SQL, I explored the northwind database. The project involved writing and optimizing queries to simulate answering real-world business questions, such as filtering by countries, employee data, and joining different tables.

## Skills Demonstrated

- Writing queries using `SELECT`, `WHERE`, `ORDER BY`, and `GROUP BY`
- Merging tables using the `JOIN` function to combine data across multiple sources
- Filtering and sorting data to highlight key insights
- Aggregating data to calculate totals, averages, and other metrics
- Interpreting query results to support data-driven decision-making

## SQL Work

### Basic Exploring

The first thing I did was explore the data, pulling all info from a table before eventually exploring specific columns. The first step for this is to use the `SELECT` and `FROM` functions. `*` is a quick way of selecting all the columns from a table.

<div align="center">
<img width="413" height="264" alt="image" src="https://github.com/user-attachments/assets/0d145b2f-59f7-4b10-a3e6-944b3ad9099e" />

<div align="center">
<img width="319" height="331" alt="image" src="https://github.com/user-attachments/assets/8981b1a2-f0da-4195-bcf2-3ed6d8d68f3d" />

<div align="center">
<img width="405" height="454" alt="image" src="https://github.com/user-attachments/assets/f5c7feb0-9be1-4842-a9ae-b65933967a4a" />

<div align="left">

Using the `DISTINCT` function I could then see specific values in certain columns such as the differnt countries within the data.

<div align="center">
<img width="350" height="479" alt="image" src="https://github.com/user-attachments/assets/9faf0d28-0874-478d-81bc-9dbe37d281b1" />

<div align="left">

This can be combined with the `COUNT` function in order to just show the number of unique values in a column.

<div align="center">
<img width="304" height="149" alt="image" src="https://github.com/user-attachments/assets/b3dec437-5171-4564-92d6-a58fb48e6cef" />

<div align="left">

### Filtering Data
Filtering was then the next step, using `WHERE` can easily make only the required data in the columns appear.

<div align="center">
<img width="672" height="264" alt="image" src="https://github.com/user-attachments/assets/ec6237d3-6652-401d-b3eb-b256bdda7711" />

<div align="left">

Combined with the `COUNT` function again here is an exmaple of quickly seeing the number of customers located in the USA.

<div align="center">
<img width="247" height="173" alt="image" src="https://github.com/user-attachments/assets/cb164c17-48ff-4ee9-9595-7123f6f7ec51" />

<div align="left">
You can filter by ranges too.

<div align="center">
<img width="726" height="326" alt="image" src="https://github.com/user-attachments/assets/efded711-6895-46f0-b0c4-ff059811e9de" />

<div align="left">
  
You can use multiple filters either pulling more info with the `OR` or refine down the data even more using `AND` where all requirements must be met.

<div align="center">
<img width="397" height="171" alt="image" src="https://github.com/user-attachments/assets/0dee0e56-5456-4732-b874-f4d9799190a8" />

<img width="708" height="356" alt="image" src="https://github.com/user-attachments/assets/183b5b63-5909-4a01-98c7-b8d7bdbb72d5" />

<div align="left">

`NOT` can also be used to exclude data.

<div align="center">
<img width="750" height="335" alt="image" src="https://github.com/user-attachments/assets/341bffab-6325-4d07-9f26-45568b495e39" />

<div align="left">

### Sorting Data

The `ORDER BY` function is used to arrange the data in a table.

<div align="center">
<img width="755" height="409" alt="image" src="https://github.com/user-attachments/assets/456a6db3-ed2f-449d-bf41-68177708fd46" />

<img width="848" height="420" alt="image" src="https://github.com/user-attachments/assets/8654ffc3-ef01-4cfc-a2ad-175c6573578c" />

<div align="left">

If only a certain amount of data needs to be shown either for top results or just to check the prompt use has worked as intended, `LIMIT` can be used.

<div align="center">
<img width="796" height="251" alt="image" src="https://github.com/user-attachments/assets/b5b7a1e4-bf1e-46af-ba66-c1bd04854b79" />

<div align="left">

### Calculations
`min()` and `max()` can be used on columns within a table.

<img width="191" height="133" alt="image" src="https://github.com/user-attachments/assets/541c4585-4b45-440c-b850-5f6c4c13a2d3" />
<img width="215" height="147" alt="image" src="https://github.com/user-attachments/assets/87613d05-d516-4934-858e-ac359106a362" />

Below are also examples of `avg` for an average and `sum` for a total.

<img width="191" height="145" alt="image" src="https://github.com/user-attachments/assets/139aec0f-5cfb-442b-966a-ad9160eb4b9f" />
<img width="192" height="137" alt="image" src="https://github.com/user-attachments/assets/7aaaaf96-9619-4610-90da-2d65df82942f" />

### LIKE Filtering

It is possible to search and filter results based upon partial match to string data within the rows. The `LIKE` function makes it easy to scan data and `%` is used to represent any string.

<div align="center">
<img width="746" height="232" alt="image" src="https://github.com/user-attachments/assets/3569938e-7152-45fc-93fb-e64627e921b0" />

<img width="721" height="285" alt="image" src="https://github.com/user-attachments/assets/9510ccb7-b232-4be5-9590-81f0300f5903" />

<img width="747" height="226" alt="image" src="https://github.com/user-attachments/assets/e993d781-d2a7-4b7b-8d16-2848c2d518f6" />

<div align="left">

`_` is wildcard and is a way of denoting a character in the function, this means that you can specify a certain number or certain length of a string you are searching for without knowing what letters there actually are.

<div align="center">
<img width="754" height="411" alt="image" src="https://github.com/user-attachments/assets/553266d2-ed47-476f-b3a9-2467e03eb979" />

<div align="left">

`IN` can also be used if all of the variables are in the same column.

<div align="center">
<img width="802" height="431" alt="image" src="https://github.com/user-attachments/assets/88882f1b-f61a-48b1-92d5-ebaa8928854f" />
<img width="779" height="433" alt="image" src="https://github.com/user-attachments/assets/909c130e-0dec-44f9-b682-c74d125dfbdd" />

<div align="left">

There is also a way to search a range just using the `BETWEEN` and `AND` function.

<div align="center">
<img width="660" height="404" alt="image" src="https://github.com/user-attachments/assets/f390eebb-116f-401a-98f2-3c9cfd9df194" />

<div align="left">

### Joins

There is a way to only pull data from one table based upon details present in another, this is done with a sub query.

<div align="center">

<img width="1127" height="417" alt="image" src="https://github.com/user-attachments/assets/dbb8ad36-9323-4fdf-9b1a-375e15339856" />

<div align="left">

However, there is a function `JOIN` which allows you to merge two tables and show all of the data connected into one place.

<div align="center">
<img width="1139" height="504" alt="image" src="https://github.com/user-attachments/assets/5a48d385-1859-4e25-9121-8f0279114219" />

<div align="left">

When merging all data `NULL` values can be present.

<div align="center">
<img width="750" height="446" alt="image" src="https://github.com/user-attachments/assets/bb036653-4b6e-4b2c-8d04-48814d692318" />

<img width="814" height="443" alt="image" src="https://github.com/user-attachments/assets/e700922f-277c-4a51-b918-5bbc27c6eec8" />

<div align="left">

### Group By

If you wish to use aggregate functions such as `count` and `sum` within table results the `GROUP BY` function must be used.

<div align="center">
<img width="1026" height="420" alt="image" src="https://github.com/user-attachments/assets/6e53f0dc-e1d6-485b-9595-cdc42ebc71e9" />

<div align="left">
So if a business wanted to know how many orders had been handled by each of the shipping companies and the data was held across two different tables, we can combine everything we have done above in order to get a simple, straightforward answer.

<div align="center">
<img width="894" height="249" alt="image" src="https://github.com/user-attachments/assets/2e58b4e3-afad-4337-8268-c1b83cbeea32" />

<div align="left">

We can make these more complex too and pull even more specific data.

<div align="center">
<img width="773" height="234" alt="image" src="https://github.com/user-attachments/assets/98a3f36b-a51e-49b9-a080-7cad9b9754f0" />
<img width="769" height="359" alt="image" src="https://github.com/user-attachments/assets/5737b102-29a7-4aef-9c01-fb552a020790" />










<div align="left">
  
## Outcome

This project helped solidify my understanding of relational databases and how to use SQL to turn raw data into actionable insights. It also laid the groundwork for more advanced data analysis and reporting tasks in future roles.
