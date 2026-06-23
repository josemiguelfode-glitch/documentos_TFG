% =========================================================
%  Carga de variables desde GAMS a MATLAB
% =========================================================

% --- Paso 1: Tamaños de los conjuntos ---
nF = 4;   % flotas  f1..f4
nL = 90;  % trayectos l1..l90
nS = 10;  % aeropuertos s1..s10
nT = 24;  % periodos t1..t24

% --- Paso 2: Lectura directa en formato full ---
xin.form = 'full';
xin.compress = 'true';

xin.name = 'xPAR'; xFull = rgdx('modelo_def.gdx', xin).val;
xin.name = 'dPAR'; dFull = rgdx('modelo_def.gdx', xin).val;
xin.name = 'aPAR'; aFull = rgdx('modelo_def.gdx', xin).val;
xin.name = 'nPAR'; nFull = rgdx('modelo_def.gdx', xin).val;

% --- Paso 3: Revertir 1e-6 -> 0 ---
umbral = 1e-5;
xFull(xFull < umbral) = 0;
dFull(dFull < umbral) = 0;
aFull(aFull < umbral) = 0;
nFull(nFull < umbral) = 0;

disp('Carga completada. Tamaños:')
disp(size(xFull))
disp(size(nFull))

%% =========================================================
%  PARÁMETROS GLOBALES DE ESTILO
% =========================================================

flotas      = {'A320', 'A321-200', 'A330-800', 'A380'};
aeropuertos = {'Madrid','Frankfurt','Bolonia','Barcelona',...
               'París','Roma','Viena','Varsovia','Budapest','Estocolmo'};
periodos    = 1:24;

fs_axis   = 14;   % tamaño numeros de los ejes
fs_label  = 16;   % tamaño xlabel/ylabel (mayor que fs_axis)
fs_legend = 12;   % tamaño leyenda

% =========================================================
%  GRÁFICA 1 - Despegues por flota a lo largo del tiempo
% =========================================================
despegues_por_flota = squeeze(sum(dFull, 2));  % [4 x 24]

figure(1)
bar(periodos, despegues_por_flota', 'stacked')
xlabel('Periodo', 'FontSize', fs_label)
ylabel('Número de despegues', 'FontSize', fs_label)
legend(flotas, 'Location', 'best', 'FontSize', fs_legend)
xticks(0:2:24) 
set(gca, 'FontSize', fs_axis)
grid on

% =========================================================
%  GRÁFICA 2 - Asientos vendidos por flota a lo largo del tiempo
% =========================================================
asientos_por_flota = squeeze(sum(xFull, 2));  % [4 x 24]

figure(2)
plot(periodos, asientos_por_flota', '-o', 'LineWidth', 1.5, 'MarkerSize', 4)
xlabel('Periodo', 'FontSize', fs_label)
ylabel('Asientos vendidos', 'FontSize', fs_label)
legend(flotas, 'Location', 'best', 'FontSize', fs_legend)
xticks(0:2:24)
set(gca, 'FontSize', fs_axis)
grid on

ylim_actual = ylim;
ylim([ylim_actual(1), ylim_actual(2)*1.08])

% =========================================================
%  GRÁFICA 3 - Ocupación de aeropuertos a lo largo del tiempo
% =========================================================

nmod = squeeze(sum(nFull, 1));  
amod = squeeze(sum(aFull, 1));  

destino_trayectos = readmatrix('datos_aeropuertos.xlsx','Sheet', 2, 'Range', 'AA100:AA189'); 

aterrizajes_aeropuerto = zeros(10, 24);
for i = 1:90
    aeropuerto_dest = destino_trayectos(i); 
    if aeropuerto_dest > 0 
        aterrizajes_aeropuerto(aeropuerto_dest, :) = aterrizajes_aeropuerto(aeropuerto_dest, :) + amod(i, :);
    end
end

ocupacion = nmod + aterrizajes_aeropuerto; 
n0_real = readmatrix('Datos_aeropuertos.xlsx', 'Sheet', 'Flotas', 'Range', 'Z4:Z13');
ocupacion_completa = [n0_real, ocupacion];
periodos_grafica = 0:24; 

figure(3)
hold on

estilos    = {'-', '--', '-.', ':', '-', '--', '-.', ':', '-', '--'};
marcadores = {'o', 's', '^', 'd', 'p', 'h', 'v', 'x', '+', '*'};

for s = 1:10
    plot(periodos_grafica, ocupacion_completa(s, :), ...
        'LineStyle', estilos{s}, ...
        'Marker', marcadores{s}, ...
        'LineWidth', 1.5, ...
        'MarkerSize', 5);
end

hold off

xlabel('Periodo', 'FontSize', fs_label)
ylabel('Aviones estacionados', 'FontSize', fs_label)
legend(aeropuertos, 'Location', 'eastoutside', 'FontSize', fs_legend)

xlim([-0.8, 24.8])
axis padded
xticks(0:2:24)
set(gca, 'FontSize', fs_axis)
grid on

% =========================================================
%  GRÁFICA 4 - Mapa de calor de despegues por trayecto y flota
% =========================================================

despegues_por_ruta = squeeze(sum(dFull, 3));

figure(4)
fig = gcf;
fig.Position = [100 100 2400 500];

n = 256;
r = [linspace(1, 0.87, n/2), linspace(0.87, 0.08, n/2)];
g = [linspace(1, 0.92, n/2), linspace(0.92, 0.40, n/2)];
b = [linspace(1, 0.97, n/2), linspace(0.97, 0.75, n/2)];
colormap([r', g', b'])

imagesc(despegues_por_ruta)
colorbar

ax = gca;
ax.TickLength = [0 0];

% --- CAMBIO: solo mostrar 1 de cada 5 trayectos en el eje x ---
xticks([1, 5:5:90])
xticklabels(arrayfun(@num2str, [1, 5:5:90], 'UniformOutput', false))
yticks(1:4)
yticklabels(flotas)
ax.XAxisLocation = 'bottom';

xlabel('Trayecto', 'FontSize', fs_label)
ylabel('Flota', 'FontSize', fs_label)
set(gca, 'FontSize', fs_axis)

for f = 1:4
    for l = 1:90
        valor = despegues_por_ruta(f, l);
        if abs(valor - round(valor)) < 1e-6
            txt = sprintf('%d', round(valor));
        else
            txt = sprintf('%.1f', valor);
        end
        if valor == 0
            txtColor = [0.6 0.6 0.6];
            fontSize = 6;
        else
            txtColor = [0 0 0];
            fontSize = 5;
        end
        text(l, f, txt, ...
            'HorizontalAlignment', 'center', ...
            'VerticalAlignment', 'middle', ...
            'FontSize', fontSize, ...
            'Color', txtColor);
    end
end

[nF, nL] = size(despegues_por_ruta);
hold on
for l = 0.5 : 1 : nL + 0.5
    plot([l l], [0.5 nF + 0.5], 'k-', 'LineWidth', 0.3)
end
for f = 0.5 : 1 : nF + 0.5
    plot([0.5 nL + 0.5], [f f], 'k-', 'LineWidth', 0.3)
end
hold off

% =========================================================
%  EXPORTACIÓN EN FORMATO VECTORIAL (PDF)
% =========================================================
exportgraphics(figure(1), 'fig1_modelodef.pdf', 'ContentType', 'vector');
exportgraphics(figure(2), 'fig2_modelodef.pdf', 'ContentType', 'vector');
exportgraphics(figure(3), 'fig3_modelodef.pdf', 'ContentType', 'vector');
exportgraphics(figure(4), 'fig4_modelodef.pdf', 'ContentType', 'vector');