%{
    Student name: Ismail Hussain
    Student CCID: iahussai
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
%------------------Do Not Edit--------------------------------------------%
%The user will only enter in numbers to this program. The first number entered is 1-9.
code_str = input('Please enter a code to break: ','s'); %get input code from user and save it as a string
digits = code_str - '0';%convert string to an array
%students, please ensure you understand what these two lines do :-)  Edward Tiong
%------------------Do Not Edit--------------------------------------------%

%------------Students write their code here-------------------------------------%
if size(digits) > 9 | size(digits) < 9
    disp('Decoy message: Not a nine digit number');

elseif mod(sum(digits),2) > 0
    disp('Decoy message: Sum is odd');
    
elseif mod(sum(digits),2) == 0
    rescuedayNum = digits(1) * digits(3) - digits(5);
    if rescuedayNum > 7 | rescuedayNum < 0
        disp('Decoy message: Invalid rescue day');
    else
        rescueday ='';
        switch(rescuedayNum)
            case 1
               rescueday = 'Monday';
            elseif rescuedayNum ==2
                rescueday ='Tuesday';
            elseif rescuedayNum ==3
                rescueday = 'Wednesday';
            elseif rescuedayNum==4
                rescueday = 'Thursday';
            elseif rescuedayNum == 5
                rescueday ='Friday';
            elseif rescuedayNum == 6
                rescueday = 'Saturday';
            elseif rescuedayNum == 7
                rescueday = 'Sunday';
            
    

























%----------------------------Program Ends---------------------------------%
