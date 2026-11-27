% Asteroid counting, base MATLAB. Run beside Spacecraft_Image.png.
G = double(rgb2gray(imread('Spacecraft_Image.png')))/255;
K = [1 0 -1; 2 0 -2; 1 0 -1]/8;               % Sobel kernels
E = hypot(conv2(G,K,'same'),conv2(G,K','same')) > 0.008;
[x,y] = meshgrid(-5:5);
D = conv2(double(E),double(x.^2+y.^2<=25),'same')>0;
rim = false(size(G)); rim([1 end],:) = true; rim(:,[1 end]) = true;
B = regions(~D,4);                              % exterior background
F = D | (B>0 & ~ismember(B,unique(B(rim & ~D))));
C = regions(F,8);                               % foreground regions
area = accumarray(C(F),1);
keep = setdiff(find(area>=10000),unique(C(rim)));
[mask,L] = ismember(C,keep);                    % consecutive labels
N = numel(keep);
fprintf('Number of detected objects: %d\n',N);

% A 42% colour overlay retains asteroid texture at each accepted pixel.
palette = [0.10 0.70 0.90; 0.95 0.45 0.12; 0.62 0.35 0.82];
O = repmat(G,1,1,3);
for k = 1:3
    tone = palette(1+mod(max(L(:)-1,0),3),k);
    O(:,:,k) = G + 0.42*mask.*(reshape(tone,size(G))-G);
end
figure('Color','w'); tiledlayout(2,2); colormap(gray(256));
stages = {G,E,mask,O};
titles = {'Grayscale scene','Sobel edges','Cleaned mask','Detected objects'};
for k = 1:4
    nexttile; imagesc(stages{k},[0 1]); axis image off; title(titles{k});
end

function labels = regions(mask,connectivity)
% Connect occupied pixels via two or four forward neighbours. Zero padding
% prevents wraparound; graph connectivity supplies each component label.
    ids = zeros(size(mask)+2); [r,c] = find(mask);
    here = sub2ind(size(ids),r+1,c+1); ids(here) = 1:numel(here);
    stride = size(ids,1); steps = [1,stride,stride-1,stride+1];
    to = ids(here+steps(1:connectivity/2));
    from = repmat((1:numel(here))',1,connectivity/2);
    link = to>0; g = graph(from(link),to(link),[],numel(here));
    labels = zeros(size(mask)); labels(mask) = conncomp(g);
end
