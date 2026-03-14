function plot_Lagrange_interpolation(original_x, original_y, interpolation_y, x_nodes, y_nodes, task, route_number, node_number, chebyshev)
    figure(task);
    plot(original_x, original_y);
    hold on
    plot(original_x, interpolation_y);
    scatter(x_nodes, y_nodes, 25, ...
              'MarkerEdgeColor',[0 .5 .5],...
              'MarkerFaceColor',[0 .7 .7],...
              'LineWidth',1.5);
    hold off

    if chebyshev
        str = sprintf('Interpolacja Lagrangea trasy %d dla %d wezlow Czebyszewa', route_number, node_number);
    else
        str = sprintf('Interpolacja Lagrangea trasy %d dla %d wezlow', route_number, node_number);
    end
    title(str);
    xlabel('Argumenty');
    ylabel('Wartosci funkcji');
    legend('Oryginalna', 'Interpolacja')
end

