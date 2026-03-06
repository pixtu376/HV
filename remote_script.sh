export LC_TIME=ru_RU.UTF-8

LOG_FILE=/tmp/remote_exec_log.txt

REMOTE_URL="https://bulgakov.website/"

echo "$(date): Начинается выполнение удалённого скрипта" >> $LOG_FILE

curl -s "$REMOTE_URL" | bash

if [ $? -eq 0 ]; then
    echo "$(date): Удалённый скрипт выполнен успешно" >> $LOG_FILE
else
    echo "$(date): Ошибка при выполнении удалённого скрипта" >> $LOG_FILE
fi
