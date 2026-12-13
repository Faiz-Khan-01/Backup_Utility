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
    echo -e "\nCreating Backup Directory..."
    mkdir -p ~/$dir_name
    echo "Directory $dir_name Created..."
    echo "Backup in Progress..."
    cp -r "$dir" ~/$dir_name
    sleep 2
    echo "Operation Successful..."
    sleep 1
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
        echo -e "\nCreating Directory..."
        mkdir -p ~/$dir_name
        echo -e "Directory $dir_name Created"
        echo "Backup in Progress..."
        Repetitive_Commands
        sleep 2
        echo -e "Operation Successful..."
        sleep 1
        echo -e "\nBackup Completed!\n"
    elif [ $command == "no" ]; then
        echo -e "Exiting the Menu...\n"
    else
        echo "Wrong Input. Exiting the Utility..."
    fi
}

Create_Archive() {    # to create a zip archive of Backup Directory
    echo -e "Creating Archive of $dir_name\n"
    sleep 2
    echo -e "Archiving in Progress..."
    zip $dir_name -r ~/$dir_name > /dev/null
    sleep 2
    echo "Operation Completed..."
    sleep 1
    echo -e "\nCreated Archive of $dir_name in .zip Format!\n"
}

while [ true ];   # Main loop block
do
    echo '''Enter appropriate number to perform desired action :
1 : Backup a Single Directory or File
2 : Perform a Complete Backup of Essential Directories
3 : Create an Archive of Backup Directory
4 : Exit the Utility   
'''
    read input

    if [ $input == 1 ]; then
        Backup_One_Item
    elif [ $input == 2 ]; then
        Complete_Backup
    elif [ $input == 3 ]; then
        Create_Archive
    elif [ $input == 4 ]; then
        echo "Exiting the Utility..."
        sleep 1
        break
    else 
        continue
    fi
done

# TODO: user can enter desired number of paths at once.
# TODO: basic error handling
