clc;
close all;
clear all;

m=1:1:1000;
n=1:1:1000;

Sigma2 = 0;

for i=1:length(m)
    for j=1:length(n)
        if j~=i
        Sigma2 = Sigma2 + (1+(-1)^(m(i)+n(j)+1))./((m(i).*n(j).*(m(i)^2-n(j)^2)).^2);
        %Sigma2 = Sigma2 + (8*(2.*((-1).^(m(i)+n(j)))+((-1).^n(j))+((-1).^n(j)))*(((-1).^(m(i)+n(j)))-1))./((m(i).*n(j).*(m(i)^2-n(j)^2)).^2);
        fprintf('  %6.15f \n',Sigma2)
        elseif j==i
        Sigma2 = Sigma2 + 0;
        end
    end
end