function features=featureextractionemd(filtered)

for i=1:size(filtered,1)
    subject=filtered{i,1};
        disp(num2str(i))
   for j=1:size(subject,1)
        chan=subject(j,:);

        [IMF,~] = emd(chan,'MaxNumIMF',6);
        IMF=IMF';
        % emd can return fewer than 6 IMFs; missing IMFs stay NaN so the
        % feature vector length is the same for every channel and subject.
        IMF_feat=NaN(6,44);

        for k=1:size(IMF,1)
            band=IMF(k,:);

        f1 = jfemg('fzc', band);
        f2 = jfemg('ewl', band);
        f3 = jfemg('emav', band);
        f4 = jfemg('asm', band);
        f5 = jfemg('ass', band);
        f6 = jfemg('msr', band);
        f7 = jfemg('ltkeo', band);
        f8 = jfemg('lcov', band);
        f9 = jfemg('card', band);
        f10 = jfemg('ldasdv', band);
        f11 = jfemg('ldamv', band);
        f12 = jfemg('dvarv', band);
        f13 = jfemg('mfl', band);
        f14 = jfemg('myop', band);
        f15 = jfemg('ssi', band);
        f16 = jfemg('vo', band);
        f17 = jfemg('tm', band);
        f18 = jfemg('aac', band);
        f19 = jfemg('mmav', band);
        f20 = jfemg('mmav2', band);
        f21 = jfemg('iemg', band);
        f22 = jfemg('dasdv', band);
        f23 = jfemg('damv', band);
        f24 = jfemg('rms', band);
        f25 = jfemg('vare', band);
        f26 = jfemg('wa', band);
        f27 = jfemg('ld', band);
        f28 = jfemg('ar', band);
        f29 = jfemg('mav', band);
        f30 = jfemg('zc', band);
        f31 = jfemg('ssc', band);
        f32 = jfemg('wl', band);
        f33 = jfemg('mad', band);
        f34 = jfemg('iqr', band);
        f35 = jfemg('kurt', band);
        f36 = jfemg('skew', band);
        f37 = jfemg('cov', band);
        f38 = jfemg('sd', band);
        f39 = jfemg('var', band);
        f40 = jfemg('ae', band);
        f41 = jfemg('te', band);
        f42 = jfemg('sh', band);
        f43= jfemg('le', band);
        f44 = jfemg('re', band);

        IMF_feat(k,:)=[f1,f2,f3,f4,f5,f6,f7,f8,f9,f10,...
            f11,f12,f13,f14,f15,f16,f17,f18,f19,f20,...
            f21,f22,f23,f24,f25,f26,f27,f28,f29,f30,...
            f31,f32,f33,f34,f35,f36,f37,f38,f39,f40,f41,f42,f43,f44];
              
        end
        chan_feat(j,:)=reshape(IMF_feat,1,[]);
    end
    features(i,:)=reshape(chan_feat,1,[]);
    
end