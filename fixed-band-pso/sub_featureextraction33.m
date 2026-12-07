function sub_feat=sub_featureextraction33(filtered)

for i=1:size(filtered,1)
    for xx=1:5
    subject=filtered{i,xx};
    opts.fs=250;
    for j=1:size(subject,1)
        chan=subject(j,:);
        f1 = jfeeg('mcl', chan);
        f2 = jfeeg('ha', chan);
        f3 = jfeeg('hm', chan);
        f4 = jfeeg('hc', chan);
        f5 = jfeeg('1d', chan);
%         f6 = jfeeg('n1d', chan);
        f7 = jfeeg('2d', chan);
%         f8 = jfeeg('n2d', chan);
        f9 = jfeeg('me', chan);
        f10 = jfeeg('mte', chan);
        f11 = jfeeg('lrssv', chan);
        f12 = jfeeg('te', chan);
        f13 = jfeeg('sh', chan);
        f14 = jfeeg('le', chan);
        f15 = jfeeg('re', chan);
        f16 = jfeeg('am', chan);
        f17 = jfeeg('sd', chan);
        f18 = jfeeg('var', chan);
        f19 = jfeeg('md', chan);
        f20 = jfeeg('max', chan);
        f21 = jfeeg('min', chan);
%         f22 = jfeeg('ar', chan);
        f23= jfeeg('kurt', chan);
        f24 = jfeeg('skew', chan);
%         f25 = jfeeg('bpd', chan,opts);
%         f26 = jfeeg('bpt', chan,opts);
%         f27 = jfeeg('bpa', chan,opts);
%         f28 = jfeeg('bpb', chan,opts);
%         f29 = jfeeg('bpg', chan,opts);
%         f30 = jfeeg('rba', chan,opts);
%         chan_feat(j,:)=[f1,f2,f3,f4,f5,f6,f7,f8,f9,f10,...
%             f11,f12,f13,f14,f15,f16,f17,f18,f19,f20,...
%             f21,f22,f23,f24,f25,f26,f27,f28,f29,f30];

chan_feat(j,:)=[f1,f2,f3,f4,f5,f7,f9,f10,...
            f11,f12,f13,f14,f15,f16,f17,f18,f19,f20,...
            f21,f23,f24];
    end
    %     disp(['Subject ' num2str(i) ' Features Extracted']);
    band_feat(xx,:)=reshape(chan_feat,1,[]);
    
    
    end
    sub_feat(i,:)=reshape(band_feat,1,[]);
end