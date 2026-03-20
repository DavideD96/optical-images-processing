dim_im = [30,30];

coordinates1 = load("coordinates1.mat");
coordinates1 = round(coordinates1.coordinates);

coordinates2 = load("coordinates2.mat");
coordinates2 = round(coordinates2.coordinates);

puzzle = zeros(dim_im+[abs(coordinates2(1,1)-coordinates1(end,1)),coordinates2(1,2)-coordinates1(end,2)]);

if coordinates1(end,1) > coordinates2(1,1) %allora sposto in basso immagine 2
    coordinates2(2:end-1,1) = coordinates2(2:end-1,1) + abs(coordinates2(1,1) - coordinates1(end,1));
else
    coordinates1(2:end-1,1) = coordinates1(2:end-1,1) + abs(coordinates2(1,1) - coordinates1(end,1));
    
end

coordinates1(2:end-1,2) = coordinates1(2:end-1,2) - coordinates1(end,2) + coordinates2(1,2);
coordinates1
coordinates2

for kk = 2:length(coordinates1)-1
    puzzle(coordinates1(kk,1),coordinates1(kk,2)) = 1;
end

for kk = 2:length(coordinates2)-1
    puzzle(coordinates2(kk,1),coordinates2(kk,2)) = 1;
end

imagesc(puzzle);