-- create database and schema for the project components if it is not already exists, if exists then it will skip
create database if not exists finance_news_db;
create schema if not exists finance_news_db.news_schema;

-- creating now the table to store the data
create or replace table finance_news_db.news_schema.latest_news (
    id int autoincrement primary key, 
    headline varchar(1000), 
    source varchar(200), 
    link varchar(2000), 
    summary varchar(5000), 
    created_at_timestamp_ntz default current_timestamp()
);