# CCPM v2 - Расширенная система управления проектами

## Обзор проекта

Создан расширенный CCPM (Claude Code Project Management) на основе оригинального репозитория [automazeio/ccpm](https://github.com/automazeio/ccpm) с интеграцией агентов для мультиплатформенной разработки и поддержкой широкого спектра технологий.

## Ключевые улучшения

### 1. Расширенная коллекция агентов (22 специализированных агента)

#### Мультиплатформенная разработка (CMP/KMP)
- **kotlin-specialist**: Эксперт по Kotlin, корутинам и Kotlin Multiplatform
- **compose-multiplatform-expert**: Специалист по декларативному UI на всех платформах
- **compose-multiplatform-orchestrator**: Автономный оркестратор с зависимостями агентов
- **android-expert**: Android разработка, Jetpack Compose, оптимизация
- **ios-expert**: iOS, Swift, SwiftUI, Objective-C
- **mobile-developer**: Кросс-платформенная мобильная разработка

#### Backend технологии
- **java-expert**: Enterprise Java, JVM оптимизация, современные возможности
- **spring-boot-expert**: Spring Boot, микросервисы, Spring ecosystem
- **ktor-expert**: Асинхронные веб-приложения, корутины, multiplatform
- **nodejs-expert**: Server-side JavaScript/TypeScript, Express.js, async patterns
- **dotnet-expert**: .NET, C#, ASP.NET Core, Entity Framework, Azure

#### Архитектура и инфраструктура
- **project-architect**: Системная архитектура, технологический стек
- **api-designer**: RESTful API, GraphQL, OpenAPI
- **gradle-expert**: Сборка проектов, Kotlin DSL, multiplatform
- **devops-engineer**: CI/CD, контейнеризация, мониторинг
- **sqldelight-expert**: Типобезопасные SQL операции

#### Качество и производительность
- **performance-engineer**: Оптимизация производительности, профилирование
- **test-automator**: Автоматизация тестирования, CI/CD интеграция
- **code-reviewer**: Качество кода, безопасность, статический анализ
- **spec-orchestrator**: Координация проектов, планирование workflow

### 2. Интеллектуальная система оркестрации

#### Зависимости агентов
- Каждый агент имеет определенные зависимости от других агентов
- Система автоматически разрешает зависимости при назначении задач
- Поддержка fallback стратегий при недоступности агентов

#### Условная активация
- Агенты активируются на основе типа проекта и требований
- Автоматическое определение необходимых агентов
- Оптимизация ресурсов через условную загрузку

### 3. Шаблоны проектов

#### Simple Mobile App
- Основные агенты: project-architect, kotlin-specialist, compose-multiplatform-expert
- Условные: android-expert, ios-expert

#### Enterprise Application
- Полный набор агентов включая sqldelight-expert, api-designer, test-automator
- Производительность и качество кода

#### Cross-Platform Framework
- Специализация на библиотеках и фреймворках
- Поддержка публикации и развертывания

### 4. Гибкая система управления

#### Полная автономность (опционально)
- Может работать без GitHub/внешних зависимостей
- Поддержка как GitHub Issues, так и JSON-based хранения
- Автоматические резервные копии

#### Расширенные возможности
- Параллельное выполнение задач
- Интеллектуальное планирование
- Метрики производительности агентов
- Подробное логирование

## Техническая реализация

### Структура проекта
```
.claude/
├── agents/                     # 22 специализированных агента
│   ├── kotlin-specialist.md
│   ├── compose-multiplatform-expert.md
│   ├── java-expert.md
│   ├── spring-boot-expert.md
│   ├── ktor-expert.md
│   ├── nodejs-expert.md
│   ├── dotnet-expert.md
│   └── ... (остальные агенты)
├── state/
│   ├── agents.json            # Конфигурация всех агентов
│   ├── current.json           # Текущий контекст
│   ├── queue.json             # Очередь задач
│   └── config.json            # Системная конфигурация
├── projects/                  # Локальные проекты и задачи
├── logs/                      # Детальное логирование
└── backups/                   # Автоматические резервные копии
```

### Источники агентов
1. **Оригинальные CMP агенты**: Из `/Users/srsalak2/Documents/Projects/CLAUDE/cmp-agents`
2. **Внешние репозитории**:
   - [VoltAgent/awesome-claude-code-subagents](https://github.com/VoltAgent/awesome-claude-code-subagents)
   - [0xfurai/claude-code-subagents](https://github.com/0xfurai/claude-code-subagents)
3. **Новые специализированные агенты**: Созданы специально для backend технологий

## Результат

### Готовая система включает:
✅ Полную копию оригинального CCPM с локальными файлами
✅ 22 специализированных агента для различных технологий
✅ Интеграцию всех CMP агентов из заготовок
✅ Новых агентов для Java, Spring Boot, Ktor, Node.js, .NET
✅ Обновленную конфигурацию системы
✅ Рабочие каталоги для всех агентов
✅ Обновленную документацию

### Технологическое покрытие:
- **Мультиплатформенная разработка**: Kotlin Multiplatform, Compose Multiplatform
- **Mobile**: Android (Java/Kotlin), iOS (Swift), React Native, Flutter
- **Backend**: Java/Spring Boot, Kotlin/Ktor, Node.js/TypeScript, .NET/C#
- **Архитектура**: API Design, DevOps, Performance, Testing
- **Качество**: Code Review, Static Analysis, Security

## Использование

### Автоматическая установка:
```bash
# Linux/macOS
curl -sSL https://raw.githubusercontent.com/thothlab/ccpm/main/install.sh | bash

# Windows
curl -sSL https://raw.githubusercontent.com/thothlab/ccpm/main/install.bat -o install.bat && install.bat
```

### Работа с системой:
1. **Инициализируйте**: `/pm:init-local`
2. **Создавайте проекты**: `/pm:prd-new` → `/pm:epic-create-local`
3. **Работайте с задачами**: `/pm:next-task` → `/pm:task-start`
4. **Мониторинг**: `/pm:status-local` и `/pm:agents-status`

Система готова для управления индивидуальными проектами любой сложности с поддержкой современного стека технологий для мультиплатформенной разработки.