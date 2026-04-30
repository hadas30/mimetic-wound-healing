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
figure(1), imshow(uint8(im_bw*255), 'InitialMagnification',600);
dt = 0.5;


% 2D Staggered grid
xgrid = [a a+dx/2 : dx : b-dx/2 b];
ygrid = [c c+dy/2 : dy : d-dy/2 d];

% 2D Mimetic operators
L = lap2D(k,m,dx,n,dy);
im_old = im_bw;
u = im_old;
i_vec = eye((m+2)*(n+2));

% Time loop - up to t=20, 6 minutes increments
for t=0:dt:dt*100
    
    u_vec = reshape(u, [], 1);
    u1_diag = diag(ones(size(u_vec))-u_vec);              % component for next step
    u_next_vec = (i_vec + dt*d_param*L + dt*r_param*u1_diag) * u_vec;
    u_next = reshape(u_next_vec,[m+2,n+2]);

    % impose boundary conditions
    % left and right sides (Dirichlet)
    u_next(:,1) = 1; 
    u_next(:,end) = 1;
    % top and bottom sides (Neumann)
    u_next(1,:) = u(1,:);
    u_next(end,:) = u(end,:);
    imnext = u_next;
    
    im_view = imnext(2:end-1, 2:end-1);
    
    figure(2); imshow(uint8(im_view*255), 'InitialMagnification',600);    % show view
    
    %figure;imshow((im_bw));    % show original
    u = (imnext);
end



%%

testmatrix = zeros(3,3);

testmatrix(:,1) = 7;