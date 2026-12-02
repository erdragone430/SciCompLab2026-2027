clear all; clc; close all;
S = load('sim10round.mat');    disp(S.transm)
S = load('sim100round.mat');   disp(S.transm)
S = load('sim1000round.mat');  disp(S.transm)
S = load('sim10000round.mat'); disp(S.transm)

%% From the result we can notice that for each row we have one element that tend to 1 and the others to 0 
% As the number of rounds increases (10, 100, 1000, 10000), transm converges to the permutation matrix [0 1 0; 0 0 1; 1 0 0]. 
% The default human player moves cyclically 1→2→3→1 (hmove = mod(rno,3)+1), 
% so rock is always followed by paper, paper always by scissors, and scissors always by rock.