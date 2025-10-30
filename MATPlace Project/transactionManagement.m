function [users, listings] = transactionManagement(users, listings, current_user)
%This function handles the management of transactions where users have the
%choice to buy an item from the matched listings

    [listings, matches] = searchAndMatch(listings, current_user);
    
    if isempty(matches)
        return;
    end
    
    choice = str2double(input('Enter number to purchase (0 to cancel): ', 's'));
    
    if isnan(choice) || choice == 0 || choice > length(matches)
        return;
    end
    
    verify = input('Confirm purchase? (y/n): ', 's');

    if strcmpi(verify, 'y')
        listings(strcmp({listings.item_name}, matches(choice).item_name) & strcmp({listings.seller_email}, matches(choice).seller_email)).available = false;
        fprintf('Purchase successful!\n');
        pause(1);
    end
end