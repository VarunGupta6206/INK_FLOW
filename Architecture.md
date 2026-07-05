# InkFlow Architecture

Version: 1.0

Last Updated: July 2026

---

# Overview

InkFlow is a premium cross-platform note-taking application built with Flutter.

Primary Platform:

- iPadOS

Secondary Platforms:

- iOS
- Android Tablets
- macOS
- Windows
- Web

The application follows a clean, scalable architecture inspired by modern Flutter best practices.

Primary goals:

- Premium user experience
- Excellent maintainability
- Modular architecture
- Reusable components
- High performance
- Easy future expansion

---

# Design Philosophy

InkFlow is not a clone.

The UI takes inspiration from:

• Apple Notes
• Goodnotes
• Samsung Notes

while creating its own identity.

The application should feel:

- Elegant
- Minimal
- Human designed
- Premium
- Calm
- Fast

Avoid:

- AI generated layouts
- Visual clutter
- Gaming aesthetics
- Excessive gradients
- Overuse of glassmorphism

---

# Core Principles

1. Reusability
2. Simplicity
3. Performance
4. Scalability
5. Readability
6. Consistency

Every feature should be reusable.

Never duplicate UI.

Never duplicate business logic.

---

# Project Structure

```

lib/

├── app/

├── core/

├── shared/

├── features/

├── services/

├── main.dart

```

---

# app/

Contains:

- App widget
- App configuration
- Theme initialization
- Router initialization

Nothing else.

---

# core/

Contains project-wide functionality.

```

core/

constants/

di/

extensions/

router/

theme/

utils/

animations/

platform/

storage/

```

Nothing inside core depends on features.

Features depend on core.

Never the opposite.

---

# shared/

Contains reusable UI.

```

shared/

widgets/

buttons/

cards/

dialogs/

forms/

navigation/

animations/

layouts/

```

Rule:

If two screens use it,

it belongs here.

---

# features/

Every feature owns itself.

```

features/

home/

editor/

notebooks/

search/

favorites/

settings/

templates/

profile/

archive/

trash/

pdf/

theme/

```

Every feature contains:

```

feature/

presentation/

widgets/

providers/

data/

domain/

```

No feature should access another feature directly.

Shared code belongs in shared/.

---

# Navigation

Navigation uses:

GoRouter

Only.

Never use Navigator.push directly.

Routes are defined inside:

core/router

Every screen has one route.

---

# State Management

State management:

Riverpod

Business logic lives inside Providers.

Widgets should be mostly UI.

Avoid putting logic inside build().

---

# Dependency Injection

Use:

GetIt

All services are registered in:

core/di

Never instantiate repositories inside widgets.

---

# Theme System

Theme is centralized.

Files:

AppTheme

AppColors

AppTypography

AppSpacing

AppShadows

Never hardcode colors.

Never hardcode fonts.

Never hardcode spacing repeatedly.

---

# Responsive Design

InkFlow is iPad-first.

Breakpoints:

Mobile

Tablet

Desktop

Every screen must support:

Portrait

Landscape

Split View

Resizable windows

---

# Screen Layout

Typical screen:

```

Scaffold

↓

Adaptive Scaffold

↓

Navigation

↓

Content

↓

Widgets

```

Widgets should never know navigation logic.

---

# Shared Components

Examples:

NotebookCard

SearchInput

ThemeToggle

SectionHeader

GhostContainer

BottomNavigation

TopAppBar

NavigationDrawer

Reusable first.

Specific later.

---

# Animation System

Animations belong in:

core/animations

Use:

AnimatedContainer

AnimatedScale

AnimatedOpacity

Hero

FadeTransition

SlideTransition

AnimatedTheme

No flashy animations.

Every animation should have purpose.

---

# Performance

Always:

Use const.

Avoid rebuilding widgets.

Lazy load lists.

Use Builder when needed.

Split large widgets.

Prefer composition.

Target:

120 FPS

---

# Data Layer

Version 1

Mock repositories only.

Architecture should allow replacing them with:

SQLite

Hive

Cloud

without changing UI.

Repository pattern:

```

UI

↓

Provider

↓

Repository

↓

Data Source

```

---

# Editor

Version 1

Editor is UI only.

Contains:

Toolbar

Canvas placeholder

Color picker

Tool picker

Floating controls

Future:

PencilKit

Platform Channels

Undo Engine

Layers

Selection

Export

---

# PDF

Version 1

Viewer shell.

Annotation UI.

Future:

Full annotation engine.

---

# AI

Version 1

No AI.

Architecture only.

Future:

Summaries

OCR

Translation

Handwriting recognition

Voice transcription

Smart search

---

# Cloud

Future module.

No Firebase now.

No Supabase now.

Prepare extension points only.

---

# Error Handling

Never silently fail.

Show meaningful messages.

Catch exceptions.

Log unexpected errors.

---

# Logging

Use debugPrint during development.

No random print statements.

---

# Naming

Good:

NotebookCard

ThemeManager

RecentFilesSection

Bad:

Helper

Util2

Widget1

Stuff

---

# Widget Guidelines

Prefer:

Many small widgets.

Avoid widgets over 250 lines.

Extract reusable components.

Composition over inheritance.

---

# Folder Ownership

Only one feature owns its code.

Shared code belongs in shared.

Never copy widgets.

Never duplicate providers.

---

# Coding Standards

Use:

final

const

required

Equatable

Freezed

Strong typing

Avoid:

dynamic

late unless required

global variables

magic numbers

---

# Git Workflow

main

↓

feature/theme

feature/home

feature/editor

feature/search

Merge only after review.

---

# Milestones

Version 1

Foundation

↓

Navigation

↓

Home

↓

Notebook Dashboard

↓

Search

↓

Settings

↓

Editor Shell

↓

Templates

↓

PDF Shell

↓

Polish

Only after Version 1 ships:

Apple Pencil

AI

Cloud

Collaboration

OCR

---

# Future Architecture

Future modules:

services/

ai/

sync/

ocr/

audio/

handwriting/

export/

analytics/

platform/

These should integrate without changing existing features.

---

# Definition of Done

Every feature is considered complete only when:

✓ Responsive

✓ Uses theme

✓ No analyzer warnings

✓ No duplicated code

✓ Accessible

✓ Reusable

✓ Properly animated

✓ Clean architecture maintained

---

# Final Principle

InkFlow should always feel like software built by a professional product team.

Whenever multiple implementation choices exist,

choose the one that improves:

- maintainability
- readability
- scalability
- user experience

over the one that simply produces more code.