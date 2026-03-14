function interpolation_y = my_spline(x, y, interpolation_x)
    n = length(x);

    A = create_zero_matrix(n, n); 
    b = create_zero_matrix(n, 1);

    % warunki brzegowe
    A(1, 1) = 1;
    A(n, n) = 1;

    for i = 2:n-1
        h1 = x(i) - x(i-1);
        h2 = x(i+1) - x(i);
        A(i, i-1) = h1;
        A(i, i) = 2*(h1 + h2);
        A(i, i+1) = h2;
        b(i) = 6 * ((y(i+1) - y(i)) / h2 - (y(i) - y(i-1)) / h1);
    end

    M = A\b;

    interpolation_y = create_zero_matrix(size(interpolation_x), 1);
    for j = 1:length(interpolation_x)
        for i = 1:n-1
            if interpolation_x(j) >= x(i) && interpolation_x(j) <= x(i+1)
                h = x(i+1) - x(i);
                a = (M(i+1) - M(i)) / (6 * h);
                b = M(i) / 2;
                c = (y(i+1) - y(i)) / h - h * (M(i+1) + 2 * M(i)) / 6;
                d = y(i);
                
                % dla wielomianow trzeciego stopnia
                interpolation_y(j) = a * (interpolation_x(j) - x(i))^3 + ...
                              b * (interpolation_x(j) - x(i))^2 + ...
                              c * (interpolation_x(j) - x(i)) + ...
                              d;
                break;
            end
        end
    end
end
