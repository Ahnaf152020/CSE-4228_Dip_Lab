I=imread('Bd_Flag.jpg');

figure;
imshow(I);

img=imresize(I,[600,600]);

[row,col]=size(I);

new=zeros(row,col,'uint8');

mr=floor(row/2);
mc=floor(col/2);


new(:,1:mr,2)=img(:,1:mr,2);
new(:,mr:end,3)=I(:,mr:end,3);



figure;
imshow(new);


  
  