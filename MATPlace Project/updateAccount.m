function [name, email, phone_num, password] = updateAccount(current_user)
%This function is used to update the users account information. Their
%information is found by going into the current user struct and allows for
%editing to the name, email, phone number and password. It asks the user to
%enter their password as a security measure

    name = current_user.name;
    email = current_user.email;
    phone_num = current_user.phone_num;
    password = current_user.password;
    
    clc;
    fprintf('Current info:\n');
    fprintf('Name: %s\nEmail: %s\nPhone: %s\nPassword: ********\n', ...
        name, email, phone_num);
    update_field = lower(input('What to update (name/email/phone/password/back): ', 's'));
    
    switch update_field
        case 'name'
            name = input('New name: ', 's');
        case 'email'
            email = lower(input('New email: ', 's'));
            while ~contains(email, '@')
                email = lower(input('Enter valid email: ', 's'));
            end
        case 'phone'
            phone_num = input('New phone: ', 's');
        case 'password'
            password = input('New password: ', 's');
            verify = input('Verify password: ', 's');
            while ~strcmp(password, verify)
                fprintf('Passwords don''t match!\n');
                verify = input('Verify password: ', 's');
            end
        case 'back'
            return;
    end

    verify = input('Enter current password to confirm: ', 's');
    while ~strcmp(verify, current_user.password)
        verify = input('Wrong password! Try again: ', 's');
    end
end