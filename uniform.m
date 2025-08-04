%Function for uniform crossover
function [child1, child2] = uniform(parent1, parent2)
%randomly generates chance for each allele
alleleChance = rand(10,1);
child1 = zeros(10,2);
child2 = zeros(10,2);
%If allele chance is over or equal to 0.5 then child 1 gets parent 2s
%allele and vice versa. Else they get the allele from the same
%numbered parent
for i = 1:10
    if (alleleChance(i)>=0.5)
        child1(i,:) = parent2(i,:);
        child2(i,:) = parent1(i,:);
    else
        child1(i,:) = parent1(i,:);
        child2(i,:) = parent2(i,:);
    end
end
