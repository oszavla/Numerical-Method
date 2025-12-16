
function x=Qroots(a,b,c)
    D=sqrt(b^2-4*a*c);
    if D==0 
        x=-b/(2*a);
    else 
        x1=(-b+D)/(2*a);
        x2=(-b-D)/(2*a);
        x=[x1 x2];
    end
end
