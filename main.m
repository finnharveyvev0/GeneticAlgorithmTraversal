%Generate bitmap
map = im2bw(imread('random_map.bmp'));
%map = double(mapRaw);
%generate matrixs and variables for initialisation, including getting inputs from user
selectionMethod = input("Pick a selection method:\n0) Tournament\n1) Linear Ranking\n2) Roullette\n");
crossoverOperator = input("Pick a crossover operator:\n0) K point\n1) Uniform\n");
mutationOperator = input("Pick a mutation operator:\n0) Permutation\n1) Value Encoding\n");

points = 10;
start = [1,1];
finish = [500,500];
iterations = 500;
population_size = 20;
chromosome_weights = zeros(population_size, 1);
chromosome_list = zeros(points, 2, population_size);


%Generate chromosomes
for i = 1:population_size
    for j = 1:points
        temp_Chromosome = randi(500,points,2);
    end
    chromosome_list(:,:,i) = temp_Chromosome(:,:);
end



%%Functions for calculating the fitness of chromosomes

%Function for calculating distance between 2 points
function pyDistance = pythagoras(x,y,xEnd,yEnd)
xDistance = abs(xEnd-x);
yDistance = abs(yEnd-y);
pyDistance = sqrt((xDistance^2)+(yDistance^2));
end

%Function to get real weight using both functions
function realDistance = calculateRealDistance(x,y,xEnd,yEnd,map)
weightPenalty = bresenham(x,y,xEnd,yEnd,map);
pyDistance = pythagoras(x,y,xEnd,yEnd);
realDistance = pyDistance + (pyDistance*weightPenalty);
end

%Function to calculate all the weights of the chromosomes, the lower the
%distance/weight the better the chromosome
function weights = weightCalculator(chromosomes,chromosome_list,map,points)
tempWeights = zeros(chromosomes,1);

    for i = 1:chromosomes
        totalWeight = 0;
        totalWeight = totalWeight + calculateRealDistance(1,1,chromosome_list(1,1,i),chromosome_list(1,2,i),map);
        for j = 1:points-1
            totalWeight = totalWeight + calculateRealDistance(chromosome_list(j,1,i),chromosome_list(j,2,i),chromosome_list(j+1,1,i),chromosome_list(j+1,2,i),map);
        end
        totalWeight = totalWeight + calculateRealDistance(chromosome_list(points,1,i), chromosome_list(points,2,i), 500, 500, map);
        tempWeights(i) = totalWeight;
    end
    weights = tempWeights;
end


tic
%Start of genetic algorithm
for k=1:iterations

    chromosome_weights = weightCalculator(population_size,chromosome_list,map,points);

    %Pick best two chromosomes to be added to new chromosome list
    sortedWeights = sort(chromosome_weights);
    bestIndex1 = find(chromosome_weights == sortedWeights(1),1);
    bestIndex2 = find(chromosome_weights == sortedWeights(2),1);

    %Initialises new chromosome list and adds best two chromosomes to list
    newChromosomePopulation = zeros(points,2,population_size);
    newChromosomeWeights = zeros(population_size,1);

    newChromosomePopulation(:,:,1) = chromosome_list(:,:,bestIndex1);
    newChromosomePopulation(:,:,2) = chromosome_list(:,:,bestIndex2);

    newChromosomeIndex = 3;
    amountOfNewChromosomes = 2;

    newChromosomeWeights(1:amountOfNewChromosomes) = weightCalculator(amountOfNewChromosomes,newChromosomePopulation,map,points);

    while(newChromosomeIndex < population_size)
    
        %Selection algorithms
        if(selectionMethod == 0)
            choice1 = tournament(chromosome_weights);
            choice2 = tournament(chromosome_weights);
        end
        if(selectionMethod == 1)
            choice1 = LinearRank(chromosome_weights);
            choice2 = LinearRank(chromosome_weights);
        end
        if(selectionMethod == 2)
            choice1 = Roulette(chromosome_weights);
            choice2 = Roulette(chromosome_weights);
        end
        
        %Gets new chromosomes from chromosome list using index from
        %selection method
        newChromosome1 = chromosome_list(:,:,choice1);
        newChromosome2 = chromosome_list(:,:,choice2);
        
        child1 = newChromosome1;
        child2 = newChromosome2;
        %Crossovers if it randomly decides to
        if(rand<0.8)
            if(crossoverOperator==0)
                [child1, child2] = kPoint(newChromosome1, newChromosome2);
            end
            if(crossoverOperator==1)
                [child1, child2] = uniform(newChromosome1, newChromosome2);
            end
        end

        %Random chance for mutation on newChromosome1
        if(rand<0.2)
            if(mutationOperator == 0)
                child1 = permutation(child1);
            end
            if(mutationOperator == 1)
                child1 = valueEncoding(child1);
            end
        end

        %Random chance for mutation on newChromosome2
        if(rand<0.2)
            if(mutationOperator == 0)
                child2 = permutation(child2);
            end
            if(mutationOperator == 1)
                newChromosome2 = valueEncoding(child2);
            end
        end

        %Adds new chromosomes to new population and increments appropriate
        %counters
        newChromosomePopulation(:,:,newChromosomeIndex) = child1;
        newChromosomeIndex = newChromosomeIndex + 1;
        newChromosomePopulation(:,:,newChromosomeIndex) = child2;
        newChromosomeIndex = newChromosomeIndex + 1;
        amountOfNewChromosomes = amountOfNewChromosomes + 2;
        newChromosomeWeights(1:amountOfNewChromosomes) = weightCalculator(amountOfNewChromosomes,newChromosomePopulation,map,points);
    end
    chromosome_list(:,:,:) = newChromosomePopulation(:,:,:);
end
algorithmTime = toc;

%Selecting best Chromosomes best chromosomes from list 
sortedWeights = sort(chromosome_weights);
bestIndex = find(chromosome_weights == sortedWeights(1),1);
bestChromosome = chromosome_list(:,:,bestIndex); 

%drawing line on map
path = zeros(12,2);
path(1,:) = 1;
path(12,:)=500;
for i=1:points
    path(i+1,:)=bestChromosome(i,:);
end

clf;
imshow(map);
rectangle('position',[1 1 size(map)-1],'edgecolor','k');
line(path(:,1),path(:,2));

%Printing total time for genetic algorithm to complete
algorithmTime

%Printing the eucliean distance travelled of the final path
totalWeight = 0;
totalWeight = totalWeight + calculateRealDistance(1,1,chromosome_list(1,1,i),chromosome_list(1,2,i),map);
for j = 1:points-1
    totalWeight = totalWeight + calculateRealDistance(chromosome_list(j,1,i),chromosome_list(j,2,i),chromosome_list(j+1,1,i),chromosome_list(j+1,2,i),map);
end
totalWeight = totalWeight + calculateRealDistance(chromosome_list(points,1,i), chromosome_list(points,2,i), 500, 500, map);
pathDistance = totalWeight;
pathDistance
