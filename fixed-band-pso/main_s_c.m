function results=main_s_c(sub_band_div,freq_opt,net_type,all_data,class)


switch sub_band_div
    case "y"
        switch freq_opt
            case "y"
                CostFunction=@(x,y,z,q) sub_mycostfunc(x,y,z,q);
                nVar=10;
                results=pso(all_data,class,CostFunction,nVar,net_type);
            case "n"
                solution=[0 1 0 1 0 1 0 1 0 1];
                filtered=sub_filtering(solution,all_data);
                features=sub_featureextraction33(filtered);
                results=single_c(features,class,net_type);
        end
    case "n"
        switch freq_opt
            case "y"
                CostFunction=@(x,y,z,q) mycostfunc(x,y,z,q);
                nVar=2;
                results=pso(all_data,class,CostFunction,nVar,net_type);
            case "n"
                features=featureextraction33(all_data);
                results=single_c(features,class,net_type);
        end
end







