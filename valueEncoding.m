%Mutation utilizing value encoding
function newChromosome = valueEncoding(chromosome)
alleleIndex = randi(10);

%While the mutated allele is not out of bounds, keeps trying to mutate
%allele by numbers between -20 to 20
while true
    tempChromosome = chromosome;
    randomX = randi(20);
    randomY = randi(20);
    if(rand>=0.5)
        randomX = -randomX;
    end
    if(rand>=0.5)
        randomY = -randomY;
    end
    newAllele = [randomX,randomY];
    tempChromosome(alleleIndex,:) = newAllele;
    %If Allele in bounds break while loop
    if(all(newAllele>=1) && all(newAllele<=500))
        break;
    end
end
newChromosome = tempChromosome;
end