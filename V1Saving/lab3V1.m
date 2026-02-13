%{
    Student name:
    Student CCID:
    Own contribution (%)
    Other contribution (%)
	
    Copyright (c) 2020, Dileepan Joseph
    All rights reserved.
	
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

NewBalance = zeros(1,216); %creating a vector full of zeros to store the bank account balance
NewBalance(1) = 2000;   %Assigning a value to the first spot of the vector
ArtTuition = zeros(1,21);
ArtTuition(1) = 5550; %creating a variable to store the price of Art tuition
ScienceTuition = zeros(1,21);
ScienceTuition(1) = 6150;  %creating a variable to store the price of Science Tuition
EngineeringTuition = zeros(1,21);
EngineeringTuition(1) = 6550;  %creating a variable to store the price of Engineering Tuition
TotalArtTuition = 0;    %creating a variable to store the added total price of the last 4 years of university for Art Tuition
TotalScienceTuition = 0;    %creating a variable to store the added total price of the last 4 years of university for Science Tuition
TotalEngineeringTuition = 0;    %creating a variable to store the added total price of the last 4 years of university for Engineering Tuition


for index = 2:216   %Creating a for loop to calculate the balance of the bank account 216 months or 18 years from now
    NewBalance(index) = NewBalance(index-1) + (NewBalance(index-1)*.0625/12) + 200;  %Calculations done based on the given formula
end 

for index = 2:21    %Creating a for loop to calculate the price of tuition 22 years from now
    ArtTuition(index) = ArtTuition(index-1)+(ArtTuition(index-1)*.07);   %calculating price of Art Tuition according to given formula
    ScienceTuition(index) = ScienceTuition(index-1) +(ScienceTuition(index-1)*.07);  %calculating price of Science Tuition according to given formula
    EngineeringTuition(index) = EngineeringTuition(index-1) + (EngineeringTuition(index-1)*.07); %calculating price of Engineering Tuition according to given formula
     while index>17 %creating a while loop to add up the tuition prices 18 years from now to 22 years from now
        TotalArtTuition =  TotalArtTuition + ArtTuition(index);    %Calculating the total added up price of Art tuiion from 18 years from now to 22 years from now
        TotalScienceTuition = TotalScienceTuition + ScienceTuition(index) ;    %Calculating the total added up price of Science tuiion from 18 years from now to 22 years from now
        TotalEngineeringTuition = EngineeringTuition(index) + TotalEngineeringTuition; %%Calculating the total added up price of Engineering tuiion from 18 years from now to 22 years from now
        break
    end
end
    fprintf('Savings Amount: %.2f\n',NewBalance(216));   %Displaying output values
    fprintf('Art Tuition Cost: %.2f\n',TotalArtTuition);     %Displaying output values
    fprintf('Science Tuition Cost: %.2f\n',TotalScienceTuition);     %Displaying output values
    fprintf('Engineering Tuition Cost: %.2f\n',TotalEngineeringTuition);     %Displaying output values
    
    
plot(1:216,NewBalance);
xlim([0 20]);
ylim([0,100000]);
xlabel('years')
ylabel('Amount-Dollars');
title('Version 1: Savings vs Tuition');

hold on

plot(1:18,ArtTuition(21));

plot(1:18,ScienceTuition(21));

plot(1:18,EngineeringTuition(21));

hold off 





%counter = zeros(1,216);
%counter(1) = 1;
%for i = 2:216
    %counter(i) = counter(i-1) + 1;
%end
%fprintf('counter(last value) = %2.0f\n',counter(end))
%plot(1:length(counter),counter)
%xlim([0 216])
%ylim([0 216])










asdfg = zeros(0,3);










%----------------------------Program Ends---------------------------------%