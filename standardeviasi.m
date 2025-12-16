function stdv = standardeviasi(x)
n=length(x);
rata=mean(x);
X=0;
for i=1:n
    X=X+((x(i)-rata)^2);
end
z=X/(n-1);
stdv=sqrt(z);