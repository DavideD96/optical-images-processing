immagine = zeros(30,30);

% immagine(20,30) = 1; %refpoint1
% immagine(2,3) = 1; %refpoint2
% immagine(10,1) = 0.1;
% immagine(11,2) = 0.1;
% immagine(10,3) = 0.1;
% immagine(9,4) = 0.1;
% immagine(10,5) = 0.1;

% immagine(3,30) = 1; %refpoint2
% immagine(12,29) = 0.1;
% immagine(11,28) = 0.1;
% immagine(10,27) = 0.1;
% immagine(9,26) = 0.1;
% immagine(10,25) = 0.1;

%set refpoint

imagesc(immagine)
pause
hold on
[ref1x,ref1y] = ginput(1);
close all

imagesc(immagine)
pause
hold on
[ref2x,ref2y] = ginput(1);
coordinates = [];

select = {'1'};
while select{1} == '1'
    [x,y] = ginput(1);
    coordinates = [coordinates;round([y,x])];
    select = inputdlg('select? [0,1]');

    for kk = 1:size(coordinates,1)
        plot(coordinates(kk,2),coordinates(kk,1),'w.', 'MarkerSize', 12);
    end    
end

coordinates = [[ref1y,ref1x];coordinates;[ref2y,ref2x]];

save("coordinates2.mat","coordinates")

