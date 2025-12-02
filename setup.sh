echo -e "Emulator Installer"
read -n 1 -s -r -p "Press any button to continue..."

echo -e "Let's update your packages and setup permissions."
pkg update -y && pkg upgrade -y
pkg install wget -y
pkg install termux-am
termux-setup-storage
clear
read -n 1 -s -r -p "Press any button to continue..."

echo -e "Downloading Retroarch, please be patient..."
wget   -q --show-progress https://buildbot.libretro.com/stable/1.22.1/android/RetroArch_aarch64.apk -P ~/storage/shared
read -n 1 -s -r -p "Press any button to continue..."

echo -e "Downloading Flycast, please be patient..."
wget   -q --show-progress https://flycast-builds.s3.fr-par.scw.cloud/android/heads/master-bf2bd7efed41e9f3367a764c2d90fcaa9c38a1f9/flycast-release.apk -P ~/storage/shared
read -n 1 -s -r -p "Press any button to continue..."

echo -e "Downloading PPSSPP, please be patient..."
wget   -q --show-progress https://www.ppsspp.org/files/1_19_3/ppsspp.apk -P ~/storage/shared
read -n 1 -s -r -p "Press any button to continue..."

echo -e "Downloading Dolphin, please be patient..."
wget   -q --show-progress https://github.com/Medard22/Dolphin-MMJR2-VBI/releases/download/U24.07.02-2407/Dolphin.MMJR2-VBI-U24.07.02-2407.apk -P ~/storage/shared
read -n 1 -s -r -p "Press any button to continue..."

clear
echo -e "We will now open the file manager for you to install the apk's downloaded."
read -n 1 -s -r -p "Press any button to continue..."
am start --user 0 -n com.android.documentsui/com.android.documentsui.files.FilesActivity
read -n 1 -s -r -p "Press any button to finish..."

clear
echo -e "FINISH"
read -n 1 -s -r -p "Press any button to close."
am startservice -a com.termux.service_stop com.termux/.app.TermuxService &> /dev/null
