function [x_nodes, y_nodes] = get_Chebyshev_xy_nodes(original_x, original_y, chebyshev_nodes)
    y_nodes = create_zero_matrix(1, length(chebyshev_nodes));
    x_nodes = create_zero_matrix(1, length(chebyshev_nodes));

    % uzyskanie indeksow wezlow najblizszych do wezlow Czebyszewa
    % i istniejacych wartosci w original_x oraz original_y
    for i=1:length(chebyshev_nodes)
        [~, index] = min(abs(original_x - chebyshev_nodes(i)));
        y_nodes(i) = original_y(index);
        x_nodes(i) = original_x(index);
    end
end

