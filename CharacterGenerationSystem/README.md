# Character Generation System

A weighted random generation system built with Luau.

## Features

- Weighted random selection
- Zone-based character pools
- Spawn limits
- Unique character IDs
- Modular configuration
- Character tracking

## How it works

Each zone contains its own list of characters with configurable weights.

When a character is generated, the system:

- Calculates the total weight of the zone.
- Rolls a random value.
- Selects a character based on its weight.
- Generates a unique ID.
- Tracks the spawned character.

## Note

This code was simplified and adapted for portfolio purposes.

The original version was part of a complete Roblox game and contained additional game logic, balancing, and project-specific content. Some parts were removed or rewritten to make the example cleaner while preserving the core algorithm.