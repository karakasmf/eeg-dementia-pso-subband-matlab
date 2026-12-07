function features=featureextractionvmd(filtered)

for i=1:size(filtered,1)
    subject=filtered{i,1};
%         disp(num2str(i))
   for j=1:size(subject,1)
        chan=subject(j,:);

        [IMF,~] = vmd(chan,'NumIMFs',6);
        IMF=IMF';

        for k=1:size(IMF,1)
            band=IMF(k,:);

        f1 = jfeeg('te', band);
        f2 = jfeeg('sh', band);
        f3 = jfeeg('le', band);
        f4 = jfeeg('re', band);

        IMF_feat(k,:)=[f1,f2,f3,f4];
              
        end
        chan_feat(j,:)=reshape(IMF_feat,1,[]);
    end
    features(i,:)=reshape(chan_feat,1,[]);
    
end