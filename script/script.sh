#!/bin/bash

# Core folders
mkdir -p lib/core/di
mkdir -p lib/core/error
mkdir -p lib/core/usecases

# Features - Auth example
mkdir -p lib/features/auth/data
mkdir -p lib/features/auth/domain
mkdir -p lib/features/auth/presentation

# Test folders
mkdir -p test/features/auth/data
mkdir -p test/features/auth/domain
mkdir -p test/features/auth/presentation

# Create main.dart if it doesn't exist
if [ ! -f lib/main.dart ]; then
  touch lib/main.dart
fi

echo "Clean architecture folders created!"
