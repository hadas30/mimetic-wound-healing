% Initialization
close all;
clear all;
clc;

addpath('C:\Users\hkain\Desktop\College\Grad\Spring 2024\COMP 670\mole_MATLAB');

% Read image and find dimensions - M x N
im1 = imread("pic1.png");
m = length(im1(:,1));
n = length(im1(1,:,1));
k=2;
d_param = 2.48 * (10^-2);
r_param = 0.070;
a=0; b=m;
c=0; d=n;
dx = (b-a)/m;
dy = (d-c)/n;
% Threshold image to make B&W, then convert to doubles
im_bw = im2bw(im1);
im_bw = double(im_bw);
im_bw = padarray(im_bw, [1 1], 1, 'both');
im_bw(1,:) = im_bw(2,:);
im_bw(end,:) = im_bw(end-1,:);
%figure, imshow(uint8(im_bw));



% 2D Staggered grid
xgrid = [a a+dx/2 : dx : b-dx/2 b];
ygrid = [c c+dy/2 : dy : d-dy/2 d];

% 2D Mimetic operators
L = lap2D(k,m,dx,n,dy);
im_old = im_bw;

% Time loop - up to t=20, 6 minutes increments
%for t=0:6
    u = im_old;
    u_vec = reshape(im_old, [], 1);
    
    L2 = d_param*L*u_vec;
    L2_reshape = reshape(L2, m+2,n+2);
    dt = L2_reshape+ r_param*im_old*(1-im_old);
    dt_reshape = reshape(dt, m+2,n+2);
    im_view = (dt);
    
    %u_next = -d_param*u / (1-dt(r_param* Diag(u) + Diag(U^2)))

    
    figure; imshow(uint8(im_view*255));    % show view
    figure; imshow(uint8(im_old*255));
    %figure;imshow((im_bw));    % show original
    %im_old = double(im_view);
%end



