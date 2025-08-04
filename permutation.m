%Function to mutate child using permutation encoding
function newChromosome = permutation(chromosome)
%Generates two random indexes then returns chromosome where alleles at two indexes are swapped
indexes = randi(10,2,1);
tempChromosome = chromosome;
tempChromosome(indexes(1),:) = chromosome(indexes(2),:);
tempChromosome(indexes(2),:) = chromosome(indexes(1),:);
newChromosome = tempChromosome;
end