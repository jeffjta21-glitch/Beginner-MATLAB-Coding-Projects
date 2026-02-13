%{
    Student name: Ismail Hussain
    Student CCID: iahussai
    Own contribution 95(%)
    Other contribution 5(%)
	
    Copyright (c) 2020, Dileepan Joseph
    All rights reserved.

	Used MATLAB'S Help function to understand how fprintf works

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

disp('Version 2')
%------------------Do Not Edit--------------------------------------------%
%The user will only enter in numbers to this program. The first number entered is 1-9.
code_str = input('Please enter a code to break: ','s'); %get input code from user and save it as a string
digits = code_str - '0';%convert string to an array
%students, please ensure you understand what these two lines do :-)  Edward Tiong
%------------------Do Not Edit--------------------------------------------%

%------------Students write their code here-------------------------------------%
if size(digits) > 9 | size(digits) < 9 % creating an if statment to verify the size of the password
    disp('Decoy message: Not a nine digit number'); % Displaying that the password is incorrect as it isnt 9 charachters

elseif mod(sum(digits),2) > 0  % creating an elseif statment for if the password passes the first test
    disp('Decoy message: Sum is odd'); % text displaying that the password is incorrect after failing the second test
    
elseif mod(sum(digits),2) == 0 % Creating a third elseif statment if the password passes the past two tests
    rescuedayNum = digits(1) * digits(3) - digits(5); % creating a variable to store the value containg the day of the operation coded in the password
    if rescuedayNum > 7 || rescuedayNum < 0  % creating a fourth test to verify the authenticity of the password
        disp('Decoy message: Invalid rescue day'); % text displaying that the password is incorrect if it fails the foruth test
    else
        rescueday ='';  % creating a variable to store the day of the rescue after it has been converted from the password
        switch(rescuedayNum) % creating a switch statement to decode the hidden operation day from the password
            case 1
               rescueday = 'Monday'; % decodeation of password based on the values in the password
            case 2 
                rescueday ='Tuesday';  % decodeation of password based on the values in the password
            case 3
                rescueday = 'Wednesday'; % decodeation of password based on the values in the password
            case 4 
                rescueday = 'Thursday'; % decodeation of password based on the values in the password
            case 5
                rescueday ='Friday';  % decodeation of password based on the values in the password
            case 6
                rescueday = 'Saturday';  % decodeation of password based on the values in the password
            case 7
                rescueday = 'Sunday';  % decodeation of password based on the values in the password
        end
        
        RandevoupointNum= digits(2) * digits(4) -digits(6); % creating a variable to store the coded location of the randevouz point from the password
         if mod(RandevoupointNum,3) == 0 % if statment that serves as a means of extracting randevouz location from the password
             RandevoupointNum = digits(7) - digits(9); % assinging values to the varaible that stores the coded location of the randevouz point 
         else
             RandevoupointNum = digits(8) - digits(9); % assinging values to the varaible that stores the coded location of the randevouz point
         end
         
         if RandevoupointNum > 7 || RandevoupointNum < 0 % statement that serves as a fifth test for password verification
             disp('Decoy Message: Invalid rendezvous point'); % text that shows that the password given is not authentic
         else
             Randevoupoint = ''; % creating variable to store decoded location of randevouz point
            switch(RandevoupointNum) % creating a switch statment to decode the reandevou point from the password
                case 1
                    Randevoupoint = 'Bridge';   %assigning values to variable
                    fprintf('Rescue on %6s at %6s',rescueday, Randevoupoint); % outputting the location of the randevous point as well as the day of the operation based on password data
                case 2 
                    Randevoupoint ='Library';   %assigning values to variable
                    fprintf('Rescue on %6s at %6s',rescueday, Randevoupoint); % outputting the location of the randevous point as well as the day of the operation based on password data
                case 3
                    Randevoupoint = ' The river Crossing';  %assigning values to variable
                    fprintf('Rescue on %6s at %6s',rescueday, Randevoupoint);   % outputting the location of the randevous point as well as the day of the operation based on password data
                case 4 
                    Randevoupoint = 'Airport';  %assigning values to variable
                    fprintf('Rescue on %6s at %6s',rescueday, Randevoupoint);   % outputting the location of the randevous point as well as the day of the operation based on password data
                case 5
                    Randevoupoint ='Bus Terminal';  %assigning values to variable
                    fprintf('Rescue on %6s at %6s',rescueday, Randevoupoint); % outputting the location of the randevous point as well as the day of the operation based on password data
                case 6
                    Randevoupoint = 'Hospital';     %assigning values to variable
                    fprintf('Rescue on %6s at %6s',rescueday, Randevoupoint); % outputting the location of the randevous point as well as the day of the operation based on password data
                case 7
                    Randevoupoint = 'St. Peters Church';    %assigning values to variable
                    fprintf('Rescue on %6s at %6s',rescueday, Randevoupoint); % outputting the location of the randevous point as well as the day of the operation based on password data
            end
         end
    end
end

            
            
            
    

























%----------------------------Program Ends---------------------------------%
