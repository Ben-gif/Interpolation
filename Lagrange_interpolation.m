function Lagrange_interpolation(route, node_number, route_number, task, chebyshev)
    original_x = route(:, 1);
    original_y = route(:, 2);

    if chebyshev
        chebyshev_nodes = get_Chebyshev_nodes(min(original_x), max(original_x), node_number);
        [x_nodes, y_nodes] = get_Chebyshev_xy_nodes(original_x, original_y, chebyshev_nodes);
    else
        index = my_linespace(1, length(original_x), node_number);
        x_nodes = route(index, 1);
        y_nodes = route(index, 2);
    end


    n = length(x_nodes);
    base_func = cell(1, n);
    for i = 1:n
        base_func{i} = @(x) get_Lagrange_basis(x, i, x_nodes);
    end

    interpolation_y = create_zero_matrix(size(original_x), 1);
    for i = 1:length(original_x)
        for j = 1:n
            interpolation_y(i) = interpolation_y(i) + y_nodes(j) * base_func{j}(original_x(i));
        end
    end
    
    plot_Lagrange_interpolation(original_x, original_y, interpolation_y, x_nodes, y_nodes, task, route_number, node_number, chebyshev);
end

