
% ==========================================
% DIGITAL PLATFORM CONNECTING FARMERS TO BUYERS
% Knowledge Representation and Reasoning
% CSS 2210
% ==========================================

% 1. FARMERS
farmer(john).
farmer(mary).
farmer(peter).

% 2. BUYERS
buyer(supermarket).
buyer(hotel).
buyer(greengrocer).

% 3. AGRICULTURAL PRODUCTS
product(maize).
product(tomatoes).
product(potatoes).
product(cabbages).

% 4. PRODUCTS PRODUCED BY FARMERS
produces(john, maize).
produces(john, tomatoes).
produces(mary, potatoes).
produces(mary, cabbages).
produces(peter, tomatoes).

% 5. PRODUCTS REQUIRED BY BUYERS
wants(supermarket, maize).
wants(supermarket, tomatoes).
wants(hotel, potatoes).
wants(greengrocer, tomatoes).
wants(greengrocer, cabbages).

% 6. PRODUCT PRICES
offers(john, maize, 50).
offers(john, tomatoes, 80).
offers(mary, potatoes, 60).
offers(mary, cabbages, 40).
offers(peter, tomatoes, 75).

% 7. LOCATIONS
located(john, nyeri).
located(mary, nanyuki).
located(peter, karatina).

% 8. RELIABLE BUYERS
reliable(supermarket).
reliable(hotel).

% 9. MATCHING RULE
matches(Farmer, Buyer) :-
    farmer(Farmer),
    buyer(Buyer),
    produces(Farmer, Product),
    wants(Buyer, Product).

% 10. MATCHING WITH RELIABLE BUYERS
reliable_match(Farmer, Buyer) :-
    matches(Farmer, Buyer),
    reliable(Buyer).

% 11. FIND FARMERS PRODUCING A PRODUCT
find_farmers(Product, Farmer) :-
    produces(Farmer, Product).

% 12. FIND BUYERS WHO WANT A PRODUCT
find_buyers(Product, Buyer) :-
    wants(Buyer, Product).

% 13. FIND PRODUCT PRICE
product_price(Farmer, Product, Price) :-
    offers(Farmer, Product, Price).

% 14. DISPLAY ALL FARMERS
all_farmers(Farmer) :-
    farmer(Farmer).

% 15. DISPLAY ALL BUYERS
all_buyers(Buyer) :-
    buyer(Buyer).
