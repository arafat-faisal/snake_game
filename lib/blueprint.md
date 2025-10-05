# Snake Game Blueprint

## Overview

A classic Snake game implemented in Flutter, with a retro-inspired design. The player controls a snake that grows by eating food, and the game ends if the snake hits a wall or itself.

## Style and Design

- **Theme:** Retro gaming aesthetic with a dark background, pixelated fonts, and vibrant colors.
- **Font:** `PressStart2P` from `google_fonts`.
- **Colors:**
  - Background: `#1C1C1C` (dark gray)
  - Snake: `#7CFC00` (lawn green)
  - Food: `#FF4500` (orange-red)
  - Obstacles: `#8B4513` (saddle brown)
  - Power-ups: `#00FFFF` (aqua)
- **UI Components:**
  - `CustomAppBar`: A transparent app bar with a centered title.
  - `CustomButton`: An `InkWell` with a border and a retro font.
  - `Cell`: A `Container` that represents each cell in the game grid.

## Features

- **Game Logic:**
  - The snake moves in four directions (up, down, left, right).
  - The snake grows when it eats food.
  - The game ends if the snake hits a wall or itself.
  - The player's score increases with each piece of food eaten.
- **Game Board:**
  - A 20x20 grid.
  - The snake, food, obstacles, and power-ups are displayed on the grid.
- **Screens:**
  - `HomeScreen`: The main menu with a "Start Game" button and a high score display.
  - `GameScreen`: The screen where the game is played.

## Future Enhancements

- [ ] High score persistence using `shared_preferences`.
- [ ] Different difficulty levels.
- [ ] More power-ups with different effects.
- [ ] Sound effects and music.
- [ ] Custom Skin Selection (Head, body, tail, turning_body)
- [ ] snake body seamlesly connected to each other 
- [ ] smooth snake movement no glitter feeling