function [users, listings] = mainMenu(users, listings, current_user)
%This function is the main menu of the user once they have signed in. They
%are identified with their unique user ID and all their listings and
%account information are identified to be used

    while true
        clc;
        fprintf('-----------------------------------------\n')
        fprintf('--------Welcome to the MAT Place---------\n')
        fprintf('-----------------------------------------\n\n')
        fprintf('Welcome, %s\n', current_user.name)
        fprintf('Type action (lowercase):\n')
        fprintf('LOGOUT / BROWSE LISTINGS / LIST AN ITEM\n')
        fprintf('EDIT MY LISTINGS / UPDATE ACCOUNT\n\n')
        
        input_action = lower(input('-> ', 's'));

        check = ["logout", "browse listings", "list an item", "edit my listings", "update account"];
        
        while ~contains(input_action, check)
            input_action = lower(input('Invalid action! Try again: ', 's'));
        end
        
        switch input_action
            case 'logout'
                return;
            case 'list an item'
                listings = listingManagement(input_action, listings, current_user);
            case 'edit my listings'
                listings = listingManagement(input_action, listings, current_user);
            case 'browse listings'
                [users, listings] = transactionManagement(users, listings, current_user);
            case 'update account'
                user_idx = find(strcmp({users.email}, current_user.email));
                [users(user_idx).name, users(user_idx).email, users(user_idx).phone_num, users(user_idx).password] = updateAccount(users(user_idx));
                current_user = users(user_idx);
        end
    end
end
