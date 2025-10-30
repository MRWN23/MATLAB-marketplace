function listings = listingManagement(action, listings, current_user)
% This function manages listings. It contains code for creating a new
% listing for an item and editing the listings of the user by using their
% unique user ID

    switch action
        case 'list an item'
            clc;
            item_name = input('Item name: ', 's');
            price = str2double(input('Price ($): ', 's'));
            while isnan(price) || price < 0
                price = str2double(input('Enter valid price: ', 's'));
            end
            
            fprintf('Categories: Electronics, Furniture, Clothing, Books\n');
            category = input('Category: ', 's');
            location = input('Location: ', 's');
            fprintf('Conditions: New, Like New, Good, Fair\n');
            condition = input('Condition: ', 's');
            
            new_listing = struct('seller_email', current_user.email, ...
                'item_name', item_name, 'price', price, ...
                'category', category, 'location', location, ...
                'condition', condition, 'available', true);
            listings(end+1) = new_listing;
            fprintf('Item listed successfully!\n');
            pause(3);
            
        case 'edit my listings'
            user_listings = find(strcmp({listings.seller_email}, current_user.email));
            if isempty(user_listings)
                fprintf('No listings found!\n');
                pause(3);
                return;
            end
            
            clc;
            for i = 1:length(user_listings)
                fprintf('%d: %s - $%.2f\n', i, listings(user_listings(i)).item_name, ...
                    listings(user_listings(i)).price);
            end
            idx = str2double(input('Enter listing number to edit (0 to cancel): ', 's'));
            
            if idx == 0 || isnan(idx) || idx > length(user_listings)
                return;
            end
            
            listings(user_listings(idx)).price = str2double(input('New price: ', 's'));
            listings(user_listings(idx)).condition = input('New condition: ', 's');
    end
end