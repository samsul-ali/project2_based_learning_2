#!/bin/bash
SOURCE_DIR="source_files"
BACKUP_DIR="backup"
LOG_FILE="logs/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_NAME="backup_$TIMESTAMP.tar.gz"
echo "backup di jalankan pada $TIMESTAMP" >> $LOG_FILE

FILES=$(find "$SOURCE_DIR" -name "*.txt" -o -name "*.pdf" -mtime -1)

if [ -z "$FILES" ]; then
echo "tidak ada file yang memenuhi kriteia." >> $LOG_FILE
echo "backup gagal: tidak ada file yang di temukan." >> $LOG_FILE
exit 1
fi

tar -czf "$BACKUP_DIR/$BACKUP_NAME" $FILES 2>> $LOG_FILE
if [ $? -eq 0 ]; then
echo "backup berhasil: $BACKUP_NAME" >> $LOG_FILE
echo "backup berhasil!"
else
echo "backup gagal saat proses kompres." >> $LOG_FILE
echo "backup gagal!"
exit 1
fi
