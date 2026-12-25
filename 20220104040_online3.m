I=imread('underwater.jpg');
noisy=imnoise(I,'salt & pepper',0.04);

[row,col]=size(I);



R_avg=I;


R_avg = noisy;


for i = 2:row-1
    for j = 2:col-1
       
        for x = i-1:i+1
            for y = j-1:j+1
                %total = total + double(noisy(x,y));
                N=I(i-1:i+1,j-1:j+1);
            end
        end
        vals=median(N(:));
        R_avg(i,j) = vals;
    end
end

figure;
subplot(3,3,1);
imshow(I);
title('original pic');


subplot(3,3,2);
imshow(noisy);
title('noisy pic');

subplot(3,3,3);
imshow(R_avg);
title('filtered pic');