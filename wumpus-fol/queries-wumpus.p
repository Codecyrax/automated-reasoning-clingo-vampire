
include('kb-wumpus.p').
include('facts-wumpus.p').


tff(query1, conjecture, ~Pit(1, 1)).  
tff(query2, conjecture, Pit(2, 2)).  
tff(query3, conjecture, ~Wumpus(3, 1)).  
tff(query4, conjecture, Wumpus(4, 2)).  
tff(query5, conjecture, Glitter(3, 3)).  
tff(query6, conjecture, ~Glitter(4, 4)). 
tff(query7, conjecture, safe(1, 3)).  