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
% show original image
%figure(1), imshow(im1, 'InitialMagnification',600);
% Threshold image to make B&W, then convert to doubles
im_bw = im2bw(im1);
im_bw = double(im_bw);
im_bw = padarray(im_bw, [1 1], 1, 'both');
im_bw(1,:) = im_bw(2,:);
im_bw(end,:) = im_bw(end-1,:);
im_bw(2:end-1,1) = im_bw(2:end-1,2);
im_bw(2:end-1,end) = im_bw(2:end-1,end-1);
% figure(2), imshow(uint8(im_bw), 'InitialMagnification',600);
% figure(2), imshow(im_bw, 'InitialMagnification',600);
figure(2), spy(1-im_bw,'k');
dt = 0.1;


% 2D Staggered grid

% 2D Mimetic operators
L = lap2D(k,m,dx,n,dy);
% im_old = im_bw*255;
% figure(3), imshow(im_old, 'InitialMagnification',600);
% u = im_old;
u = im_bw;
i_vec = eye((m+2)*(n+2));

% Time loop - up to t=20, 6 minutes increments
for t=dt:dt:dt*20
    
    u_vec = reshape(u, [], 1);
    u1_diag = diag(ones(size(u_vec))-u_vec); % component for next step
    % explicit
    u_next_vec = (i_vec + dt*d_param*L + dt*r_param*u1_diag) * u_vec;
    u_next = reshape(u_next_vec,[m+2,n+2]);
    
    % impose boundary conditions
    % left and right sides (Dirichlet)
    u_next(1,:) = 1; 
    u_next(end,:) = 1;
    % top and bottom sides (Neumann)
    u_next(:,1) = u(:,1);
    u_next(:,end) = u(:,end);
    
    %u_next_bw = double(im2bw(u_next));

    imnext = (u_next);
    imshow(uint8(imnext*255), 'InitialMagnification',600);    % show view

    figure;imshow((im_bw));    % show original
    u = imnext;
end



