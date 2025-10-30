function [listings, matched_listings] = searchAndMatch(listings, current_user)
% This function handles searching for listings. It handles a situation
% where there are no listings and also compares listings for best matches.
% It matches listings by using a simple weighting system where price is
% weighed at 60% and condition is weighed at 40%. Users are also given the
% option to search without listing a preferred price or location

    clc;
    matched_listings = [];
    if isempty(listings)
        fprintf('No listings available!\n');
        pause(3);
        return;
    end

    price_max = str2double(input('Max price (enter for default): ', 's'));
    if isnan(price_max)
        price_max = current_user.preferences.price_range(2);
    end
    
    location = input('Location (enter for any): ', 's');
    category = input('Category (enter for any): ', 's');
    
    available = [listings.available];
    prices = [listings.price];
    matches = available & (prices <= price_max);
    
    if ~isempty(location)
        matches = matches & strcmp({listings.location}, location);
    end
    if ~isempty(category)
        matches = matches & strcmp({listings.category}, category);
    end
    
    matched_listings = listings(matches);
    
    if ~isempty(matched_listings)
        scores = zeros(1, length(matched_listings));
        conditions = {'Fair', 'Good', 'Like New', 'New'};
        for i = 1:length(matched_listings)
            price_score = 1 - (matched_listings(i).price / price_max);
            
            cond_idx = find(strcmp(conditions, matched_listings(i).condition));
            if isempty(cond_idx)
                cond_score = 0.25;
            else
                cond_score = cond_idx / length(conditions);
            end
            
            scores(i) = 0.6 * price_score + 0.4 * cond_score;
        end
        [~, order] = sort(scores, 'descend');
        matched_listings = matched_listings(order);
        
        for i = 1:length(matched_listings)
            fprintf('%d: %s - $%.2f (%s, %s)\n', i, matched_listings(i).item_name, ...
                matched_listings(i).price, matched_listings(i).condition, ...
                matched_listings(i).location);
        end
    else
        fprintf('No matches found!\n');
    end
end