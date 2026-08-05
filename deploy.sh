#!/bin/bash

echo "========================================="
echo "  Деплой из dev в stg"
echo "  Время: $(date)"
echo "========================================="

# 1. Переключаемся на stg
echo "[1/5] Переключение на ветку stg..."
git checkout stg
# 2. Получаем изменения с удалённого репозитория
echo "[2/5] Получение изменений..."
git pull origin stg

# 3. Сливаем изменения из dev
echo "[3/5] Слияние изменений из dev..."
git merge dev --no-ff -m "Merge dev into stg at $(date)"

# 4. Создаём тег с меткой времени
TAG_NAME="stg-$(date +'%Y%m%d-%H%M%S')"
echo "[4/5] Создание тега: $TAG_NAME"
git tag -a "$TAG_NAME" -m "Deploy to staging at $(date)"# 5. Отправляем изменения на удалённый репозиторий
echo "[5/5] Отправка изменений..."
git push origin stg
git push origin "$TAG_NAME"

# Возвращаемся на dev
git checkout dev

echo "========================================="
echo "✅ Деплой успешно завершён!"
echo "   Тег: $TAG_NAME"
echo "========================================="
