% chromosome in a group of choices. It returns the index of the chosen chromosome.
% ---------------------------------------------------------
function choice = Roulette(weights)
%Because the best fitness will have the lowest value, the slection needs to
%be flipped due to how roullette wheel works
fitnessConfiguration = numel(weights) + 1;
configuredWeights = weights/sum(weights);
accumulation = cumsum(configuredWeights);
p = rand();
chosen_index = -1;
for index = 1 : length(accumulation)
    if (accumulation(index) >= p)
        chosen_index = fitnessConfiguration - index;
        break;
    end
end
choice = chosen_index;