function features=featureextractiontqwt(filtered)

for i=1:size(filtered,1)
    subject=filtered{i,1};
%         disp(num2str(i))
   for j=1:size(subject,1)
        chan=subject(j,:);

        [wt,~] = tqwt(chan,Level=5,QualityFactor=2);
        mra = tqwtmra(wt,size(chan,2),QualityFactor=2);

        for k=1:size(mra,1)
            band=mra(k,:);

         f1 = jfeeg('te', band);
        f2 = jfeeg('sh', band);
        f3 = jfeeg('le', band);
        f4 = jfeeg('re', band);

        mra_feat(k,:)=[f1,f2,f3,f4];
              
        end
        chan_feat(j,:)=reshape(mra_feat,1,[]);
    end
    features(i,:)=reshape(chan_feat,1,[]);
    
end