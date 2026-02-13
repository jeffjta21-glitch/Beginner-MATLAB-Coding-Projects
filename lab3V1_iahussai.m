%{
    Student name: Ismail Hussain
    Student CCID: iahussai
    Own contribution 95(%)
    Other contribution 5(%)
	
    Copyright (c) 2020, Dileepan Joseph
    All rights reserved.
	
    I got help from the MATLAB function on how to use the plot function and
    legend.
   
	To avoid plagiarism, list the names of persons, whose code, ideas, 
    images, or data are used in any derivative work. To avoid cheating, 
    list the names of persons, other than your course or lab instructor 
    who provided compositional assistance.  

    After each name, including the student's, enter in parentheses an 
    estimate of the person's contributions in percent. Without these 
    numbers, which add to 100%, follow-up questions will be asked.
 
    For an unknown person, e.g., an anonymous online source that should 
    be avoided, enter a code name in uppercase, e.g., SAURON, and 
    email the lab instructor prior to submission with 
    the corresponding URL.

%}

clear; %deletes all the saved variables
clc; %clears the Command Window

disp('Version 1')
%------------Students edit/write their code here--------------------------%
%------------Remove any code that is unnecessary--------------------------%
NewBalance = zeros(1,216);
NewBalance(1) = 2000; %creating a variable to store the bank account balance
ArtTuition = 5550; %creating a variable to store the price of Art tuition
ScienceTuition = 6150;  %creating a variable to store the price of Science Tuition
EngineeringTuition = 6550;  %creating a variable to store the price of Engineering Tuition
TotalArtTuition = 0;    %creating a variable to store the added total price of the last 4 years of university for Art Tuition
TotalScienceTuition = 0;    %creating a variable to store the added total price of the last 4 years of university for Science Tuition
TotalEngineeringTuition = 0;    %creating a variable to store the added total price of the last 4 years of university for Engineering Tuition


for index = 2:216   %Creating a for loop to calculate the balance of the bank account 216 months or 18 years from now
    NewBalance(index) = NewBalance(index-1) + (NewBalance(index-1)*.0625/12) + 200;  %Calculations done based on the given formula
end 

for index = 1:21    %Creating a for loop to calculate the price of tuition 22 years from now
    ArtTuition = ArtTuition+(ArtTuition*.07);   %calculating price of Art Tuition according to given formula
    ScienceTuition = ScienceTuition +(ScienceTuition*.07);  %calculating price of Science Tuition according to given formula
    EngineeringTuition = EngineeringTuition + (EngineeringTuition*.07); %calculating price of Engineering Tuition according to given formula
     while index>17 %creating a while loop to add up the tuition prices 18 years from now to 22 years from now
        TotalArtTuition =  TotalArtTuition + ArtTuition;    %Calculating the total added up price of Art tuiion from 18 years from now to 22 years from now
        TotalScienceTuition = TotalScienceTuition + ScienceTuition ;    %Calculating the total added up price of Science tuiion from 18 years from now to 22 years from now
        TotalEngineeringTuition = EngineeringTuition + TotalEngineeringTuition; %%Calculating the total added up price of Engineering tuiion from 18 years from now to 22 years from now
        break
    end
end
    fprintf('Savings Amount: %.2f\n',NewBalance(216));   %Displaying output values
    fprintf('Art Tuition Cost: %.2f\n',TotalArtTuition);     %Displaying output values
    fprintf('Science Tuition Cost: %.2f\n',TotalScienceTuition);     %Displaying output values
    fprintf('Engineering Tuition Cost: %.2f\n',TotalEngineeringTuition);     %Displaying output values
    


NewBalance2 = zeros(1,18);  %creating a new vector to hold the account balance after I convert it from having monthly data to yearly data
NewArtTuition = zeros(1,19);    %Creating a vector to hold the total cost of 4 years of art tuition from 18-22 years from now, to make it easeir to plot
NewScienceTuition = zeros(1,19);    %Creating a vector to hold the total cost of 4 years of Science tuition from 18-22 years from now, to make it easeir to plot
NewEngineeringTuition = zeros(1,19);    %Creating a vector to hold the total cost of 4 years of Engineering tuition from 18-22 years from now, to make it easeir to plot

counterOne = 1; %Creating a counter variable for the for loop below
for index = 0:12:216    %creating a for loop to convert the montly account balance to a montly account balance
    if index < 1    %creating an if statement to properly assign the values to the new vector NewBalance2
        NewBalance2(counterOne) = NewBalance(index+1);  %asigning values
        counterOne = counterOne + 1;
    else
        NewBalance2(counterOne) = NewBalance(index);    %assinging values
        counterOne = counterOne + 1;
    end
end    

for index = 1:19    %Creating a for loop to asigning values to the NewArtTuition vector
    NewArtTuition(index) = TotalArtTuition; %Asigning values 
end

for index = 1:19    %Creating a for loop to asign values to the NewScienceTuition vector
    NewScienceTuition(index) = TotalScienceTuition; % Asigning values
end

for index = 1:19    %creating a for loop to asign values to the NewEngineeringTuition vector
    NewEngineeringTuition(index) = TotalEngineeringTuition; % Asigning values
end

plot(0:length(NewBalance2)-1,NewBalance2);  %Creating a graph for the account balance/savings
xlabel('Years');    %adding a label to the x axis
ylabel('Amount-Dollars');   %adding a label to the y axis
title('Version 1 - Savings vs Tuition Cost');   % adding a title to the graph

hold on     %making sure the graph dosen't get overwritten by the other graphs I want to plot alongside it

plot(0:length(NewArtTuition)-1,NewArtTuition);  %plotting the graph for total cost of 4 years of tution for Art degrees starting from 18 years from now

plot(0:length(NewScienceTuition)-1,NewScienceTuition);  %plotting the graph for total cost of 4 years of tution for Science degrees starting from 18 years from now


plot(0:length(NewEngineeringTuition)-1,NewEngineeringTuition);  %plotting the graph for total cost of 4 years of tution for Engineering degrees starting from 18 years from now


legend('Savings','Art','Science','Engineering','Location', 'southeast');    %Creating a legend to help viewers understand the graph

hold off    %turning off the 'hold on' function
























%----------------------------Program Ends---------------------------------%