
alter table emails drop foreign key emails_ibfk_1;
alter table clerks drop foreign key clerks_ibfk_1;
alter table monitors drop foreign key monitors_ibfk_1;
alter table staff drop foreign key staff_ibfk_1;
alter table folks drop foreign key folks_ibfk_1;
alter table voting_centers drop foreign key voting_centers_ibfk_1;
alter table residences drop foreign key residences_ibfk_1;
alter table schedules drop foreign key schedules_ibfk_1;
alter table schedules drop foreign key schedules_ibfk_2;
alter table operating_periods drop foreign key operating_periods_ibfk_1;
alter table choice drop foreign key choice_ibfk_1;
alter table voting_registry drop foreign key voting_registry_ibfk_1;
alter table voting_registry drop foreign key voting_registry_ibfk_2;
alter table voting_registry drop foreign key voting_registry_ibfk_3;
alter table casted_votes drop foreign key casted_votes_ibfk_1;
alter table casted_votes drop foreign key casted_votes_ibfk_2;

drop table if exists staff;
drop table if exists monitors;
drop table if exists clerks;
drop table if exists emails;
drop table if exists folks;
drop table if exists places;
drop table if exists residences;
drop table if exists voting_centers;
drop table if exists schedules;
drop table if exists operating_periods;
drop table if exists ballots;
drop table if exists choice;
drop table if exists voting_registry;
drop table if exists casted_votes;

 -- Drop database if done
 -- drop database electiondb;