#!/bin/bash

# --- CONFIGURATION & INPUT HANDLING ---

# Check if an argument was provided
if [ -z "$1" ]; then
    printf "\033[0;33mUsage: ./birthday.sh [NAME]\033[0m\n"
    echo "Try: ./birthday.sh Justin"
    echo "Or:  ./birthday.sh Erwann"
    exit 1
fi

# Get the name from the input (Case insensitive handling)
INPUT_NAME=$1
NAME_UPPER=$(echo "$INPUT_NAME" | tr '[:lower:]' '[:upper:]')

# Define Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Music Link
MUSIC_URL="https://www.youtube.com/watch?v=5u4xTa3LR2U"

# --- ASSETS ---

# Function to get ASCII Art based on name
get_name_art() {
    if [[ "$NAME_UPPER" == "JUSTIN" ]]; then
cat << "ENDART"
       _           _   _       
      | |         | | (_)      
      | |_   _ ___| |_ _ _ __  
  _   | | | | / __| __| | '_ \ 
 | |__| | |_| \__ \ |_| | | | |
  \____/ \__,_|___/\__|_|_| |_|
ENDART
    elif [[ "$NAME_UPPER" == "ERWANN" ]]; then
cat << "ENDART"
  _____                                    
 | ____|_ ____      ____ _ _ __  _ __  
 |  _| | '__\ \ /\ / / _` | '_ \| '_ \ 
 | |___| |   \ V  V / (_| | | | | | | |
 |_____|_|    \_/\_/ \__,_|_| |_|_| |_|
ENDART
    elif [[ "$NAME_UPPER" == "TANGUY" ]]; then
cat << "ENDART"
 _______                                 
|__   __|                                
   | | __ _ _ __   __ _ _   _ _   _ 
   | |/ _` | '_ \ / _` | | | | | | |
   | | (_| | | | | (_| | |_| | |_| |
   |_|\__,_|_| |_|\__, |\__,_|\__, |
                   __/ |       __/ |
                  |___/       |___/ 
ENDART
    elif [[ "$NAME_UPPER" == "NOAH" ]]; then
cat << "ENDART"
 _   _  ___    _    _   _
| \ | |/ _ \  / \  | | | |
|  \| | | | |/ _ \ | |_| |
| |\  | |_| / ___ \|  _  |
|_| \_|\___/_/   \_\_| |_|
ENDART
    elif [[ "$NAME_UPPER" == "MAKESSA" ]]; then
cat << "ENDART"
 __  __    _    _  _______ ____  ____    _
|  \/  |  / \  | |/ / ____/ ___|/ ___|  / \
| |\/| | / _ \ | ' /|  _| \___ \\___ \ / _ \
| |  | |/ ___ \| . \| |___ ___) |___) / ___ \
|_|  |_/_/   \_\_|\_\_____|____/|____/_/   \_\
ENDART
    elif [[ "$NAME_UPPER" == "IDRISS" ]]; then
cat << "ENDART"
 ___ ____  ____  ___ ____ ____
|_ _|  _ \|  _ \|_ _/ ___/ ___|
 | || | | | |_) || |\___ \\___ \
 | || |_| |  _ < | | ___) |___) |
|___|____/|_| \_\___|____/|____/
ENDART
    elif [[ "$NAME_UPPER" == "MATHIS" ]]; then
cat << "ENDART"
 __  __    _  _____ _   _ ___ ____
|  \/  |  / \|_   _| | | |_ _/ ___|
| |\/| | / _ \ | | | |_| || |\___ \
| |  | |/ ___ \| | |  _  || | ___) |
|_|  |_/_/   \_\_| |_| |_|___|____/
ENDART
    elif [[ "$NAME_UPPER" == "DIEGO" ]]; then
cat << "ENDART"
 ____ ___ _____ ____  ___
|  _ \_ _| ____/ ___|/ _ \
| | | | ||  _|| |  _| | | |
| |_| | || |__| |_| | |_| |
|____/___|_____\____|\___/
ENDART
    elif [[ "$NAME_UPPER" == "AGNÈS" || "$NAME_UPPER" == "AGNèS" ]]; then
cat << "ENDART"
    _    ____ _   _ _____ ____
   / \  / ___| \ | | ____/ ___|
  / _ \| |  _|  \| |  _| \___ \
 / ___ \ |_| | |\  | |___ ___) |
/_/   \_\____|_| \_|_____|____/
ENDART
    elif [[ "$NAME_UPPER" == "AMAURY" ]]; then
cat << "ENDART"
    _    __  __    _   _   _ ____  __   __
   / \  |  \/  |  / \ | | | |  _ \\ \ / /
  / _ \ | |\/| | / _ \| | | | |_) |\ V /
 / ___ \| |  | |/ ___ \ |_| |  _ <  | |
/_/   \_\_|  |_/_/   \_\___/|_| \_\ |_|
ENDART
    else
        echo ""
        echo "   *** $NAME_UPPER ***"
        echo ""
    fi
}

# Function to generate the cake with dynamic text centering
get_cake() {
    # If name is 6 letters (Justin/Erwann), space it out. Otherwise generic label.
    if [[ ${#NAME_UPPER} -eq 6 ]]; then
        CAKE_LABEL="$(echo $NAME_UPPER | sed 's/./& /g' | sed 's/ $//')" 
    else
        CAKE_LABEL=" B-DAY BOY "
    fi

cat << ENDCAKE
          ,,,,,
         _|||||_
        {~*~*~*~}
      __{*~*~*~*}__
     |  H A P P Y  |
   __|  B-D A Y    |__
  |   $CAKE_LABEL   |
  |___________________|
ENDCAKE
}

# Typewriter Effect Function (Switched to printf to avoid -n bugs)
typewriter() {
    text="$1"
    delay="$2"
    printf "${GREEN}"
    for (( i=0; i<${#text}; i++ )); do
        printf "${text:$i:1}"
        sleep $delay
    done
    printf "${NC}\n"
}

# --- THE SEQUENCE ---

clear
printf "${CYAN}Initializing Celebration Protocol for target: $NAME_UPPER...${NC}\n"
sleep 1

# Loading bar (Using printf \r to overwrite the line cleanly)
printf "Scanning user profile... [                    ] 0%%\r"
sleep 0.2
printf "Scanning user profile... [#####               ] 25%%\r"
sleep 0.2
printf "Scanning user profile... [##########          ] 50%%\r"
sleep 0.2
printf "Scanning user profile... [###############     ] 75%%\r"
sleep 0.2
printf "Scanning user profile... [####################] 100%%\r"
printf "\n"
sleep 0.5
clear

# 1. Happy Birthday Header
printf "${RED}"
cat << "ENDHEADER"
  _   _                       
 | | | | __ _ _ __  _ __  _   _ 
 | |_| |/ _` | '_ \| '_ \| | | |
 |  _  | (_| | |_) | |_) | |_| |
 |_| |_|\__,_| .__/| .__/ \__, |
             |_|   |_|    |___/ 
  ____  _      _   _         _             
 | __ )(_)_ __| |_| |__   __| | __ _ _   _ 
 |  _ \| | '__| __| '_ \ / _` |/ _` | | | |
 | |_) | | |  | |_| | | | (_| | (_| | |_| |
 |____/|_|_|   \__|_| |_|\__,_|\__,_|\__, |
                                     |___/ 
ENDHEADER
printf "${NC}"
sleep 0.5

# 2. Dynamic Name Art
printf "${BLUE}"
get_name_art
printf "${NC}"
sleep 0.5

# 3. Dynamic Cake
printf "${YELLOW}"
get_cake
printf "${NC}"
echo ""

# 4. Message
typewriter "Happy Birthday, $NAME_UPPER!" 0.08
sleep 0.5
echo ""

# 5. Music Trigger
printf "${PURPLE}Launching audio protocols in 3... 2... 1...${NC}\n"
sleep 1.5

if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    open "$MUSIC_URL"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    xdg-open "$MUSIC_URL"
elif [[ "$OSTYPE" == "msys" || "$OSTYPE" == "win32" ]]; then
    # Windows (Git Bash)
    start "$MUSIC_URL"
else
    # Fallback
    printf "Could not detect OS. Please open this link manually:\n$MUSIC_URL\n"
fi
