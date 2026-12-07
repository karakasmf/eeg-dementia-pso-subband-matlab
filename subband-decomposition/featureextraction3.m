function features=featureextraction3(filtered)

for i=1:size(filtered,1)
    subject=filtered{i,1};
    for j=1:size(subject,1)
        chan=subject(j,:);
        f1 = jfeeg('te', chan);
        f2 = jfeeg('sh', chan);
        f3 = jfeeg('le', chan);
        f4 = jfeeg('re', chan);
        chan_feat(j,:)=[f1,f2,f3,f4];
    end
    features(i,:)=reshape(chan_feat,1,[]);

end