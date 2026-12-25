clc;
clear;
img=imread('Leaf2.jpg');
img=im2double(img);
img=rgb2gray(img);


[row,col]=size(img);


prewitt_x=[-1,0,1;-1,0,1;-1,0,1];
prewitt_y=[1,1,1;0,0,0;-1,-1,-1];


laplacian_mask=[1,1,1;1,-8,1;1,1,1];

Edge=zeros(row,col);
Sharp_Edge=zeros(row,col);
Enhanced=zeros(row,col);

for i=2:row-1
    for j=2:col-1
        patch=img(i-1:i+1,j-1:j+1);
        gx=sum(sum(patch .* prewitt_x));
        gy=sum(sum(patch .* prewitt_y));
        
        Edge(i,j)=sqrt(gx^2+gy^2);
        
        lap=sum(sum(patch .* laplacian_mask));
        
        Sharp_Edge(i,j)=lap;
        
        Enhanced(i,j)= img(i,j)-lap;
        
    end
end


Edge=mat2gray(Edge);
Sharp_Edge=mat2gray(abs(Sharp_Edge));
Enhanced=min(max(Enhanced,0), 1);

figure;

subplot(2,2,1),imshow(img),title('original img');
subplot(2,2,2),imshow( Edge),title(' Edge img');
subplot(2,2,3),imshow(Sharp_Edge),title('Sharp_Edge img');
subplot(2,2,4),imshow(Enhanced),title('Enhanced img');




