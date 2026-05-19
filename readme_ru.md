# Flutter VS Code Tasks

Коллекция shell-скриптов для автоматизации рутины Flutter-разработки: создание структуры проекта, генерация фич и многое другое.

## Требования

- macOS / Linux
- VS Code
- bash

## Установка

Клонируй репозиторий в домашнюю директорию:

```bash
git clone https://github.com/kalanchik/flutter_vscode_tasks.git ~/flutter_vscode_tasks
```

## Настройка VS Code

Открой VS Code и нажми `CMD + SHIFT + P`, затем выбери **Tasks: Configure Tasks**.

Вставь следующее содержимое в `tasks.json`:

```jsonc
{
    // See https://go.microsoft.com/fwlink/?LinkId=733558
    // for the documentation about the tasks.json format
    "version": "2.0.0",
    "tasks": [
        {
            "label": "Flutter Init Structure",
            "type": "shell",
            "command": "bash ~/flutter_vscode_tasks/init_project.sh",
            "problemMatcher": [],
            "presentation": {
                "echo": true,
                "reveal": "always",
                "panel": "new"
            }
        },
        {
            "label": "Flutter New Feature",
            "type": "shell",
            "command": "bash ~/flutter_vscode_tasks/new_feature.sh",
            "problemMatcher": [],
            "presentation": {
                "echo": true,
                "reveal": "always",
                "panel": "new"
            }
        }
    ]
}
```

## Использование

Открой Flutter-проект в VS Code, нажми `CMD + SHIFT + P` и выбери **Tasks: Run Task**. Выбери нужный таск:

| Таск | Описание |
|---|---|
| **Flutter Init Structure** | Создаёт полную структуру папок для нового Flutter-проекта |
| **Flutter New Feature** | Создаёт папку новой фичи со всеми слоями (data, domain, presentation) |

## Структура проекта

Скрипты генерируют следующую архитектуру:

```
lib/
  core/             # инфраструктура: di, router, constants, network, storage
  shared/           # переиспользуемые виджеты, блоки, утилиты, расширения
  features/
    your_feature/
      data/
        models/
        sources/
        repository/
      domain/
        entity/
        use_case/
        repository/
      presentation/
        bloc/
        view/
        widgets/
```

## Вклад в проект

PR приветствуются. Если у тебя есть полезный скрипт для автоматизации Flutter-разработки — смело добавляй.