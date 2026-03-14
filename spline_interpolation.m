function spline_interpolation(route , node_number, route_number, task)
    original_x = route(:, 1);
    original_y = route(:, 2);
    index = my_linespace(1, length(original_x), node_number);
    x_nodes = route(index, 1);
    y_nodes = route(index, 2);
    
    interpolation_y = my_spline(x_nodes, y_nodes, original_x);

    plot_spline_interpolation(original_x, original_y, interpolation_y, x_nodes, y_nodes, task, route_number, node_number)
end

