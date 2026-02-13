% PERIHELION  Mercury's perihelion precession and general relativity
%
% In this lab assignment, a student completes a MATLAB program to test with
% data an accurate prediction of Einstein’s theory, namely the perihelion
% precession of Mercury. Mercury’s orbit around the Sun is not a stationary
% ellipse, as Newton’s theory predicts when there are no other bodies. With
% Einstein’s theory, the relative angle of Mercury’s perihelion (position
% nearest the Sun) varies by about 575.31 arcseconds per century.

%{
    Copyright (c) 2021, University of Alberta
    Electrical and Computer Engineering
    All rights reserved.

    Student name: Ismail Hussain
    Student CCID: iahussai
    Others: none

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
clear
close all
data = loaddata('horizons_results');
if isempty(data)
    error('File open failure')
end
data = locate(data,0.1); % All perihelia
data = select(data,25,{'Jan','Feb','Mar'});
data = refine(data,'horizons_results');
makeplot(data,'horizons_results');
savedata(data,'horizons_results');

function [x,y] = refine(data, secondparameter) % loading the data and concatonating the first input with the second input and then analyzing its values and readjusitng them based on weather the loaded data matrix is full of zeros or not
loaddata(data); %loading data
temp = cell2mat(data(:,3)); % assinging values to temp variable
if all(temp ==0) % adjusting values of temp variable based on parameters
    x= min(temp);
end
y = [data,secondparameter]; % assinging final values
end

function savedata(data,filename) % creating function to open a file, add values and convert said values to a specific data type, and then close the file and print it.
fopen(filename); % opening file
filename = strcat(data(1),'.csv'); % adding values and converting them to proper data type
fprintf(filename.csv); % displaying the values in the file
fclose(filename); % closing the file

end
function data = loaddata(filename) % Creating a function that invokes str2cell function, and gets data from external text and graph files to produce an array that can then be used to find the acceleration of gravity
disp(filename) %displaying name of file used 
filename = strcat(filename,'.txt');% assinging values to filename
fid = fopen(filename,'rt'); % opening file to use in calculations
if fid ~= -1 % creating an instance
    line = '';
    while ~feof(fid) && ~strcmp(line,'$$SOE') % creating while loop to calculate values
        line = fgetl(fid); %assigning values
    end
    data = cell(1000,3); % Preallocate
    num = 0; % assinging values
    while ~feof(fid) % creating while loop to calculate values
        line = fgetl(fid); %assigning values
        if strcmp(line,'$$EOE') % Sentinel
            break % while
        end
        num = num+1; % adjusting values
        if size(data,1) < num %creating if statment to agument values
            disp(size(data,1)) %displaying output of values
            data{2*end,1} = []; % Allocate
        end
        data(num,:) = str2cell(line); % assigning new values to data based on the invocation of str2cell function
    end
    data = data(1:num,:); % Truncate
    fclose(fid); 
    disp(num) %displaying final answer
else
    data = {}; % File open failure
end
end

function cellrow = str2cell(Linestr) %initiating function that puts values into a single array based on given parameters and LineStr
persistent numdate % making the variable values constant throguhout the program despite it being locally created
numdate = Linestr; % assigning values
if isempty(numdate) % creating if statment
    numdate = 0; % assinging values in case numdate is empty
end
numdate = numdate+1; % agumenting varaible values
strdate = sprintf('Day %d',numdate); % assinging values to a new variable
yaph = 69816900; % Aphelion (km) % creating paramaters
yprh = 46001200; % Perihelion (km) % creating paramaters
days = 87.9691; % Orbital period (d) % creating paramaters
ysim = yprh+(yaph-yprh)*cos(pi*numdate/days)^2; % creating a new value based on previous perameters
cellrow = {numdate,strdate,[0 ysim 0]}; % asjusting all values into a final array
end

function data = locate(data,thresh) %initiating function locate which gives max, min, norm, and other information on the values of the data
coord = cell2mat(data(:,3)); % assigning values
vnorm = sqrt(sum(coord.*coord,2)); % assigning values
maxval = max(vnorm); % Global aphelion
minval = min(vnorm); % Global perihelion
refval = minval+(maxval-minval)*thresh; % assigning values
zcross = diff(vnorm < refval); % assigning values
jlb = find(zcross == 1)+1; % Lower bound
jub = find(zcross == -1); % Upper bound
num = min(numel(jlb),numel(jub)); % assigning values
i = zeros(num,1); % creating array full of zeros
for k = 1:num % creating for loop to agument values
    [~,index] = min(vnorm(jlb(k):jub(k)));
    i(k) = jlb(k)+(index-1); % Perihelion
end
data = data(i,:);
end

function data = select(data,ystep,ThirdArgument) %initiating function that takes in the parameters data, ystep, and thirdargument to adjust and select specific values to be put into a final array
for index = 1:data.length %creating a for loop to select which values should enter the final array
    if isequal(mod(str2Double(data(index)),ystep),0) %converting from str to double and then finding the values that have remainder zero when divided by ystep
        for indexTwo = 1:ThirdArgument.length %creating a second for loop to select which values should enter the final array
            if isequal(data(index),ThirdArgument(indextwo)) % checking if values are equal to the thirdargument
                data(index) = data(index); % assinging new values
                break
            else 
                data(index) = []; %deleting cell if it dosen't meet requirments
            end
        end
    else
        data(index) = []; %deleting cell if it dosen't meet requirments
    end
end
data = data(1:100:end,:); %finalizing values
end

function makeplot(data,filename) % creating graphs and plots based off of the values given by numdate, strdate, precess, and compiling them into arcsec function. Then displaying values
[numdate,strdate,precess] = arcsec(data); % assining values based off of data input
p = polyfit(numdate,precess,1); % adjusting values to a line of best fit
bestfit = polyval(p,numdate); %finalizing said values for line of best fit
plot(numdate,precess,'bo',numdate,bestfit,'b-') % plotting values into a graph
annotate(numdate,strdate,36525*p(1)) % making minute adjustments to graph
print('-dtiff',filename) % displaying the raw data values
end

function [numdate,strdate,precess] = arcsec(data) % using the values in data to compute the values of numdate, strdate, and precess to then produce  matrix filled with values containing releveatn date and information
numdate = cell2mat(data(:,1)); % assinging values to numdate by invoking cell3mat
strdate = char(data{:,2}); % adding values to strdate by converting values in data input to type char
num = size(data,1); % assinging values to num based on first row of data
precess = zeros(num,1);  % assinging values to precess based on first row of num
v = data{1,3}; % Reference position (2D/3D)
for i = 1:num % creating for loop to agument values
    u = data{i,3}; % Perihelion position (2D/3D)
    precess(i) = acosd((u*v')/sqrt((u*u')*(v*v'))); % performing calucaltions to finalize the vectors in precess
end
precess = 3600*precess; % arcsec
end

function annotate(numdate,strdate,slope)  % creating legneds, and labelling axises and angles for graph.
xticks(numdate) % increments on x-axis
xticklabels(strdate) %labels for the increments on x-axis
xtickangle(45) % (deg)
xlabel('Perihelion Date') %labeling x axis
ylabel('Precession (arcsec)') %labeling y axis
legend('Actual data','Best fit line','Location','SE') % creating legend 
line2 = sprintf(' %.2f arcsec/cent',slope); % adding additional values to plot
label = {' Slope of best fit line:'; line2}; % adding additional values to plot
axis tight % Adjust plot limits to data extrema
text(min(xlim),max(ylim),label,'VerticalAlignment','top') % providing and dispalying data extrema
end
