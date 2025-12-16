function deltax = diff_matrix(x) 
    % Diff_matrix is the function used in the subtraction each other of the
    % elemen form the array, x is the variable containing some data 

n = length(x);
deltax = zeros(n,n);

for i=1:n
    for j=1:n
        if j~=i
        deltax (i,j)=x(i)-x(j);
        elseif j==i
        deltax (i,j)=NaN;
        end
    end
end
end