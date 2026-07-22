# Upgrade System

A modular Roblox upgrade framework responsible for handling player progression.

## Features

- Configurable upgrade types
- Dynamic pricing system
- Level caps
- Upgrade validation
- Client-server communication through RemoteFunctions

## Included Upgrades

- Strength
- Speed
- Backpack Capacity

## Architecture

UpgradeConfig:
Stores upgrade values, prices and limits.

UpgradeManager:
Handles upgrade logic and validation.

UpgradeService:
Handles communication between the client and server.

## Note

The original system was integrated with the game's DataManager, economy and UI.

This version was simplified and refactored for portfolio purposes.