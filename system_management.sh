#!/bin/bash

# ===============================
# Linux System Management Tool
# Author: Ahmed Ali Ahmed
# ===============================

# Check root
if [ "$EUID" -ne 0 ]; then
  echo "❌ Please run this script as root"
  exit 1
fi

clear
cat <<'EOF'
  ___   _   _  _   _   _   _    _   _   _ 
 / _ \ | | | || | | | | | | |  | | | | | |
/ /_\ \| |_| || |_| | | | | |  | |_| |_| |
|  _  ||  _  ||  _  | | | | |  |  _  _  _|
|_| |_||_| |_||_| |_| |_| |_|  |_| |_| |_|

   Ahmed Ali Ahmed
   System Management Tool
EOF

pause() {
  read -p "Press Enter to continue..."
}

# ===============================
# User Management
# ===============================
Users() {
PS3="Select an option: "
select choice in "Add User" "Delete User" "Modify User" "Back"
do
  case $REPLY in
    1)
      read -p "Enter username: " user
      useradd -m "$user" && echo "✅ User created"
      ;;
    2)
      read -p "Enter username: " user
      userdel -r "$user" && echo "✅ User deleted"
      ;;
    3)
      read -p "Enter username: " user
      usermod -aG sudo "$user" && echo "✅ User modified"
      ;;
    4) break ;;
    *) echo "❌ Invalid choice" ;;
  esac
done
}

# ===============================
# Group Management
# ===============================
Groups() {
PS3="Select an option: "
select choice in "Add Group" "Delete Group" "Back"
do
  case $REPLY in
    1)
      read -p "Enter group name: " grp
      groupadd "$grp" && echo "✅ Group added"
      ;;
    2)
      read -p "Enter group name: " grp
      groupdel "$grp" && echo "✅ Group deleted"
      ;;
    3) break ;;
    *) echo "❌ Invalid choice" ;;
  esac
done
}

# ===============================
# Main Menu
# ===============================
while true
do
echo "
1) User Management
2) Group Management
3) Exit
"
read -p "Choose an option: " main

case $main in
  1) Users ;;
  2) Groups ;;
  3)
     echo "👋 Goodbye!"
     exit 0
     ;;
  *) echo "❌ Invalid choice" ;;
esac
done
