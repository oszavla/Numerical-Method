clear
clc
close all
t=linspace(0,2*pi,100);
x=5*cos(t);
y=2*sin(t);
z=t;
figure

for k=1:length(t)
    clf
    t_k=t(k);
    x_k=x(k);
    y_k=y(k);
    z_k=z(k);
    plot3(x_k,y_k,z_k,'go','LineWidth',3,'MarkerSize',15)
    hold on
    plot3(x,y,z,'b-','LineWidth',2)
    grid on
    xlabel('x')
    ylabel('y')
    zlabel('z')
    title(['Particle at t = ',num2str(t_k),' second'])
    view([30 35])
    % drawnow
    % pause(0.2)
    movieVector(k)=getframe;
end
% myWriter=VideoWriter('curve');
myWriter=VideoWriter('curve','MPEG-4');
myWriter.FrameRate=20;
open(myWriter);
writeVideo(myWriter,movieVector);
close(myWriter);