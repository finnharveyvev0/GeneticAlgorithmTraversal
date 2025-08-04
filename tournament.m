%Tournament selection method, will choose two random chromosomes and return
%the index of the best chromsome between them
function choice = tournament(weights)
max = numel(weights);
randomIndex = randperm(max,2);
if(weights(randomIndex(1))<weights(randomIndex(2)))
    choice = randomIndex(1);
else
    choice = randomIndex(2);
end
end