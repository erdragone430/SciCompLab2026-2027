function hmove = gen_humanBeatPredict2( rno )
%GEN_HUMAN_MOVE_MOD Human move substitute that exploits the computer policy
% Inputs:  rno  = number of the current round
% Outputs: hmove = integer {1,2,3} code of the move {rocck,paper,scissors}
%
% Strategy: the computer (predict2) predicts the human move as the most
% probable entry of row j of transm and plays the move beats it.
% We repeat this computation, predict the computer move and play the 
% move that beats it. Works for policy 2 (deterministic).

global transm history

if rno < 3
    hmove = randi(3);
    return
end

j = history(end-1,2);
[~, hnext] = max(transm(j,:));
cmove = mod(hnext,3) + 1;
hmove = mod(cmove,3) + 1;
end

% Against a deterministic policy with known rule, 
% the human can reproduce the computer's computation and win every round. 
% Against randomized policies, 
% only the probabilities of the computer's move are known, 
% so no strategy can guarantee a win in every round,
% and at best an advantage on average is possible.