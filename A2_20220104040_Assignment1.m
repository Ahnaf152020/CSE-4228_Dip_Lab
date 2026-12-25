I=imread('Amer3.jpg');
J=imread('Amer2.jpg');

img1=rgb2gray(I);
img2=rgb2gray(J);

img1=imresize(img1,[600,600]);
img2=imresize(img2,[600,600]);

new=zeros(600,600,'uint8');

new(1:200,1:600)=img1(1:200,1:600);
new(201:400,1:600)=img2(201:400,1:600);
new(401:600,1:600)=img1(401:600,1:600);


imshow(new);

imwrite(new,'A2_20220104040.jpg');



