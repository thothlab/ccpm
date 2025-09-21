#!/bin/bash

# CCPM Universal Installation Script
# Поддерживает установку с GitHub или из локального каталога

REPO_URL="https://github.com/thothlab/ccpm.git"
TARGET_DIR="${1:-$(pwd)}"

show_help() {
    echo "🚀 CCPM Universal Installation Script"
    echo "======================================"
    echo ""
    echo "Использование:"
    echo "  $0 [target_directory]           # Интерактивный режим"
    echo "  $0 --github [target_directory]  # Установка с GitHub"
    echo "  $0 --local [target_directory]   # Установка из локального каталога"
    echo "  $0 --help                       # Показать эту справку"
    echo ""
    echo "Параметры:"
    echo "  target_directory  Целевой каталог для установки (по умолчанию: текущий)"
    echo ""
}

install_from_github() {
    local target_dir="$1"

    echo "🌐 Установка CCPM с GitHub..."
    echo "Клонирование репозитория из $REPO_URL..."
    echo ""

    # Создаем временный каталог
    temp_dir=$(mktemp -d)

    # Клонируем в временный каталог
    git clone "$REPO_URL" "$temp_dir"

    if [ $? -eq 0 ]; then
        echo "✅ Клонирование успешно завершено."

        # Создаем целевой каталог если нужно
        if [ ! -d "$target_dir" ]; then
            echo "📁 Создаем целевой каталог: $target_dir"
            mkdir -p "$target_dir"
        fi

        # Копируем файлы из временного каталога
        echo "📋 Копируем CCPM файлы..."
        cp -r "$temp_dir/.claude" "$target_dir/"
        cp "$temp_dir/README.md" "$target_dir/"
        cp "$temp_dir/CCPM_README.md" "$target_dir/" 2>/dev/null || true
        cp "$temp_dir/CCPM_README-ru.md" "$target_dir/" 2>/dev/null || true

        # Удаляем временный каталог
        rm -rf "$temp_dir"

        echo "🧹 Временные файлы удалены."

    else
        echo "❌ Ошибка: Не удалось клонировать репозиторий."
        echo "Проверьте подключение к интернету и попробуйте снова."
        rm -rf "$temp_dir"
        exit 1
    fi
}

install_from_local() {
    local target_dir="$1"

    echo "🏠 Установка CCPM из локального каталога..."
    echo ""

    # Проверяем, что мы в правильном каталоге
    if [ ! -d ".claude" ]; then
        echo "❌ Ошибка: .claude каталог не найден"
        echo "Запустите скрипт из каталога CCPM или используйте --github"
        exit 1
    fi

    echo "📁 Целевой каталог: $target_dir"

    # Создаем целевой каталог если нужно
    if [ ! -d "$target_dir" ]; then
        echo "📁 Создаем целевой каталог..."
        mkdir -p "$target_dir"
    fi

    # Проверяем, не устанавливаем ли мы в тот же каталог
    if [ "$(cd "$target_dir" && pwd)" = "$(pwd)" ]; then
        echo "❌ Ошибка: Нельзя установить в тот же каталог"
        echo "Укажите другой целевой каталог"
        exit 1
    fi

    # Копируем .claude
    echo "📋 Копируем CCPM..."
    cp -r .claude "$target_dir/"

    # Копируем документацию
    cp README.md "$target_dir/" 2>/dev/null || true
    cp CCPM_README.md "$target_dir/" 2>/dev/null || true
    cp CCPM_README-ru.md "$target_dir/" 2>/dev/null || true

    echo "✅ Локальная установка завершена!"
}

choose_installation_method() {
    echo "🚀 CCPM Installation"
    echo "===================="
    echo ""
    echo "Выберите способ установки:"
    echo "1) 🌐 Установить с GitHub (рекомендуется)"
    echo "2) 🏠 Установить из локального каталога"
    echo "3) ❌ Отмена"
    echo ""

    while true; do
        read -p "Введите номер (1-3): " choice
        case $choice in
            1)
                install_from_github "$TARGET_DIR"
                break
                ;;
            2)
                install_from_local "$TARGET_DIR"
                break
                ;;
            3)
                echo "Установка отменена."
                exit 0
                ;;
            *)
                echo "Неверный выбор. Введите 1, 2 или 3."
                ;;
        esac
    done
}

show_success_message() {
    echo ""
    echo "🎯 Следующие шаги:"
    if [ "$TARGET_DIR" != "$(pwd)" ]; then
        echo "   cd $TARGET_DIR"
    fi
    echo "   /pm:init-local"
    echo "   /pm:help-local"
    echo ""
    echo "📖 Документация:"
    echo "   README.md - Быстрый старт"
    echo "   CCPM_README.md - Полная документация"
    echo ""
    echo "🎉 CCPM установлен успешно!"
}

# Основная логика скрипта
case "$1" in
    --help|-h)
        show_help
        exit 0
        ;;
    --github)
        TARGET_DIR="${2:-$(pwd)}"
        install_from_github "$TARGET_DIR"
        show_success_message
        ;;
    --local)
        TARGET_DIR="${2:-$(pwd)}"
        install_from_local "$TARGET_DIR"
        show_success_message
        ;;
    *)
        # Интерактивный режим
        if [ "$1" != "" ] && [ "${1#--}" = "$1" ]; then
            TARGET_DIR="$1"
        fi
        choose_installation_method
        show_success_message
        ;;
esac