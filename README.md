# CCPM - Claude Code Project Management

Полная система управления проектами для Claude Code с поддержкой локальных файлов.

## 🚀 Быстрый старт

### Вариант 1: Автоматическая установка

#### Linux/macOS:
```bash
# Интерактивный режим
curl -sSL https://raw.githubusercontent.com/thothlab/ccpm/main/install.sh | bash

# Или прямая установка с GitHub
curl -sSL https://raw.githubusercontent.com/thothlab/ccpm/main/install.sh | bash -s -- --github
```

#### Windows (PowerShell):
```powershell
# Скачать и запустить интерактивную установку
curl -sSL https://raw.githubusercontent.com/thothlab/ccpm/main/install.bat -o install.bat && install.bat

# Или прямая установка с GitHub
curl -sSL https://raw.githubusercontent.com/thothlab/ccpm/main/install.bat -o install.bat && install.bat --github
```

### Вариант 2: Локальная установка

Если у вас есть локальная копия CCPM:

```bash
# Linux/macOS
./install.sh --local /path/to/your/project/

# Windows
install.bat --local C:\path\to\your\project\
```

### Следующие шаги

После установки любым способом:

```bash
# 1. Инициализация системы
/pm:init-local

# 2. Создание первого проекта
/pm:prd-new my-feature
# Отредактируйте файл .claude/prds/my-feature.md
/pm:epic-create-local my-feature
```

#### Начните работу
```bash
/pm:next-task           # Найти следующую задачу
/pm:task-start <id>     # Начать работу над задачей
/pm:status-local        # Проверить статус
```

#### Быстрый старт для багфиксов
```bash
# Быстрый способ - все в одной команде
/pm:bugfix-start my-bug     # PRD + epic + анализ

# Или поэтапно
/pm:prd-bugfix my-bug       # Только PRD + epic
/pm:next-task               # Начать анализ
```

## 📋 Основные команды

| Команда | Описание |
|---------|----------|
| `/pm:init-local` | Инициализация системы |
| `/pm:status-local` | Текущий статус проекта |
| `/pm:help-local` | Полная справка |
| `/pm:next-task` | Следующая доступная задача |
| `/pm:task-start <id>` | Начать задачу |
| `/pm:agents-status` | Статус агентов |
| `/pm:backup-create` | Создать резервную копию |

### 🐛 Команды для багфиксов

| Команда | Описание |
|---------|----------|
| `/pm:prd-bugfix <имя>` | Создать PRD и epic для багфикса |
| `/pm:bugfix-start <имя>` | Быстрый старт: PRD + epic + анализ |

## 🏗️ Что включено

- **Полное управление проектами** без GitHub
- **Расширенная коллекция агентов** для различных технологий
- **Автоматическое назначение агентов** на задачи
- **Система приоритетов** и зависимостей
- **Автоматические резервные копии**
- **Параллельное выполнение** задач
- **Подробная отчетность**

## 🤖 Доступные агенты

### Мультиплатформенная разработка
- **kotlin-specialist**: Эксперт по Kotlin, корутинам и KMP
- **compose-multiplatform-expert**: Специалист по Compose Multiplatform UI
- **compose-multiplatform-orchestrator**: Автономный оркестратор для CMP проектов
- **android-expert**: Эксперт по Android разработке
- **ios-expert**: Специалист по iOS и Swift разработке
- **mobile-developer**: Кросс-платформенная мобильная разработка

### Backend разработка
- **java-expert**: Эксперт по Java enterprise приложениям
- **spring-boot-expert**: Специалист по Spring Boot и микросервисам
- **ktor-expert**: Асинхронные веб-приложения на Ktor
- **nodejs-expert**: Server-side JavaScript/TypeScript разработка
- **dotnet-expert**: .NET, C#, ASP.NET Core разработка

### Архитектура и инфраструктура
- **project-architect**: Системный архитектор проектов
- **api-designer**: Дизайн RESTful API и GraphQL
- **gradle-expert**: Экспер по Gradle и сборке проектов
- **devops-engineer**: DevOps, контейнеризация и развертывание
- **sqldelight-expert**: Типобезопасные SQL операции

### Качество и тестирование
- **performance-engineer**: Оптимизация производительности
- **test-automator**: Автоматизация тестирования
- **code-reviewer**: Анализ качества кода и безопасности
- **spec-orchestrator**: Координация проектов и планирование

### Работа с багами
- **bug-analyzer**: Анализ и диагностика багов
- **bug-fixer**: Быстрое исправление критических багов

## 📁 Структура файлов

После инициализации создается:
```
.claude/
├── projects/           # Эпики и задачи
├── state/             # Состояние системы
├── agents/            # Рабочие области агентов
├── logs/              # Логи операций
├── backups/           # Резервные копии
└── commands/pm/       # Команды управления
```

## 🔧 Режимы работы

- **Локальный режим** (по умолчанию): `/pm:mode-local`
- **GitHub режим**: `/pm:mode-github` (требует настройки gh CLI)

## 📖 Документация

- Полная документация: `CCPM_README.md`
- Справка по командам: `/pm:help-local`
- Статус системы: `/pm:status-local`

---

**Версия:** 1.0.0 | **Лицензия:** MIT | **Совместимость:** Claude Code CLI