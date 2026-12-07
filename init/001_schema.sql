create schema if not exists raw;
create schema if not exists analytics;
create table if not exists raw.loan_snapshot (
  loan_id bigint primary key, customer_id bigint not null, segment text not null,
  origination_date date not null, outstanding_vnd bigint not null check(outstanding_vnd>=0),
  dpd integer not null check(dpd>=0)
);
create or replace view analytics.segment_exposure as select segment,count(*) loan_count,sum(outstanding_vnd) outstanding_vnd from raw.loan_snapshot group by segment;
