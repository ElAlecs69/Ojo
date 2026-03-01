% Cargar la imagen
i = imread('ojo.jpg');

% Convertir a escala de grises
grayImage = rgb2gray(i);

% Aplicar un filtro de mediana para reducir el ruido
filteredImage = medfilt2(grayImage, [5 5]);

% Ajustar contraste para mejorar la detección
contrastImage = imadjust(filteredImage);

% Detectar bordes con Canny con umbral ajustado
edges = edge(contrastImage, 'canny', [0.05 0.2]);

% Detectar la pupila (círculo más pequeño)
[centersPupila, radiiPupila] = imfindcircles(edges, [10 50], 'ObjectPolarity', 'dark', 'Sensitivity', 0.95);

% Detectar el iris (círculo más grande) aumentando sensibilidad
[centersIris, radiiIris] = imfindcircles(contrastImage, [50 200], 'ObjectPolarity', 'dark', 'Sensitivity', 0.9);

% Mostrar la imagen original
figure, imshow(i);
hold on;

title('Detección de pupila y iris');

% Dibujar el contorno de la pupila en verde
if ~isempty(centersPupila)
    viscircles(centersPupila(1,:), radiiPupila(1), 'EdgeColor', 'g', 'LineWidth', 2);
end

% Dibujar el contorno del iris en rojo
if ~isempty(centersIris)
    viscircles(centersIris(1,:), radiiIris(1), 'EdgeColor', 'r', 'LineWidth', 2);
end

hold off;
