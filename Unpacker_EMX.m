% Specify the folder path
folderPath = 'C:\ path to file';

% Get a list of all files in the folder
files = dir(fullfile(folderPath, '*.par'));

% Loop through each file
for i = 1:length(files)

    % Get the file name
    fileName = strcat(folderPath,'\',files(i).name);

    [x,y,p] = eprload(fileName);

    data = horzcat(x',y');

    outfile = strcat(fileName(1:end-4),'.DAT'); 

    dlmwrite(outfile, data, 'delimiter', '\t', 'precision', 6);
    

end