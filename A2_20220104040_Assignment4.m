clc;
clear;
close all;

img = im2double(imread('Amer1.jpg'));
[row,col,channel] = size(img);

R = img(:,:,1);
G = img(:,:,2);
B = img(:,:,3);

Forward_R = zeros(row,col);
Backward_G = zeros(row,col);
Central_B = zeros(row,col);

for i = 1:row
    for j = 1:col-1
        Forward_R(i,j) = R(i,j) - R(i,j+1);
    end
end

for i = 1:row
    for j = 2:col
        Backward_G(i,j) = G(i,j-1) - G(i,j);
    end
end

for i = 1:row
    for j = 2:col-1
        Central_B(i,j) = B(i,j-1) - B(i,j+1);
    end
end

sobel_x = [-1,0,1;-2,0,2;-1,0,1];
sobel_y = [1,2,1;0,0,0;-1,-2,-1];

prewitt_x = [-1,0,1;-1,0,1;-1,0,1];
prewitt_y = [1,1,1;0,0,0;-1,-1,-1];

positive_lap_mask = [0,1,0;1,-4,1;0,1,0];

Sobel_G = zeros(row,col);
Prewitt_B = zeros(row,col);
Positive_Laplacian_R = zeros(row,col);

for i = 2:row-1
    for j = 2:col-1
        patch_G = G(i-1:i+1,j-1:j+1);
        sx = sum(sum(patch_G .* sobel_x));
        sy = sum(sum(patch_G .* sobel_y));
        Sobel_G(i,j) = sqrt(sx^2 + sy^2);

        patch_B = B(i-1:i+1,j-1:j+1);
        px = sum(sum(patch_B .* prewitt_x));
        py = sum(sum(patch_B .* prewitt_y));
        Prewitt_B(i,j) = sqrt(px^2 + py^2);

        patch_R = R(i-1:i+1,j-1:j+1);
        Positive_Laplacian_R(i,j) = sum(sum(patch_R .* positive_lap_mask));
    end
end

Merged_Image = cat(3,Positive_Laplacian_R,Sobel_G,Prewitt_B);

figure;
subplot(2,2,1), imshow(img), title('Original RGB');
imwrite(img,'A2_20220104040_input.jpg');
subplot(2,2,2), imshow(R), title('R Channel');
subplot(2,2,3), imshow(G), title('G Channel');
subplot(2,2,4), imshow(B), title('B Channel');

figure;
subplot(1,3,1), imshow(Forward_R), title('Forward on R');
imwrite(Forward_R,'A2_20220104040_forward_R.jpg');
subplot(1,3,2), imshow(Backward_G), title('Backward on G');
imwrite(Backward_G,'A2_20220104040_Backward_G.jpg');
subplot(1,3,3), imshow(Central_B), title('Central on B');
imwrite(Central_B,'A2_20220104040_Central_B.jpg');

figure;
subplot(1,4,1), imshow(Sobel_G), title('Sobel on G');
imwrite(Sobel_G,'A2_20220104040_Sobel_G.jpg');
subplot(1,4,2), imshow(Prewitt_B), title('Prewitt on B');
imwrite(Prewitt_B,'A2_20220104040_Prewitt_B.jpg');
subplot(1,4,3), imshow(Positive_Laplacian_R), title('Positive Laplacian on R');
imwrite(Positive_Laplacian_R,'A2_20220104040_Positive_Laplacian_R.jpg');
subplot(1,4,4), imshow(Merged_Image), title('Merged RGB Edge Image');
imwrite(Merged_Image,'A2_20220104040_Merged_Image.jpg');