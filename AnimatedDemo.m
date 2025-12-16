x=0:0.01:10;
y=x.^2;
h=animatedline;
for i=1:length(x)
    addpoints(h,x(i),y(i));
    drawnow;
end