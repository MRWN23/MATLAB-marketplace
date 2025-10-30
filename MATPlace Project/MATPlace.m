function MATPlace()
%This function is the heart of the program. It takes the users input to
%identify them by either registering or logging in.

    users = struct('name', {}, 'email', {}, 'phone_num', {}, 'password', {}, 'preferences', {}, 'listings', {});
    listings = struct('seller_email', {}, 'item_name', {}, 'price', {},'category', {}, 'location', {}, 'condition', {}, 'available', {});

%% ------------------------------ LOGIN/REGISTER WELCOME SCREEN ------------------------------
    while true
    fprintf('-----------------------------------------\n')
    fprintf('--------Welcome to the MAT Place---------\n')
    fprintf('-----------------------------------------\n')
    fprintf('\n')
    fprintf('Welcome, \n')
    fprintf("Type the action of what you want to do, 'close' to end this app: \n")
    fprintf("REGISTER / LOGIN \n\n")

        input_action = lower(input('-> ', 's'));
       
        valid_actions = ["register", "login", "close"];

        while ~ismember(input_action, valid_actions)
            input_action = lower(input('Invalid action! Try again: ', 's'));
        end

        if strcmp(input_action, 'close')
            clc;
            disp('Goodbye!');
            pause(3);
            return;
        end
        
        [users, current_user] = userManagement(input_action, users);

        if ~isempty(current_user)
            [users, listings] = mainMenu(users, listings, current_user);
        end
    end
end