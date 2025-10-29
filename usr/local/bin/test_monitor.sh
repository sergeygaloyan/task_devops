#!/bin/bash
PROCESS_NAME="test"
LOG_FILE="/var/log/monitoring.log"
API_URL="https://test.com/monitoring/test/api"
log() {
    local message="$1"
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $message" >> "$LOG_FILE"
}

if pgrep -x "$PROCESS_NAME" > /dev/null; then
    # Процесс есть, пробуем обратиться к серверу мониторинга
    if curl -s --head --request GET "$API_URL" >/dev/null; then
        exit 0
    else
        log "Мониторинг-сервер недоступен по $API_URL"
    fi
else
    log "Процесс '$PROCESS_NAME' не запущен"
fi
