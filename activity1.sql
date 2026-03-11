CREATE TABLE IF NOT EXISTS RESTRAUNT(
NAME TEXT,
NEIGHBORHOOD TEXT,
CUISINE TEXT,
REVIEW REAL,
PRICE REAL,
HEALTH TEXT
);
INSERT INTO RESTRAUNT(NAME,NEIGHBORHOOD,CUISINE,REVIEW,PRICE,HEALTH)VALUES
  ('Peter', 'Brooklyn', 'Steak', 4.4, 2000, 'A'),
  ('Jongro', 'Midtown', 'Korean', 3.5, 3000, 'A'),
  ('Pocha', 'Midtown', 'Pizza', 4.0, 1490, 'B'),
  ('Lighthouse', 'Queens', 'Chinese', 3.9, 3567, 'A'),
  ('Minca', 'Downtown', 'American', 4.6, 1000, ''),
  ('Marea', 'Chinatown', 'Chinese', 3.0, 500, ''),
  ('Dirty Candy', 'Uptown', 'Italian', 4.9, 300, 'B'),
  ('Di Fara Pizza', 'Brooklyn', 'Pizza', 3.8, 666, 'A'),
  ('Golden Unicorn', 'Uptown', 'Italian', 3.8, 3000, 'A');
/*1)What are the distinct neighborhood*/
SELECT DISTINCT NEIGHBORHOOD FROM RESTRAUNT;
/*2)What are the distinct cuisine types?*/
SELECT DISTINCT CUISINE FROM RESTRAUNT;
/*3)Suppose we would like some Chinese takeout. What are our options?*/
SELECT * FROM RESTRAUNT WHERE CUISINE='Chinese';
/*4)Return all the restaurants with reviews of 4 and above.*/
SELECT * FROM RESTRAUNT WHERE REVIEW>=4.0;
/*5)Suppose Abbi and Ilana want to have dinner
. Return all the restaurants that are Italian
and price 1000-3000*/
SELECT * FROM RESTRAUNT WHERE CUISINE='Italian' AND PRICE IN(1000,3000);
/*6)If you want to find Italian restaurants with exactly 300 bucks*/
SELECT * FROM RESTRAUNT WHERE PRICE=300;
/*7)Your FIREND Trey can’t remember the exact name of a restaurant he went to but 
he knows it contains the word ‘Candy’ in it. Can you find it for him using a query?*/
SELECT * FROM RESTRAUNT WHERE NAME LIKE '%Candy%';
/*8)Let’s order delivery to the house! Find all
  the close-by spots in Midtown, Downtown or Chinatown*/
SELECT * FROM RESTRAUNT WHERE NEIGHBORHOOD IN ('Midtown','Downtown','Chinatown');
/*9)Find all the health grade pending restaurants (empty values).*/
SELECT * FROM RESTRAUNT WHERE HEALTH='' OR HEALTH IS NULL;
/*10)Create a Top 4 Restaurants Ranking based on reviews*/
SELECT DISTINCT NAME FROM RESTRAUNT 
ORDER BY REVIEW DESC 
LIMIT 4;