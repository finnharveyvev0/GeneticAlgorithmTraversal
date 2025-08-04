%Code for Linear Rank selection algorithm
function choice = LinearRank(weights)
sortedWeights = sort(weights);
randomIndex = randi(sum(1:numel(weights)));
weightChance = (1:numel(weights));
weightChance = flip(weightChance);
weightChance = cumsum(weightChance);
chosenChoice = -1;
for i = 1:numel(weights)
    if(randomIndex<=weightChance(i))
        chosenChoice = find(weights == sortedWeights(i),1);
        break;
    end
end
choice = chosenChoice;