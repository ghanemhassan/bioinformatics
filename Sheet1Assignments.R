#probem1
number1 <- 84;
number1 %% 2 == 0;

number1 %% 3 == 0;

number1 %% 2 == 0 & number1 %% 3 == 0;

number1 %% 5 == 0 | number1 %% 7 == 0;


#problem2
numper2  <- -9;
result <- round((sqrt(abs(numper2)))^3, 2);
print(result)


#problem3
salary <- 6200;
experience <- 4;

senior <- salary > 8000 & experience >= 5;
mid <- salary >= 6000 & experience >= 3;

#problem4
a <- 15;
b <- 20; 
c <- 25

a < b & b < c;
(a + b) > c;
(a * c) %% b == 0;


#problem5
number3 <- 96;

number3 %% 2 == 0;
number3 %% 3 == 0;
number3 %% 4 == 0;

number3 %% 3 == 0 & number3 %% 4 == 0;

number3 %% 2 == 0 & number3 %% 5 != 0;
