clear all; clc; close all;
files = dir('*pred3.mat');
for k = 1:numel(files)
    S = load(files(k).name);
    if isfield(S,'transm2')
        fprintf('\n%s  (rounds: %d)\n', files(k).name, numel(S.results));
        disp(S.transm2)
    end
end

%As the number of rounds increases (10, 100, 1000, 10000), transm2 converges to the permutation matrix [0 0 1; 1 0 0; 0 1 0]. 
% The human player follows the default user-defined matrix, which is deterministic, so transm converges to it. 
% predict3 then draws the predicted move from an almost deterministic row and plays the move that beats it,
% which is equivalent to repeating the human's previous move. 
% The computer's moves are therefore the human's sequence delayed by one round, and share its transition matrix.