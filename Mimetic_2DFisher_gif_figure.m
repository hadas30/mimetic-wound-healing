% Initialization
close all;
clear all;

clc;
addpath('C:\Users\hkain\Desktop\College\Grad\Spring 2024\COMP 670\mole_MATLAB');
fileN = 'MYGIF.gif';  % This is the animation recorded .gif file name
H=figure('Position', [ 200 200 600 600]);

% Read image and find dimensions - M x N
im1 = imread("pic4.png");
% Initialize variable for later use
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
% Threshold image to make B&W, then convert to doubles
im_bw = im2bw(im1);
im_bw = double(im_bw);
im_bw = padarray(im_bw, [1 1], 1, 'both');
im_bw(1,:) = im_bw(2,:);
im_bw(end,:) = im_bw(end-1,:);
iter = 1;
wound_area = zeros(80,1);

% 2D Mimetic operators
L = lap2D(k,m,dx,n,dy);
u = im_bw;
i_vec = eye((m+2)*(n+2));

% Time loop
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
    
    % Capture solution as gif every 50 iterations
    if (mod(t, dt*75) ==0)
        figure;
        hold on;
        im_view = imnext(3:end-2, 3:end-2);
        s = surf(im_view);
        s.EdgeColor = 'none';
        title(['t =  ',num2str(t)])
        zlim([0,1])
        colormap turbo;
        clim([0,1]);
        campos([-371,509,7])
        hold off;
        %colorbar;
        pause(0.1);


        % Capture the plot as an image 
         Frame = getframe(gcf); 
         im = frame2im(Frame); 
         [imind, CM] = rgb2ind(im,256);

        % Capture a still frame of the gif for printing
        rez = [170 170]; %set desired [horizontal vertical] resolution
        cap = print(gcf,'-RGBImage','-r100'); %capture RGB image (a bit slow)

        % Write the animation to the gif File
        if t == 0 
            imwrite(imind, CM,fileN,'gif', 'Loopcount',inf); 
        else 
            imwrite(imind, CM,fileN,'gif','WriteMode','append'); 
        end
    end

    % Capture wound area every 10 iterations
    if (mod(t, dt*10) ==0)
        unext_bin = imbinarize(u_next,0.9);
        wound_area_n = sum(sum(unext_bin<0.5));
        wound_area(iter) = wound_area_n;
        iter = iter+1;
    end
    
    u = (imnext);
end

%%
% Plot wound area graph
figure;
hold on;
plot(wound_area,'*-b');
xlabel('Time steps (dt = 6 seconds)')
ylabel('Wound Area (pixels)')

