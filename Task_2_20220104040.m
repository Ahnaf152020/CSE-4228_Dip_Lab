clc;
clear;
close all;

I = imread('Amer4.jpg');
I = rgb2gray(I);
[row, col] = size(I);

P1 = bitand(I,1);
P2 = bitand(I,2);
P3 = bitand(I,4);
P4 = bitand(I,8);
P5 = bitand(I,16);
P6 = bitand(I,32);
P7 = bitand(I,64);
P8 = bitand(I,128);

combined = P1 + P3 + P5 + P7;   

noisy = imnoise(combined,'salt & pepper',0.04);

R_average = noisy;


for i = 2:row-1
    for j = 2:col-1
        total = 0;
        for x = i-1:i+1
            for y = j-1:j+1
                total = total + double(noisy(x,y));
            end
        end
        average = total / 9;
        R_average(i,j) = uint8(round(average));
    end
end

figure;
subplot(3,4,1);
imshow(I);
title('Input Image');

subplot(3,4,2);
imshow(P1 > 0);
title('Bit Plane 1');

subplot(3,4,3);
imshow(P2 > 0);
title('Bit Plane 2');

subplot(3,4,4);
imshow(P3 > 0);
title('Bit Plane 3');

subplot(3,4,5);
imshow(P4 > 0);
title('Bit Plane 4');

subplot(3,4,6);
imshow(P5 > 0);
title('Bit Plane 5');

subplot(3,4,7);
imshow(P6 > 0);
title('Bit Plane 6');

subplot(3,4,8);
imshow(P7 > 0);
title('Bit Plane 7');

subplot(3,4,9);
imshow(P8 > 0);
title('Bit Plane 8');

subplot(3,4,10);
imshow(combined);
title('Odd_Reconst');

subplot(3,4,11);
imshow(noisy);
title('Noisy Image');

subplot(3,4,12);
imshow(R_average);
title('3x3 Avg');

imwrite(I,'Task_2_Input_20220104040.jpg');
imwrite(combined,'Task_2_Input_20220104040.jpg');
imwrite(noisy,'Task_2_Input_20220104040.jpg');
imwrite(R_average,'Task_2_Input_20220104040.jpg');
