#!/bin/bash

BASE_DIR=$(dirname $(dirname $(realpath $0)))
DATA_DIR="$BASE_DIR/data"
BACKUP_DIR="$BASE_DIR/backups"
LOG_DIR="$BASE_DIR/logs"
LOG_FILE="$LOG_DIR/backup.log"

# Tạo thư mục nếu chưa tồn tại
mkdir -p "$BACKUP_DIR"
mkdir -p "$LOG_DIR"

# Kiểm tra Internet
check_internet() {
    ping -c 1 google.com > /dev/null 2>&1
    if [ $? -eq 0 ]; then
        echo -e "\e[32mInternet OK\e[0m"
    else
        echo -e "\e[31mNo Internet\e[0m"
    fi
}

# Backup dữ liệu
backup_data() {
    TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
    BACKUP_FILE="$BACKUP_DIR/data_backup_$TIMESTAMP.tar.gz"

    tar -czf "$BACKUP_FILE" -C "$BASE_DIR" data

    echo "[$(date)] Backup created: $BACKUP_FILE" >> "$LOG_FILE"
    echo -e "\e[32mBackup thành công!\e[0m"

    # BONUS: chỉ giữ 5 file mới nhất
    ls -t $BACKUP_DIR/*.tar.gz | tail -n +6 | xargs rm -f 2>/dev/null
}

# Xem danh sách backup
list_backups() {
    ls -lh "$BACKUP_DIR"
}

# Xem log
view_logs() {
    cat "$LOG_FILE"
}

# MENU
while true; do
    echo -e "\n\e[34m===== MENU BACKUP =====\e[0m"
    echo "1. Backup dữ liệu"
    echo "2. Xem danh sách backup"
    echo "3. Xem log"
    echo "4. Kiểm tra Internet"
    echo "5. Thoát"

    read -p "Chọn: " choice

    case $choice in
        1) backup_data ;;
        2) list_backups ;;
        3) view_logs ;;
        4) check_internet ;;
        5) exit 0 ;;
        *) echo "Lựa chọn không hợp lệ!" ;;
    esac
done

