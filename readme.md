# Flutter VS Code Tasks

A collection of shell scripts for automating routine Flutter development tasks: project scaffolding, feature generation, and more to come.

## Requirements

- macOS / Linux
- VS Code
- bash

## Installation

Clone the repository into your home directory:

```bash
git clone https://github.com/kalanchik/flutter_vscode_tasks.git ~/flutter_vscode_tasks
```

## VS Code Setup

Open VS Code and press `CMD + SHIFT + P`, then select **Tasks: Configure Tasks**.

Paste the following into your `tasks.json`:

```json
{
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

## Usage

Open your Flutter project in VS Code, then press `CMD + SHIFT + P` and select **Tasks: Run Task**. Choose the task you need:

| Task | Description |
|---|---|
| **Flutter Init Structure** | Scaffolds the full folder structure for a new Flutter project |
| **Flutter New Feature** | Creates a new feature folder with all layers (data, domain, presentation) |

## Project Structure

The scripts generate the following architecture:

```
lib/
  core/             # infrastructure: di, router, constants, network, storage
  shared/           # reusable widgets, blocs, utils, extensions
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

## Contributing

PRs are welcome. If you have a useful Flutter automation script — feel free to add it.