img = imread('Amer1.jpg');
img = im2double(img);
[row,col,channel] = size(img);
part = floor(col/3);

% Separate RGB channels
red = img(:,:,1);
green = img(:,:,2);
blue = img(:,:,3);

% Extract three vertical stripes 
red_strip   = red(:,1:part);
green_strip = green(:,part+1:2*part);
blue_strip  = blue(:,2*part+1:end);

%% Stripe 1 : Red channel Threshold (0.4)
for i = 1:row
    for j = 1:part
        if red_strip(i,j) > 0.4
            red_strip(i,j) = 1;
        else
            red_strip(i,j) = 0;
        end
    end
end

%% Stripe 2 : Green channel Negative
for i = 1:row
    for j = 1:part
        green_strip(i,j) = 1 - green_strip(i,j);
    end
end

%% Stripe 3 : Blue channel nth Root (n = 2.5)
c = mod(0, 3); 
gamma=2.5;
lastCol = col - (2*part);
for i = 1:row
    for j = 1:lastCol
        value = c *(blue_strip(i,j)^(1/gamma));
        if value > 1
            blue_strip(i,j) = 1;
        else
            blue_strip(i,j) = value;
        end
    end
end

output = img;
output(:,1:part,1) = red_strip;
output(:,part+1:2*part,2) = green_strip;
output(:,2*part+1:end,3) = blue_strip;

figure;
subplot(1,2,1);
imshow(img);
title('Original Image');
subplot(1,2,2);
imshow(output);
title('Processed Image');

imwrite(output,'A2_20220104040.jpg');