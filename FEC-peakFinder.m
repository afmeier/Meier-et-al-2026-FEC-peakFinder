clear all
hold off
T = csvread('/data/cos6_10nM_UL9_FEC_1.csv');
plot(T(:,1),T(:,2)) 
[Frupt,ind1]= findpeaks(T(:,2),'MinPeakProminence',0.9); %change MinPeakProminence value to adapt to dataset
FEC = zeros(length(Frupt),2);
for i=1:length(Frupt)
   [~,ind2]= findpeaks(-abs(T(:,2)-Frupt(i)),'MinPeakProminence',0.9);
   indnextpeak = find(ind2==ind1(i))+1;
   deltax = T(ind2(indnextpeak),1)-T(ind1(i),1);
   FEC(i,:) = [deltax; Frupt(i)];
end

hold on
plot(T(ind1,1),T(ind1,2),'or')
saveas(plot(T(ind1,1),T(ind1,2),'or'), '/results/plot.jpg')
FEC

Temp = 20; % Temperature in Celsius
kT = 0.013806*(273.15+Temp);

%FEC = loop size (um), rupture force (pN)
