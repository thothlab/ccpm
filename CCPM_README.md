# CCPM - Claude Code Project Management

A complete implementation of CCPM with support for local files, providing flexibility to work with or without GitHub dependencies.

## Overview

The CCPM system provides all project management capabilities supporting both GitHub Issues and local JSON files for data storage. Perfect for:

- Individual development projects
- Offline development
- Organizations that don't use GitHub
- Projects requiring local-only data storage

## Quick Start

### 1. Initialize the System

```bash
/pm:init-local
```

This creates the directory structure and initializes all state files.

### 2. Create Your First Epic

```bash
# Create a Product Requirement Document
/pm:prd-new my-feature

# Convert PRD to epic with tasks
/pm:epic-create-local my-feature
```

### 3. Start Working

```bash
# See what's available
/pm:status-local

# Get next task
/pm:next-task

# Start working on a specific task
/pm:task-start task-20250120120000-abc123
```

### 4. Monitor Progress

```bash
# Overall system status
/pm:status-local

# Agent status and performance
/pm:agents-status

# Synchronize and validate system
/pm:sync-local
```

## Key Features

### 🏠 **Fully Local Operation**
- No external dependencies
- Works completely offline
- All data in local JSON files
- Git-friendly (plain text files)

### 🤖 **Smart Agent Management**
- Automatic agent assignment based on capabilities
- Parallel task execution
- Agent performance tracking
- Workspace isolation

### 📊 **Robust State Management**
- Atomic file operations
- Automatic backups
- Data integrity validation
- Recovery mechanisms

### ⚡ **Intelligent Task Scheduling**
- Priority-based queuing
- Dependency resolution
- Parallel execution detection
- Automatic load balancing

## Architecture

### Directory Structure

```
.claude/
├── projects/
│   ├── epics/              # Epic definitions
│   │   └── *.json         # Epic files
│   ├── tasks/              # Active tasks
│   │   └── *.json         # Task files
│   ├── completed/          # Completed work
│   │   └── epic-name/     # Organized by epic
│   └── archive/            # Archived projects
├── state/                  # System state
│   ├── current.json       # Current project context
│   ├── queue.json         # Task queues by priority
│   ├── agents.json        # Agent status and metrics
│   └── config.json        # System configuration
├── agents/                 # Agent workspaces
│   ├── kotlin-specialist/ # Agent-specific directories
│   ├── general-purpose/
│   └── shared/            # Shared resources
├── logs/                   # Operation logs
│   ├── operations/        # Command execution logs
│   ├── agents/           # Agent activity logs
│   └── sync/             # Synchronization logs
└── backups/               # Automatic state backups
    └── YYYYMMDD_HHMMSS_*/ # Timestamped backups
```

### Data Models

#### Epic Model
```json
{
  "id": "epic-20250120120000-abc123",
  "name": "user-authentication",
  "title": "User Authentication System",
  "description": "Implement secure user authentication...",
  "status": "active",
  "created": "2025-01-20T12:00:00Z",
  "updated": "2025-01-20T12:00:00Z",
  "tasks": ["task-001", "task-002"],
  "metadata": {
    "priority": 1,
    "estimated_effort": "large",
    "tags": ["auth", "security"]
  }
}
```

#### Task Model
```json
{
  "id": "task-20250120120000-def456",
  "epic_id": "epic-20250120120000-abc123",
  "title": "Implement JWT authentication",
  "description": "Create JWT-based authentication system...",
  "status": "pending",
  "priority": 1,
  "parallel": true,
  "assigned_agent": null,
  "dependencies": [],
  "acceptance_criteria": [
    "JWT tokens generated correctly",
    "Token validation implemented",
    "Tests passing"
  ],
  "effort_estimate": "medium",
  "created": "2025-01-20T12:00:00Z",
  "started": null,
  "completed": null,
  "progress_log": [],
  "artifacts": []
}
```

## Command Reference

### Project Management

| Command | Description | Example |
|---------|-------------|---------|
| `/pm:init-local` | Initialize local CCPM system | `/pm:init-local` |
| `/pm:status-local` | Show current project status | `/pm:status-local` |
| `/pm:sync-local` | Synchronize and validate state | `/pm:sync-local` |

### Epic Management

| Command | Description | Example |
|---------|-------------|---------|
| `/pm:epic-create-local <name>` | Create epic from PRD | `/pm:epic-create-local auth-system` |
| `/pm:prd-new <name>` | Create new PRD | `/pm:prd-new auth-system` |
| `/pm:prd-edit <name>` | Edit existing PRD | `/pm:prd-edit auth-system` |

### Task Management

| Command | Description | Example |
|---------|-------------|---------|
| `/pm:next-task` | Get next available task | `/pm:next-task` |
| `/pm:task-start <id>` | Start working on task | `/pm:task-start task-001` |
| `/pm:task-update <id> "msg"` | Update task progress | `/pm:task-update task-001 "Authentication working"` |
| `/pm:task-complete <id>` | Mark task completed | `/pm:task-complete task-001` |

### Agent Management

| Command | Description | Example |
|---------|-------------|---------|
| `/pm:agents-status` | Show agent status | `/pm:agents-status` |
| `/pm:agents-assign <task> <agent>` | Manual assignment | `/pm:agents-assign task-001 kotlin-specialist` |
| `/pm:agents-auto-assign` | Auto-assign pending tasks | `/pm:agents-auto-assign` |

### Backup & Recovery

| Command | Description | Example |
|---------|-------------|---------|
| `/pm:backup-create` | Create manual backup | `/pm:backup-create` |
| `/pm:backup-restore <timestamp>` | Restore from backup | `/pm:backup-restore 20250120_143000` |

## Workflow Examples

### Basic Workflow

```bash
# 1. Initialize system
/pm:init-local

# 2. Create and work on epic
/pm:prd-new user-auth
# Edit the PRD file...
/pm:epic-create-local user-auth

# 3. Start working
/pm:next-task
/pm:task-start task-20250120120000-abc123

# 4. Monitor progress
/pm:status-local
/pm:agents-status
```

### Parallel Development

```bash
# Check available tasks
/pm:status-local

# Auto-assign multiple tasks to different agents
/pm:agents-auto-assign

# Monitor multiple agents working
/pm:agents-status

# Check overall progress
/pm:status-local
```

### Recovery and Maintenance

```bash
# Create backup before major changes
/pm:backup-create

# Synchronize and validate system
/pm:sync-local

# If problems occur, restore from backup
/pm:backup-restore 20250120_143000
```

## Agent Types and Capabilities

### Built-in Agents

- **kotlin-specialist**: Kotlin, multiplatform, coroutines
- **general-purpose**: General development, research, analysis
- **mobile-developer**: React Native, Flutter, mobile platforms
- **api-designer**: REST, GraphQL, API design, OpenAPI

### Agent Selection Logic

1. **Capability Matching**: Agents are selected based on task content matching their capabilities
2. **Availability**: Only idle agents are considered
3. **Performance History**: Agents with higher success rates are preferred
4. **Load Balancing**: Work is distributed evenly when possible

## Configuration

### System Configuration (`.claude/state/config.json`)

```json
{
  "project_name": "My Project",
  "max_parallel_tasks": 3,
  "auto_backup_interval": "1h",
  "default_priority": "medium",
  "agent_assignment": {
    "strategy": "capability_match",
    "allow_manual_override": true,
    "prefer_idle_agents": true
  },
  "task_management": {
    "auto_dependency_resolution": true,
    "parallel_execution_enabled": true,
    "max_task_duration": "4h"
  }
}
```

## Best Practices

### 1. Regular Synchronization
Run `/pm:sync-local` periodically to maintain data integrity:
```bash
# Good practice: sync before starting work
/pm:sync-local
/pm:next-task
```

### 2. Meaningful Task Decomposition
- Create specific, actionable tasks
- Include clear acceptance criteria
- Set realistic effort estimates
- Define dependencies clearly

### 3. Monitor Agent Performance
```bash
# Check agent efficiency regularly
/pm:agents-status

# Reassign if needed
/pm:agents-assign task-123 better-suited-agent
```

### 4. Backup Strategy
- Automatic backups are created before major operations
- Create manual backups before experimenting:
```bash
/pm:backup-create experimental-changes
```

### 5. Task Priority Management
- Use priority levels effectively (1=high, 2=medium, 3=low)
- Mark tasks as parallel when they can run simultaneously
- Update dependencies as they become clear

## Troubleshooting

### Common Issues

#### "CCPM not initialized"
```bash
# Solution: Initialize the system
/pm:init-local
```

#### "No idle agents available"
```bash
# Check agent status
/pm:agents-status

# Wait for agents to complete or sync system
/pm:sync-local
```

#### "Task dependencies not met"
```bash
# Check task details
/pm:task-details task-123

# Complete dependencies first or remove them
/pm:task-edit task-123
```

#### JSON file corruption
```bash
# Restore from recent backup
/pm:backup-restore YYYYMMDD_HHMMSS

# Or re-sync system
/pm:sync-local
```

### Recovery Procedures

1. **Check recent backups**: `ls .claude/backups/`
2. **Restore if needed**: `/pm:backup-restore <timestamp>`
3. **Sync system**: `/pm:sync-local`
4. **Validate status**: `/pm:status-local`

## Migration from GitHub CCPM

If you have an existing GitHub-based CCPM project:

1. **Export existing data** (manual process - copy epic/task information)
2. **Initialize local system**: `/pm:init-local`
3. **Recreate epics**: `/pm:epic-create-local <name>` for each epic
4. **Import task details** (edit JSON files directly if needed)
5. **Sync and validate**: `/pm:sync-local`

## Performance Tips

- **File System**: Use SSD storage for better performance
- **Backup Management**: Clean old backups periodically
- **Log Rotation**: Archive old logs to keep system responsive
- **Agent Workspaces**: Clean agent workspaces when not needed

## Security Considerations

- All data stored in plain text JSON files
- Sensitive information should be encrypted separately
- Git repositories should use .gitignore for temporary files
- Agent workspaces may contain sensitive code - secure accordingly

## Contributing

To extend Local CCPM:

1. **Add new commands**: Create `.md` files in `.claude/commands/pm/`
2. **Extend data models**: Update JSON schemas and validation
3. **Add agent types**: Extend `.claude/state/agents.json`
4. **Improve utilities**: Modify `.claude/scripts/pm/ccpm-utils.sh`

## Support

For issues or questions:
- Check this documentation first
- Review logs in `.claude/logs/`
- Create backups before making changes
- Use `/pm:sync-local` to fix common issues

---

**Local CCPM Version**: 1.0.0
**Compatible with**: Claude Code CLI
**License**: Same as original CCPM