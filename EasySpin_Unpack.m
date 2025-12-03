% Specify the folder path
folderPath = 'E:\OH_samples\';

files = dir(fullfile(folderPath, '*.par'));

for i = 1:length(files)

    fileName = strcat(folderPath,'\',files(i).name);

    [x,y,p] = eprload(fileName);

    data = horzcat(x',y');

    outfile = strcat(fileName(1:end-4),'.DAT'); 

    dlmwrite(outfile, data, 'delimiter', '\t', 'precision', 6);
    

end
