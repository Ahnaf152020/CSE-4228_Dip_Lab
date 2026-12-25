clc;
clear;
close all;


I = imread('Amer4.jpg');


I = rgb2gray(I);

[row, col] = size(I);


h = zeros(1,256);

for i = 1:row
    for j = 1:col
        pixel = double(I(i,j));
        h(pixel + 1) = h(pixel + 1) + 1;
    end
end


total_pixels = row * col;

pdf = zeros(1,256);

for i = 1:256
    pdf(i) = h(i) / total_pixels;
end

cdf = zeros(1,256);

cdf(1) = pdf(1);

for i = 2:256
    cdf(i) = cdf(i-1) + pdf(i);
end

L = 256;

s = zeros(1,256);

for i = 1:256
    s(i) = round(cdf(i) * (L-1));
end


R = I;

for i = 1:row
    for j = 1:col
        pixel = double(I(i,j));
        R(i,j) = s(pixel + 1);
    end
end

H = zeros(1,256);

for i = 1:row
    for j = 1:col
        pixel = double(R(i,j));
        H(pixel + 1) = H(pixel + 1) + 1;
    end
end

figure;

subplot(2,2,1);
imshow(I);
title('Input Image');

subplot(2,2,2);
imshow(R);
title('Histogram Equalized Image');

subplot(2,2,3);
bar(0:255,h);
title('Input Histogram');
xlim([0 255]);

subplot(2,2,4);
bar(0:255,H);
title('Output Histogram');
xlim([0 255]);

imwrite(I,'Task_1_Input_20220104040.jpg');
imwrite(R,'Task_1_Output_20220104040.jpg');
