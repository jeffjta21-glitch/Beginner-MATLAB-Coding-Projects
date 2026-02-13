% CORONASIMULATE  Simulate coronagraph and Gerchberg-Saxton algorithm
%
% A simulation of a coronagraph and the Gerchberg-Saxton algorithm, in the
% context of NASA's Roman Space Telescope, developed to help teach ENCMP
% 100 Computer Programming for Engineers at the University of Alberta. The
% program saves data to a MAT file for subsequent evaluation.

%{
    Copyright (c) 2021, University of Alberta
    Electrical and Computer Engineering
    All rights reserved.

    Student name: Ismail Hussain
    Student CCID: iahussai
    Others:

    To avoid plagiarism, list the names of persons, other than a lecture
    instructor, whose code, words, ideas, or data were used. To avoid
    cheating, list the names of persons, other than a lab instructor, who
    provided substantial editorial or compositional assistance.

    After each name, including the student's, enter in parentheses an
    estimate of the person's contributions in percent. Without these
    numbers, adding to 100%, follow-up questions may be asked.

    For anonymous sources, enter code names in uppercase, e.g., SAURON,
    followed by percentages as above. Email a list of online sources
    (links suffice) to a teaching assistant before submission.
%}
clear
rng('default')

im = loadImage;
[im,Dphi] = opticalSystem(im,300);
images = gerchbergSaxton(im,20,Dphi);

frames = getFrames(images);
save frames frames


% im = loadImage returns an indexed image, im, of an exoplanet (2M1207b)
% orbiting a distant star. The image, a 2D matrix, is downloaded from a
% NASA website. It should be displayed with a grayscale colour map.
function im = loadImage
path = 'https://exoplanets.nasa.gov/system/resources/';
file = 'detail_files/300_26a_big-vlt-s.jpg';
im = imread(strcat(path,file));
im = rgb2gray(im);
end

function [im,Dphi,mask] = opticalSystem(im,width)
im = occultCircle(im,width);
[IMa,IMp] = dft2(im);
imR = uint8(randi([0 255],size(im)));
mask = imR; % creating a matrix called mask
for i = 1:numel(mask) % creating for loop to agument values in mask
    if mask(i).isequal('black')
     mask(i) = true;
    else
        mask(i) = false;
    end
[width,Dphi] = dft2(imR);
im = idft2(IMa,IMp-Dphi);
end
end

function [im,mask] = occultCircle(im,width)
im = insertShape(I,'FilledCircle',im,'Color','black',width); %Inserting balck Circle at postion im
mask = uint8(randi([0 255],size(im))); %assinging values to mask
end

% [IMa,IMp] = dft2(im) returns the amplitude, IMa, and phase, IMp, of the
% 2D discrete Fourier transform of an indexed image, im. The image, a 2D
% matrix, is expected to be of class 'uint8'. The phase is in degrees.
function [IMa,IMp] = dft2(im)
IM = fft2(im);
IMa = abs(IM);
IMp = rad2deg(angle(IM));
end

% im = idft2(IMa,IMp) returns an indexed image, im, of class 'uint8' that
% is the inverse 2D discrete Fourier transform (DFT) of a 2D DFT specified
% by its amplitude, IMa, and phase, IMp. The phase must be in degrees.
function im = idft2(IMa,IMp)
IM = IMa.*complex(cosd(IMp),sind(IMp));
im = uint8(ifft2(IM,'symmetric'));
end

function [images,errors] = gerchbergSaxton(im,maxIters,phase,mask)
[IMa,IMp] = dft2(im);
images = cell(maxIters+1,1);
for k = 0:maxIters
    fprintf('Iteration %d of %d\n',k,maxIters)
    errors = cell(maxIters+1);
    errors(k) = perf(im,phase,maxIters);
    if k == 0
        phase = IMp;
    elseif k == maxIters
        phase = IMp + Dphi;
    else
        phase = polyfit(IMp,Dphi);
    end
    im = idft2(IMa,IMp);
    images{k+1} = im;
end
end

function frames = getFrames(images, secondinput)
numFrames = numel(images);
for k = numFrames:-1:1
    image(images{k})
    frames(k) = rgb2gray(getframe(gcf)); % converting the frames to grayscale
end
title('gerchbergSaxton Algorithim-Telescopes'); % adding title 
axis image off; % turning off the axis iamges
for i = 0; images.length
    plot(i,secondinput(i));
end
set(gca,'YDir',1/2);
close all
end
