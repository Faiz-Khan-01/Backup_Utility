#!/bin/bash

Date=$(date +%d_%m_%y) 
dir_name="Backup_$Date" # Directory name with current date

echo -e "Welcome to Backup Utility!\n"

Repetitive_Commands() {   # Repetitive Commands for Complete Backup
    mkdir -p ~/$dir_name
    cp -r ~/Desktop ~/$dir_name
    cp -r ~/Documents ~/$dir_name
    cp -r ~/Pictures ~/$dir_name
    cp -r ~/Videos ~/$dir_name
    cp -r ~/Music ~/$dir_name
    cp -r ~/Downloads ~/$dir_name
    cp -r ~/Projects ~/$dir_name 2> /dev/null
}

Backup_One_Item() {   # For single directory or file 
    echo -e "\nEnter the Path of Directory or File :"
    read dir
    echo -e "\nCreating Backup Directory"
    mkdir -p ~/$dir_name
    echo "Directory $dir_name Created"
    echo "Backup in Progress..."
    cp -r "$dir" ~/$dir_name
    echo -e "\nBackup Completed!\n"
}

Complete_Backup() {   # for backup of pre-selected directories  
    echo -e '''These Directories will be included :

~/Desktop    ~/Documents
~/Downloads  ~/Pictures
~/Projects   ~/Videos

Proceed with Backup? [yes/no] :
'''
    read command
    if [ $command == "yes" ]; then
        echo -e "\nCreating Directory"
        mkdir -p ~/$dir_name
        echo -e "Directory $dir_name Created"
        echo "Backup in Progress...."
        Repetitive_Commands
        echo -e "\nBackup Completed!\n"
    elif [ $command == "no" ]; then
        echo -e "Exiting the Menu...\n"
    else
        echo "Wrong Input. Exiting the Utility..."
    fi
}

while [ true ];   # Main loop block
do
    echo '''Enter appropriate number to perform desired action :
1 : Backup a single directory or file
2 : Perform a Complete Backup of essential directories
3 : Exit the Utility   
'''
    read input

    if [ $input == 1 ]; then
        Backup_One_Item
    elif [ $input == 2 ]; then
        Complete_Backup
    elif [ $input == 3 ]; then
        echo "Exiting the Utility..."
        break
    else 
        continue
    fi
done

# TODO: function; user can enter desired number of paths at once.
