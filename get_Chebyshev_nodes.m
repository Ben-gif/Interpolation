function nodes = get_Chebyshev_nodes(lower, upper, N)
    nodes = ones(1, N);
    
    for i=1:N
        chebyshev = cos((i-1)*pi/(N-1));
        nodes(i) = 0.5*((upper-lower)*chebyshev+(upper+lower));
    end
end