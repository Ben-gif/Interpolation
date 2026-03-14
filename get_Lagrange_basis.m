function basis = get_Lagrange_basis(x, i, x_nodes)
    n = length(x_nodes);
    basis = 1;
    for j = 1:n
        if j ~= i
            basis = basis .* (x - x_nodes(j)) / (x_nodes(i) - x_nodes(j));
        end
    end
end

