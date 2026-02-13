% TSPANALYZE  Geomatics and the Travelling Sales[person] Problem
%
% According to the ISO/TC 211, geomatics is the "discipline concerned
% with the collection, distribution, storage, analysis, processing, [and]
% presentation of geographic data or geographic information." Geomatics
% is associated with the travelling salesman problem (TSP), a fundamental
% computing problem. In this lab assignment, a University of Alberta
% student completes a MATLAB program to analyze, process, and present
% entries, stored in a MATLAB data file, of the TSPLIB, a database
% collected and distributed by the University of Heidelberg.

%{
    Copyright (c) 2021, University of Alberta
    Electrical and Computer Engineering
    All rights reserved.

    Student name: Ismail Hussain
    Student CCID:iahussai
    Personel contribution: 100%
    Others: 0%

    To avoid plagiarism, list the names of persons, other than a lecture
    instructor, whose code, words, ideas, or data you used. To avoid
    cheating, list the names of persons, other than a lab instructor or
    teaching assistant (TA), who provided compositional assistance.

    After each name, including the student's, enter in parentheses an
    estimate of the person's contributions in percent. Without these
    numbers, adding to 100%, follow-up questions may be asked.

    For anonymous sources, enter code names in uppercase, e.g., SAURON,
    followed by percentages as above. Email a link to or a copy of the
    source to the lab instructor before the assignment is due.
%}
function tspAnalyze

type tspAbout.txt
load tspData tsp
%fprintf('\n')
%fprintf('MAIN MENU\n')
%fprintf('0. Exit program\n')
%fprintf('1. Print database\n')
%fprintf('2. Limit dimension\n')
%fprintf('3. Plot one tour\n')
%fprintf('\n')
choice = NaN; % creating variable
%while ~(0 <= choice && choice <= 3)
%    choice = input('Choice (0-3)? ');
%end
choice = tspMenu(choice); % activating function
while choice ~= 0 %creating instance
    switch choice %creating switch statment
        case 1 %creating instances
            %fprintf('\n')
            %fprintf('NUM  FILE NAME  DATA TYPE  DIMENSION  COMMENT\n')
            %format = '%3d  %-9.9s  %-9.9s  %9d  %s\n';
            %for k = 1:numel(tsp)
                %name = tsp(k).name;
                %edge = tsp(k).edge_weight_type;
                %dimension = tsp(k).dimension;
                %comment = tsp(k).comment;
                %fprintf(format,k,name,edge,dimension,comment)
                tspPrint(); %invoking function
           %end
        case 2 % creating instance
            tspLimit(tsp);
        case 3 % creating instance
            %num = input('Number (EUC_2D)? ');
            %edge = tsp(num).edge_weight_type;
            %switch edge
                %case 'EUC_2D'
                    %fprintf('Valid (%s)!!!\n',edge)
                %otherwise
                    %fprintf('Invalid (%s)!!!\n',edge)
            %end
            tspPlot(); %invoking function
    end
    %fprintf('\n')
    %fprintf('MAIN MENU\n')
    %fprintf('0. Exit program\n')
    %fprintf('1. Print database\n')
    %fprintf('2. Limit dimension\n')
    %fprintf('3. Plot one tour\n')
    %fprintf('\n')
    choice = NaN; % creating variable
    %while ~(0 <= choice && choice <= 3)
    %    choice = input('Choice (0-3)? ');
    %end
    choice = tspMenu(choice); %invoking function
    close % figure
end
end

function myoutput = tspMenu(x) %creating function
 fprintf('\n') %displaying output
 fprintf('MAIN MENU\n')%displaying output
 fprintf('0. Exit program\n')%displaying output
 fprintf('1. Print database\n')%displaying output
 fprintf('2. Limit dimension\n')%displaying output
 fprintf('3. Plot one tour\n')%displaying output
 fprintf('\n')%displaying output
 while ~(0 <= x && x <= 3)%creating while loop
    myoutput = input('Choice (0-3)? '); % asking user question
 end
end

function [] = tspPrint() %creating function
    fprintf('\n') %displaying output
    fprintf('NUM  FILE NAME  DATA TYPE  DIMENSION  COMMENT\n');%displaying output
    f = '%3d  %-9.9s  %-9.9s  %9d  %s\n'; %assigning values
    for k = 1:numel(tsp)%creating for loop
                name = tsp(k).name;  %assigning values
                edge = tsp(k).edge_weight_type; %assigning values
                dimension = tsp(k).dimension; %assigning values
                comment = tsp(k).comment; %assigning values 
                fprintf(f,k,name,edge,dimension,comment); %outputting values
    end
end

function [] = tspPlot() %creating function 
    num = input('Number (EUC_2D)? '); %assigning values
            edge = tsp(num).edge_weight_type; %assigning values
            switch edge %creating switch
                case 'EUC_2D' %creating instance
                    %fprintf('Valid (%s)!!!\n',edge)
                    tspPlotEuc_2D(edge,num,'--', 'k'); %invoking function
                otherwise
                    fprintf('Invalid (%s)!!!\n',edge) %generating error
            end
end

function [] = tspPlotEuc_2D(x,tsp1) %creating function
    fprintf('Valid (%s)!!!\n',x) % outputting values
    plot(edge, tsp1,'--', 'k'); %plotting graphs
end    
function [] = tspLimit(tsp) %creating function
    for index=1:tsp.length() %creating for loop
        if tsp(index+1) > tsp(index) %creating if statment
            temp = tsp(index); % assinging values to temp variable
            tsp(index) = tsp(index +1); % reassigning values to permenant variable
            tsp(index+1) =temp; % swithchgin values if one value is higher than the other
        end
    end
    tsplot(tsp); %plotting values
end
