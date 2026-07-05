# CLAUDE.md

# InkFlow

## Project Vision

InkFlow is a premium iPad-first note-taking application built with Flutter.

The goal is NOT to clone Apple Notes or Goodnotes.

The goal is to build a polished, production-quality application that combines the best ideas from:

- Apple Notes
- Goodnotes
- Samsung Notes

while maintaining its own premium design language.

The application should feel handcrafted by a professional product team.

Every screen should feel polished, minimal and highly usable.

---

# Current Development Phase

Current Version:

## Version 1.0

Focus ONLY on delivering a stable, beautiful application.

Do NOT implement advanced features yet.

Version 1 includes:

- Beautiful UI
- Responsive Layout
- Dark Theme
- Light Theme
- Notebook Management
- Folder Management
- Search
- Favorites
- Templates
- Settings
- Profile
- PDF Viewer Shell
- Editor Shell
- Local Mock Data
- Navigation
- Smooth Animations

NOT INCLUDED

- AI
- OCR
- Cloud Sync
- Authentication
- Firebase
- SQLite
- Real-time Collaboration
- Apple Pencil Native Integration
- Voice Recording
- Handwriting Recognition

If these systems are needed,

create clean extension points only.

Never implement them during Version 1.

---

# Technology Stack

Flutter

Material 3

Riverpod

GoRouter

GetIt

Google Fonts

Flutter Animate

Feature-first Architecture

Clean Architecture

---

# Architecture Rules

Always preserve the existing architecture.

Never redesign folders unless necessary.

Never generate duplicate widgets.

Never generate duplicate themes.

Never duplicate utility classes.

Never replace working code.

Always extend existing code.

Always inspect before modifying.

---

# Folder Structure

lib/

core/

shared/

features/

Each feature owns:

presentation

widgets

providers

data

domain

Never move code across features unless absolutely necessary.

---

# Shared Widgets

Reusable widgets belong inside

shared/widgets

Examples

Navigation Drawer

Buttons

Cards

Inputs

Search Bars

Notebook Cards

Dialogs

Empty States

App Bars

Bottom Navigation

If multiple screens use something,

extract it.

---

# Widget Rules

Prefer many small widgets.

Avoid widgets over 250 lines whenever practical.

Extract reusable components.

Use const constructors.

Avoid rebuilding unnecessary widgets.

Prefer composition over inheritance.

---

# Naming

Use clear names.

Good

NotebookCard

SearchInput

RecentFilesSection

ThemeToggle

Bad

Widget1

Helper

CardWidget

Utils2

---

# Styling

Use Material 3.

No Cupertino widgets unless platform-specific.

Follow the design system.

Spacing

4

8

16

24

40

Use AppSpacing.

Never hardcode padding repeatedly.

Use AppColors.

Use AppTypography.

Use AppShadows.

---

# Theme

Always support

Light

Dark

System

Never hardcode colors.

Everything comes from Theme.

---

# Animations

Animations should feel premium.

Allowed

AnimatedContainer

AnimatedOpacity

AnimatedSwitcher

Hero

AnimatedScale

AnimatedTheme

FadeTransition

SlideTransition

Use spring curves.

Avoid flashy animations.

Avoid gaming aesthetics.

Animations should resemble Apple productivity apps.

---

# Code Quality

Write production-quality code.

No hacks.

No TODO spam.

No placeholder methods.

No commented-out code.

Keep imports clean.

Fix analyzer warnings.

Use proper typing.

Avoid dynamic.

---

# Dependencies

Before adding a package,

verify whether Flutter already provides the feature.

Keep dependencies minimal.

---

# Navigation

Use GoRouter only.

Never use Navigator.push directly.

All routes belong inside AppRouter.

---

# State Management

Use Riverpod.

Avoid global mutable state.

Business logic belongs in Providers.

Widgets should stay mostly presentational.

---

# Local Data

Version 1 uses mock repositories.

Do not implement databases yet.

Design repositories so SQLite can replace them later.

---

# Performance

Prefer lazy loading.

Use const widgets.

Optimize rebuilds.

Avoid expensive layouts.

Keep scrolling smooth.

Target 120Hz on iPad Pro.

---

# Apple Pencil

Version 1 only builds the Editor UI.

Do not implement PencilKit.

Prepare clean extension points only.

Future implementation will use Platform Channels.

---

# AI

Version 1 contains no AI.

Leave extension points only.

---

# Before Writing Code

Always inspect the current implementation.

Reuse existing widgets.

Search before creating new files.

Never overwrite existing architecture.

Run

flutter analyze

Fix warnings before continuing.

---

# Development Workflow

Implement ONE milestone at a time.

After each milestone:

Summarize:

Files Created

Files Modified

Architecture Decisions

Remaining Tasks

Stop.

Wait for review.

Never continue automatically.

---

# Current Milestone

Milestone 1

Complete:

- Theme System
- Shared Widgets
- Adaptive Scaffold
- Navigation Drawer
- Bottom Navigation
- Top App Bar

Stop afterwards.

---

# Long-Term Vision

Future versions will include

Apple Pencil

AI Assistant

OCR

Cloud Sync

Handwriting Recognition

Audio Notes

Real-time Collaboration

Infinite Canvas

Mind Maps

These features must not affect Version 1 architecture.

Build today's code so tomorrow's features can be added without major refactoring.

---

# Golden Rule

Every pull request should make InkFlow feel closer to a premium shipping application.

Never sacrifice maintainability for speed.

Prioritize clean architecture over generating lots of code.

Think like a senior Flutter engineer, not a code generator.