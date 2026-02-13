%{
    Student name: Ismail Hussain
    Student CCID:iahussai
    Own contribution 95(%)
    Other contribution 5(%) 
    
Goalm(TA) explained to me how to use the sum function
	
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

disp('Version 2') %display which version you are currently working on
%------------------Do Not Edit--------------------------------------------%
A = [23 78 9;-3 5 4; 21 -1 99]; % create matrix A
disp('Matrix A:') % display text to command window
disp(A) % display the contents of A to the command window
%------------------Do Not Edit--------------------------------------------%

%------------Students write their code here-------------------------------%
B = [-6 24 77;71 -2 19; 1 5 -11]; % Create matrix B
disp('Matrix B:'); % display text to command window
disp(B); % display the contents of B to the command window

C = A(2,:); % Create array C which consists of row 2 of matrix A
disp('Row 2 in Matrix A:'); % display text to command window
disp(C); % display the contents of array C
 

C = B(:,1); % create array C which consists of column 1 from matrix B
disp('Column 1 in Matrix B:'); % display text to command window
disp(C); % Display the contents of array C


disp('Sum of Matrix B:'); % Display text to command window
disp(sum(B)); % Display the contents of C

C = A + B; % create matrix C that holds the values of matrix A added to matrix B
disp('Adding Matrices A and B:'); % Display text to command window
disp(C); % Display the contents of C


C = A .*B; % create matrix C that holds values of matrix A array multiplied to matrix B
disp('Array multiplication of A and B:'); % Display text to command window
disp(C); % Display the contents of C


C = A * B ; % Create matrix C that holds values of Matrix A Matrix multiplied to matrix B
disp('Matrix multiplication of A and B:'); % Display text to command window
disp(C); % Display the contents of C

C = B * A; % Create matrix C that holds values of Matrix B Matrix multiplied to Matrix A
disp('Matrix multiplication of B and A'); % Display text to command window
disp(C); % Display the contents of C

disp('ENCMP100 Final Mark Calculator'); % Display text to command window
disp('Please enter the following information in percentage form'); % Display text to command window
AssignVal = zeros(1,6); % Creating a matrix to store all the percentages of the student's assignments
AssignVal(1) = input('Assignment #1: '); %Getting and storing score for assignment 1
AssignVal(2) = input('Assignment #2: '); %Getting and storing score for assignment 2
AssignVal(3) = input('Assignment #3: '); %Getting and storing score for assignment 3
AssignVal(4) = input('Assignment #4: '); %Getting and storing score for assignment 4
AssignVal(5) = input('Assignment #5: '); %Getting and storing score for assignment 5
AssignVal(6) = input('Assignment #6: '); %Getting and storing score for assignment 6

QuizVal = zeros(1,5); % Creating a matrix to store all the percentages of the student's quizess
QuizVal(1) = input('Quiz #1: '); %Getting and storing score for Quiz 1
QuizVal(2) = input('Quiz #2: '); %Getting and storing score for Quiz 2
QuizVal(3) = input('Quiz #3: '); %Getting and storing score for Quiz 3
QuizVal(4) = input('Quiz #4: '); %Getting and storing score for Quiz 4
QuizVal(5) = input('Quiz #5: '); %Getting and storing score for Quiz 5

FinalExamVal = input('Final exam: '); %Getting and storing Final Exam score


FinalGrade = (sum(AssignVal)/length(AssignVal))*.60 + (sum(QuizVal)/length(QuizVal))*.10 + (sum(FinalExamVal))*.30;% performing final calculation to produce final grade for course

disp(['Your calculated final grade for ENCMP100 is : ', num2str(FinalGrade)]); % displaying the final grade of the course

%------------------Only Edit in Version 2---------------------------------%

%-------------------------------------------------------------------------%

%----------------------------Program Ends---------------------------------%