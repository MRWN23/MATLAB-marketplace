function [users, current_user] = userManagement(action, users)
%This function takes the users action from the main menu and handles it.
%The registering case gets information from the user and adds it to the
%struct of users, allowing this user to have their distinct preferences and
%listings. The logging in case identifies the user with their email and
%password and once successful, returns the unique user ID (Ex. 0010)

    current_user = [];

    switch action
        case 'register'
            clc;
            name = input('Full name: ', 's');
            email = lower(input('Email address: ', 's'));
            
            while ~contains(email, '@') || any(strcmp({users.email}, email))
                email = lower(input('Enter valid, unique email: ', 's'));
            end
            
            phone_num = input('Phone number: ', 's');
            password = input('Create password: ', 's');
            verify_password = input('Verify password: ', 's');
            
            while ~strcmp(password, verify_password)
                fprintf('Passwords don''t match!\n');
                verify_password = input('Verify password: ', 's');
            end

            preferences = struct('price_range', [0 1000], ...
                'condition', 'Any', 'categories', {{'Electronics', 'Furniture'}});
            
            new_user = struct('name', name, 'email', email, ...
                'phone_num', phone_num, 'password', password, ...
                'preferences', preferences, 'listings', []);
            users(end+1) = new_user;
            current_user = new_user;
            
        case 'login'
            clc;
            login_email = lower(input('Enter email: ', 's'));
            login_password = input('Enter password: ', 's');
            
            user_idx = find(strcmp({users.email}, login_email));
            while isempty(user_idx) || ~strcmp(users(user_idx).password, login_password)
                fprintf('Invalid credentials!\n');
                login_email = lower(input('Enter email: ', 's'));
                login_password = input('Enter password: ', 's');
                user_idx = find(strcmp({users.email}, login_email));
            end

            current_user = users(user_idx);
    end
end