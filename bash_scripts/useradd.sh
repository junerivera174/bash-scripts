#!/bin/bash 

# run the script as root 

if [[ $EUID -ne 0 ]]; then
    echo "This script must be run as root."
    exit 1
fi

# function to prompt for username 

read -p "enter username to add:" username 

# function to check if username already exists 

if id $username &>/dev/null; then 
	echo "user $username already exists" 
	exit 1 
fi 

# function to add user account 

useradd -m -s /bin/bash $username 

# function to prompt for password  

read -s -p "enter password for $username:" password 
echo
read -s -p "confirm password:" confirmed_password 
echo 

# check if passwords match 

if [[ "$password" != "$confirmed_password" ]]; then 
	echo "passwords do not match" 
	exit 1 
fi 

# set the password 

echo "$username:$password" | chpasswd 

# confirm user created

echo "user $username was created successfully" 
