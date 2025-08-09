-- 6 places, distributed among 2 cities and 2 states
INSERT INTO places VALUES ("41461", "Whimsical Ct.", "Leonardtown", "Maryland", "20650", 10.3, 11.2);
INSERT INTO places VALUES ("22775", "Deer Haven Ln.", "Leonardtown", "Maryland", "20619", 7.4, 6.4);
INSERT INTO places VALUES ("68239", "Sesame St.", "Leonardtown", "Maryland", "17703", 2.1, 2.3);
INSERT INTO places VALUES ("58267", "Stardew Valley", "Pittsburg", "Pennsylvania", "20573", 11.2, 0.2);
INSERT INTO places VALUES ("11113", "The Pineapple", "Pittsburg", "Pennsylvania", "10274", 5.5, 25.2);
INSERT INTO places VALUES ("30241", "Elm Street", "Pittsburg", "Pennsylvania", "55931", 6.3, 6.3);

INSERT INTO residences VALUES(10.3, 11.2);
INSERT INTO residences VALUES(7.4, 6.4);
INSERT INTO residences VALUES(5.5, 25.2);

-- 12 folks
INSERT INTO folks VALUES ("0000000000000000", "Jonas", "Tividor", "JJ", "2003-04-07", "2403099492", "3016042704", 10.3, 11.2);
INSERT INTO folks VALUES ("1111111111111111", "Andy", "Castellon", NULL, "2002-08-11", "2405870903", NULL, 7.4, 6.4);
INSERT INTO folks VALUES ("2222222222222222", "Rafael", "Mota", "Raf", "2002-12-15", "2986444447", "102935874", 7.4, 6.4);
INSERT INTO folks VALUES ("3333333333333333", "Noelle", "Tividor", "Bell", "2001-11-09", "2409256698", "1293820192", 10.3, 11.2);
INSERT INTO folks VALUES ("4444444444444444", "Spongebob", "Squarepants", NULL, "1998-02-22", "391203925", NULL, 5.5, 25.2);
INSERT INTO folks VALUES ("5555555555555555", "Ava", "Chaloshteri", "Avercado", "2003-04-07", "2404835730", NULL, 5.5, 25.2);
INSERT INTO folks VALUES ("6666666666666666", "Christian", "Parkins", "Chris", "2003-11-2", "5165905903", "1023021023", 5.5, 25.2);
INSERT INTO folks VALUES ("7777777777777777", "Emily", "Wilhelm", NULL, "2002-05-14", "2023392342", NULL, 10.3, 11.2);
INSERT INTO folks VALUES ("8888888888888888", "Patricia", "Volpatti", "Patty", "1999-08-23", "1205881222", NULL, 7.4, 6.4);
INSERT INTO folks VALUES ("9999999999999999", "Benjamin", "Long", "Ben", "2003-06-22", "0932171122", "1234567890", 5.5, 25.2);
INSERT INTO folks VALUES ("0101010101010101", "Maria", "Castellon", NULL, "1964-04-06", "2039941134", NULL, 7.4, 6.4);
INSERT INTO folks VALUES ("0202020202020202", "Sanoj", "Rodivit", "Evil", "2003-07-04", "2949903042", NULL, 10.3, 11.2);

-- 6 staff
INSERT INTO staff VALUES("0000000000000000");
INSERT INTO staff VALUES("1111111111111111");
INSERT INTO staff VALUES("2222222222222222");
INSERT INTO staff VALUES("3333333333333333");
INSERT INTO staff VALUES("4444444444444444");
INSERT INTO staff VALUES("5555555555555555");

-- 3 voting centers, each with 4 operating periods
INSERT INTO voting_centers VALUES(2.1, 2.3, "AAAA");
INSERT INTO operating_periods VALUES("AAAA", "2024-11-22 00:00:00", "2024-11-22 23:59:59");
INSERT INTO operating_periods VALUES("AAAA", "2024-11-23 00:00:00", "2024-11-23 23:59:59");
INSERT INTO operating_periods VALUES("AAAA", "2024-12-22 00:00:00", "2024-12-22 23:59:59");
INSERT INTO operating_periods VALUES("AAAA", "2024-12-23 00:00:00", "2024-12-23 23:59:59");

INSERT INTO voting_centers VALUES(11.2, 0.2, "BBBB");
INSERT INTO operating_periods VALUES("BBBB", "2024-11-22 00:00:00", "2024-11-22 23:59:59");
INSERT INTO operating_periods VALUES("BBBB", "2024-11-23 00:00:00", "2024-11-23 23:59:59");
INSERT INTO operating_periods VALUES("BBBB", "2024-12-22 00:00:00", "2024-12-22 23:59:59");
INSERT INTO operating_periods VALUES("BBBB", "2024-12-23 00:00:00", "2024-12-23 23:59:59");

INSERT INTO voting_centers VALUES(6.3, 6.3, "CCCC");
INSERT INTO operating_periods VALUES("CCCC", "2024-11-22 00:00:00", "2024-11-22 23:59:59");
INSERT INTO operating_periods VALUES("CCCC", "2024-11-23 00:00:00", "2024-11-23 23:59:59");
INSERT INTO operating_periods VALUES("CCCC", "2024-12-22 00:00:00", "2024-12-22 23:59:59");
INSERT INTO operating_periods VALUES("CCCC", "2024-12-23 00:00:00", "2024-12-23 23:59:59");


-- 4 ballots, each with 3 possible answers
INSERT INTO ballots VALUES("DDDD", "Should people be allowed to eat ice cream?", "2024-11-20 11:30:00", "2024-11-27 11:30:00");
INSERT INTO choice VALUES("DDDD", "YES");
INSERT INTO choice VALUES("DDDD", "NO");
INSERT INTO choice VALUES("DDDD", "ABSTAIN");

INSERT INTO ballots VALUES("EEEE", "Should the state increase funding for public education by raising the sales tax by 0.5%??", "2024-11-20 11:30:00", "2024-11-27 11:30:00");
INSERT INTO choice VALUES("EEEE", "YES");
INSERT INTO choice VALUES("EEEE", "NO");
INSERT INTO choice VALUES("EEEE", "ABSTAIN");

INSERT INTO ballots VALUES("FFFF", "Shall the city issue $500 million in bonds to improve public transportation infrastructure?", "2024-11-20 11:30:00", "2024-11-27 11:30:00");
INSERT INTO choice VALUES("FFFF", "YES");
INSERT INTO choice VALUES("FFFF", "NO");
INSERT INTO choice VALUES("FFFF", "ABSTAIN");

INSERT INTO ballots VALUES("GGGG", "Does Ava deserve to win cards?", "2024-11-20 11:30:00", "2024-11-27 11:30:00");
INSERT INTO choice VALUES("GGGG", "YES");
INSERT INTO choice VALUES("GGGG", "NO");
INSERT INTO choice VALUES("GGGG", "ABSTAIN");

-- 24 voting registrations, distributed among 3 ballots, 3 centers, and 2 months
INSERT INTO voting_registry VALUES(1, "0000000000000000", "AAAA", "2024-11-22", "DDDD");
INSERT INTO voting_registry VALUES(2, "1111111111111111", "AAAA", "2024-12-22", "DDDD");
INSERT INTO voting_registry VALUES(3, "2222222222222222", "AAAA", "2024-11-22", "DDDD");
INSERT INTO voting_registry VALUES(4, "3333333333333333", "AAAA", "2024-12-22", "DDDD");
INSERT INTO voting_registry VALUES(5, "4444444444444444", "AAAA", "2024-11-22", "DDDD");
INSERT INTO voting_registry VALUES(6, "5555555555555555", "AAAA", "2024-12-22", "DDDD");
INSERT INTO voting_registry VALUES(7, "6666666666666666", "AAAA", "2024-11-22", "DDDD");
INSERT INTO voting_registry VALUES(8, "7777777777777777", "AAAA", "2024-12-22", "DDDD");

INSERT INTO voting_registry VALUES(9, "8888888888888888", "BBBB", "2024-11-22", "EEEE");
INSERT INTO voting_registry VALUES(10, "9999999999999999", "BBBB", "2024-12-22", "EEEE");
INSERT INTO voting_registry VALUES(11, "0101010101010101", "BBBB", "2024-11-22", "EEEE");
INSERT INTO voting_registry VALUES(12, "0202020202020202", "BBBB", "2024-12-22", "EEEE");
INSERT INTO voting_registry VALUES(13, "0000000000000000", "BBBB", "2024-11-22", "EEEE");
INSERT INTO voting_registry VALUES(14, "1111111111111111", "BBBB", "2024-12-22", "EEEE");
INSERT INTO voting_registry VALUES(15, "2222222222222222", "BBBB", "2024-11-22", "EEEE");
INSERT INTO voting_registry VALUES(16, "3333333333333333", "BBBB", "2024-12-22", "EEEE");

INSERT INTO voting_registry VALUES(17, "4444444444444444", "CCCC", "2024-11-22", "GGGG");
INSERT INTO voting_registry VALUES(18, "5555555555555555", "CCCC", "2024-12-22", "GGGG");
INSERT INTO voting_registry VALUES(19, "6666666666666666", "CCCC", "2024-11-22", "GGGG");
INSERT INTO voting_registry VALUES(20, "7777777777777777", "CCCC", "2024-12-22", "GGGG");
INSERT INTO voting_registry VALUES(21, "8888888888888888", "CCCC", "2024-11-22", "GGGG");
INSERT INTO voting_registry VALUES(22, "9999999999999999", "CCCC", "2024-12-22", "GGGG");
INSERT INTO voting_registry VALUES(23, "0101010101010101", "CCCC", "2024-11-22", "GGGG");
INSERT INTO voting_registry VALUES(24, "0202020202020202", "CCCC", "2024-12-22", "GGGG");

-- 18 cast votes, distributed among 2 ballots
INSERT INTO casted_votes VALUES ("DDDD", 1, "2024-11-22 05:05:00", "YES");
INSERT INTO casted_votes VALUES ("DDDD", 2, "2024-12-22 05:05:00", "NO");
INSERT INTO casted_votes VALUES ("DDDD", 3, "2024-11-22 05:05:00", "ABSTAIN");
INSERT INTO casted_votes VALUES ("DDDD", 4, "2024-12-22 05:05:00", "YES");
INSERT INTO casted_votes VALUES ("DDDD", 5, "2024-11-22 05:05:00", "NO");
INSERT INTO casted_votes VALUES ("DDDD", 6, "2024-12-22 05:05:00", "ABSTAIN");
INSERT INTO casted_votes VALUES ("DDDD", 7, "2024-11-22 05:05:00", "YES");
INSERT INTO casted_votes VALUES ("DDDD", 8, "2024-12-22 05:05:00", "NO");
INSERT INTO casted_votes VALUES ("DDDD", 9, "2024-11-22 05:05:00", "ABSTAIN");

INSERT INTO casted_votes VALUES ("EEEE", 10, "2024-12-22 05:05:00", "YES");
INSERT INTO casted_votes VALUES ("EEEE", 11, "2024-11-22 05:05:00", "NO");
INSERT INTO casted_votes VALUES ("EEEE", 12, "2024-12-22 05:05:00", "ABSTAIN");
INSERT INTO casted_votes VALUES ("EEEE", 13, "2024-11-22 05:05:00", "YES");
INSERT INTO casted_votes VALUES ("EEEE", 14, "2024-12-22 05:05:00", "NO");
INSERT INTO casted_votes VALUES ("EEEE", 15, "2024-11-22 05:05:00", "ABSTAIN");
INSERT INTO casted_votes VALUES ("EEEE", 16, "2024-12-22 05:05:00", "YES");
INSERT INTO casted_votes VALUES ("EEEE", 17, "2024-11-22 05:05:00", "NO");
INSERT INTO casted_votes VALUES ("EEEE", 18, "2024-12-22 05:05:00", "ABSTAIN");


-- Additional Data for Queries
INSERT INTO emails VALUES ("0000000000000000", "jjtividor@gmail.com");
INSERT INTO emails VALUES ("0000000000000000", "jonast1@umbc.edu");
INSERT INTO emails VALUES ("0000000000000000", "jonas.tividor@example.com");
INSERT INTO emails VALUES ("1111111111111111", "andy.castellon@workmail.com");
INSERT INTO emails VALUES ("1111111111111111", "andyc@university.edu");
INSERT INTO emails VALUES ("2222222222222222", "rafael.mota@gmail.com");
INSERT INTO emails VALUES ("2222222222222222", "raf.mota@company.org");
INSERT INTO emails VALUES ("3333333333333333", "noelle.tividor@example.com");
INSERT INTO emails VALUES ("3333333333333333", "bell.noelle@tividorgroup.com");
INSERT INTO emails VALUES ("4444444444444444", "spongebob@squarepants.com");
INSERT INTO emails VALUES ("4444444444444444", "spongebob@nickelodeon.com");
INSERT INTO emails VALUES ("5555555555555555", "ava.chaloshteri@gmail.com");
INSERT INTO emails VALUES ("6666666666666666", "christian.parkins@university.edu");
INSERT INTO emails VALUES ("6666666666666666", "chris.parkins@company.com");
INSERT INTO emails VALUES ("6666666666666666", "cparkins@workplace.org");
INSERT INTO emails VALUES ("7777777777777777", "emily.wilhelm@gmail.com");
INSERT INTO emails VALUES ("7777777777777777", "emily.w@school.edu");
INSERT INTO emails VALUES ("8888888888888888", "patricia.volpatti@gmail.com");
INSERT INTO emails VALUES ("8888888888888888", "patty.volpatti@domain.com");
INSERT INTO emails VALUES ("9999999999999999", "benjamin.long@workmail.com");
INSERT INTO emails VALUES ("0101010101010101", "maria.castellon@gmail.com");
INSERT INTO emails VALUES ("0202020202020202", "sanoj.rodivit@gmail.com");
INSERT INTO emails VALUES ("0202020202020202", "evil.sanoj@domain.com");

INSERT INTO places VALUES ("10001", "Graveyard", "Ghostville", "Underworld", "00000", 100.0, 100.0);

INSERT INTO voting_centers VALUES(100.0, 100.0, "XXXX");

INSERT INTO places VALUES ("12345", "TempStreet", "Leonardtown", "Maryland", "54321", 5.0, 5.0);
INSERT INTO voting_centers VALUES(5.0, 5.0, "ABCD");
INSERT INTO voting_registry VALUES(100, "0000000000000000", "ABCD", "2024-11-22", "DDDD");

INSERT INTO voting_registry VALUES(103, "0000000000000000", "BBBB", "2024-11-22", "DDDD");
INSERT INTO voting_registry VALUES(104, "0000000000000000", "CCCC", "2024-11-22", "DDDD");

