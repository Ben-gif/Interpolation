clear all

node_numbers = [4, 8, 20, 30];
current_figures = 0;

% Interpolacja Lagrangea
% analiza pierwszej trasy
first_route = csvread('profile_wysokosciowe\2018_paths\MountEverest.csv', 1, 0);

for i=1:length(node_numbers)
    Lagrange_interpolation(first_route, node_numbers(i), 1, i+current_figures, false);
end
current_figures = current_figures + length(node_numbers);

% analiza drugiej trasy
second_route = csvread('profile_wysokosciowe\2018_paths\WielkiKanionKolorado.csv', 1, 0);

for i=1:length(node_numbers)
    Lagrange_interpolation(second_route, node_numbers(i), 2, i+current_figures, false);
end
current_figures = current_figures + length(node_numbers);

% Interpolacja funkcjami sklejanymi
% analiza pierwszej trasy
for i=1:length(node_numbers)
    spline_interpolation(first_route, node_numbers(i), 1, i+current_figures);
end
current_figures = current_figures + length(node_numbers);

% analiza drugiej trasy
for i=1:length(node_numbers)
    spline_interpolation(second_route, node_numbers(i), 2, i+current_figures);
end
current_figures = current_figures + 2;

% Interpolacja Lagrangea z uzyciem wezłów Czebyszewa
% dla liczby wezlow 20 i 30
% analiza pierwszej trasy
for i=length(node_numbers)-1:length(node_numbers)
    Lagrange_interpolation(first_route, node_numbers(i), 1, i+current_figures, true);
end
current_figures = current_figures + 2;

% analiza drugiej trasy
for i=length(node_numbers)-1:length(node_numbers)
    Lagrange_interpolation(second_route, node_numbers(i), 2, i+current_figures, true);
end
