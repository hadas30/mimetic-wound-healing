close all; clear all;

im1 = imread("pic1_3.png");
figure(1), imshow(im1, 'InitialMagnification',600);

rez = [1024 768]; %set desired [horizontal vertical] resolution
set(gcf,'PaperPosition',[0 0 rez/100],'PaperUnits','inches'); %set paper size (does not affect display)
img = print(gcf,'-RGBImage','-r100'); %capture RGB image (a bit slow)