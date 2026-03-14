function plot_spline_interpolation(original_x, original_y, interpolation_y, x_nodes, y_nodes, task, route_number, node_number)
    figure(task);
    plot(original_x, original_y);
    hold on
    plot(original_x, interpolation_y);
    scatter(x_nodes, y_nodes, 25, ...
              'MarkerEdgeColor',[0 .5 .5],...
              'MarkerFaceColor',[0 .7 .7],...
              'LineWidth',1.5);
    hold off

    str = sprintf('Interpolacja funkcjami sklejanymi trasy %d dla %d wezlow', route_number, node_number);
    title(str);
    xlabel('Argumenty');
    ylabel('Wartosci funkcji');
    legend('Oryginalna', 'Interpolacja')
end