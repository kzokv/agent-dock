---
name: linear
description: Read and update Linear issues, projects, and workflow state.
metadata:
  short-description: Manage Linear issues in Codex
---

# Linear

## Overview

This skill provides a structured workflow for managing issues, projects & team workflows in Linear through an existing Codex app connection or a standalone Linear MCP server.

## Prerequisites
- Reuse the Linear plugin configured in the Codex app when available; it does not require a separate CLI MCP login.
- Confirm access to the relevant Linear workspace, teams, and projects through available read-only tools.

## Required Workflow

**Follow these steps in order. Do not skip steps.**

### Step 0: Discover and reuse the existing connection

1. Discover available Linear tools, including deferred tools. Codex app tools may use names such as `mcp__codex_apps__linear_*` or `mcp__codex_apps__linear_mcp_*`; standalone tools may use `mcp__linear__*`. Use the tools and schemas actually exposed in this session rather than assuming a fixed namespace.
2. Use the existing app/plugin connection first. Make the read-only call needed for the task, or a current-user/team lookup when diagnosing access. A successful call establishes access; proceed with the task without asking the user to connect again.
3. Do not infer disconnection from a new session, missing CLI MCP configuration, a disabled standalone server, an empty MCP resource list, or tools that have not yet been discovered. App connections and standalone CLI MCP credentials are separate.
4. Ask the user to reconnect the existing Linear app only if its tool returns an explicit authentication or disconnected-account error. Permission errors, missing entities, invalid arguments, rate limits, and transient network failures need their corresponding remedies, not OAuth setup.
5. If no Linear tools are exposed after discovery, report that this session cannot access the configured connection. Do not claim its credentials expired or ask the user to reinstall/reconnect without authentication evidence. If the user wants standalone CLI access instead, use the optional setup below.

### Optional: Standalone CLI MCP setup

Use this only when the user needs a separate CLI MCP connection and no working app connection serves the task. Do not run it as routine session initialization.

1. Add the standalone Linear MCP if absent:
   - `codex mcp add linear --url https://mcp.linear.app/mcp`
2. Log in with OAuth if that standalone server requires authentication:
   - `codex mcp login linear`

Follow the CLI's actual output for any reload requirement. Do not require a restart after successful app calls or enable legacy feature flags as a prerequisite.

### Step 1
Clarify the user's goal and scope (e.g., issue triage, sprint planning, documentation audit, workload balance). Confirm team/project, priority, labels, cycle, and due dates as needed.

### Step 2
Select the appropriate workflow (see Practical Workflows below) and identify the available Linear tools you will need. Confirm required identifiers (issue ID, project ID, team key) before calling tools.

### Step 3
Execute Linear tool calls in logical batches:
- Read first (list/get/search) to build context.
- Create or update next (issues, projects, labels, comments) with all required fields.
- For bulk operations, explain the grouping logic before applying changes.

### Step 4
Summarize results, call out remaining gaps or blockers, and propose next actions (additional issues, label changes, assignments, or follow-up comments).

## Available Tools

The following names describe common standalone MCP capabilities, not required tool names. Discover the connected plugin's actual tools and read their schemas; for example, an app may expose `SearchEntities`, `RetrieveEntities`, and `GetCurrentUser` instead.

Issue Management: `list_issues`, `get_issue`, `create_issue`, `update_issue`, `list_my_issues`, `list_issue_statuses`, `list_issue_labels`, `create_issue_label`

Project & Team: `list_projects`, `get_project`, `create_project`, `update_project`, `list_teams`, `get_team`, `list_users`

Documentation & Collaboration: `list_documents`, `get_document`, `search_documentation`, `list_comments`, `create_comment`, `list_cycles`

## Practical Workflows

- Sprint Planning: Review open issues for a target team, pick top items by priority, and create a new cycle (e.g., "Q1 Performance Sprint") with assignments.
- Bug Triage: List critical/high-priority bugs, rank by user impact, and move the top items to "In Progress."
- Documentation Audit: Search documentation (e.g., API auth), then open labeled "documentation" issues for gaps or outdated sections with detailed fixes.
- Team Workload Balance: Group active issues by assignee, flag anyone with high load, and suggest or apply redistributions.
- Release Planning: Create a project (e.g., "v2.0 Release") with milestones (feature freeze, beta, docs, launch) and generate issues with estimates.
- Cross-Project Dependencies: Find all "blocked" issues, identify blockers, and create linked issues if missing.
- Automated Status Updates: Find your issues with stale updates and add status comments based on current state/blockers.
- Smart Labeling: Analyze unlabeled issues, suggest/apply labels, and create missing label categories.
- Sprint Retrospectives: Generate a report for the last completed cycle, note completed vs. pushed work, and open discussion issues for patterns.

## Tips for Maximum Productivity

- Batch operations for related changes; consider smart templates for recurring issue structures.
- Use natural queries when possible ("Show me what John is working on this week").
- Leverage context: reference prior issues in new requests.
- Break large updates into smaller batches to avoid rate limits; cache or reuse filters when listing frequently.

## Troubleshooting

- Authentication: Only an explicit authentication or disconnected-account error warrants reconnecting the affected app or logging in to the affected standalone server. Keep the two connection paths separate.
- Tool Calling Errors: Confirm the model supports multiple tool calls, provide all required fields, and split complex requests.
- Missing Data: Verify workspace access, check for archived projects, and confirm correct team selection. Missing results alone do not imply expired credentials.
- Performance: Remember Linear API rate limits; batch bulk operations, use specific filters, or cache frequent queries.
