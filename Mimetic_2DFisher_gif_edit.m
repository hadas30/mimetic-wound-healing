% Initialization
close all;
clear all;
clc;
addpath('C:\Users\hkain\Desktop\College\Grad\Spring 2024\COMP 670\mole_MATLAB');
fileN = 'MYGIF';  % This is the animation recorded .gif file name
%H=figure('Position', [ 200 200 600 600]);

% Read image and find dimensions - M x N
im1 = imread("pic4.png");
m = length(im1(:,1));
n = length(im1(1,:,1));
k=2;
d_param = 2.48 * (10^-2);
r_param = 0.070;
a=0; b=m;
c=0; d=n;
dx = (b-a)/m;
dy = (d-c)/n;
dt = 0.5;
iter = 1;
wound_area = zeros(80,1);
% Threshold image to make B&W, then convert to doubles
im_bw = im2bw(im1);
im_bw = double(im_bw);
im_bw = padarray(im_bw, [1 1], 1, 'both');
im_bw(1,:) = im_bw(2,:);
im_bw(end,:) = im_bw(end-1,:);


% 2D Mimetic operators
L = lap2D(k,m,dx,n,dy);
im_old = im_bw;
u = im_old;
i_vec = eye((m+2)*(n+2));


% Time loop - up to t=20, 6 minutes increments
for t=0:dt:dt*800
    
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
    
    %view image
    if (mod(t, 10) ==0)
        
        unext_bin = imbinarize(u_next,0.9);
        wound_area_n = sum(sum(unext_bin<0.5));
        wound_area(iter) = wound_area_n;
        iter = iter+1;

    end
    %figure;imshow((im_bw));    % show original
    u = (imnext);
end


%
    im2 = imread("pic1_5.png");
    imgray = im2gray(im2);
    a = imbinarize(imgray, 0.94);
    figure; imshow(a, 'InitialMagnification',50);

%
figure;
hold on;
plot(wound_area,'*-b');
xlabel('time')
ylabel('wound area (pixels)')

