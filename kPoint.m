%K point crossover where k = 1
function [child1, child2] = kPoint(parent1, parent2)
crossoverPoint = randi(10);
child1 = zeros(10,2);
child2 = zeros(10,2);

%If index is over or equal to crossover point then starts swapping alleles
for i=1:10
    if(i>=crossoverPoint)
        child1(i,:) = parent2(i,:);
        child2(i,:) = parent1(i,:);
    else
        child1(i,:) = parent1(i,:);
        child2(i,:) = parent2(i,:);
    end
end