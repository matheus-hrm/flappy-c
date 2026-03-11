# Flappy Bird in C

A Flappy Bird clone written in C using the [Allegro 5](https://liballeg.org/) game library, created as a final project for an Introduction to Programming course.

## Features

- Bird that flaps and falls with gravity
- Randomly generated pipe obstacles
- Falling box obstacles
- Score tracking with persistent high score
- Sound effects for flapping, scoring, and collisions
- Game over and restart flow

## Folder Structure

```
flappy-c/
├── src/              # C source and header files
│   ├── main.c
│   └── header.h
├── assets/
│   ├── audio/        # Sound effects (.wav)
│   └── image/        # Sprites and backgrounds (.png)
├── highscore.txt     # Persistent high score
├── Makefile
├── LICENSE
└── README.md
```

## Prerequisites: Installing Allegro 5

### Linux (Debian/Ubuntu)

```bash
sudo apt-get update
sudo apt-get install liballegro5-dev liballegro-image5-dev \
    liballegro-font5-dev liballegro-audio5-dev liballegro-acodec5-dev
```

### macOS (Homebrew)

```bash
brew install allegro
```

### Windows (MinGW / MSYS2)

1. Download the Allegro 5 prebuilt binaries for MinGW from [https://liballeg.org/download.html](https://liballeg.org/download.html)
2. Extract the archive to a directory, e.g. `C:\allegro`
3. When building, pass the `ALLEGRO_DIR` variable to `make` (see the Build section below)

## Building

Clone the repository and run `make` from the project root:

```bash
git clone https://github.com/matheus-hrm/flappy-c.git
cd flappy-c
make
```

On **Windows (MinGW)**, specify the path to your Allegro installation:

```bash
make ALLEGRO_DIR=C:/allegro
```

The compiled binary will be named `flappy_bird` (or `flappy_bird.exe` on Windows).

## Running

Run the binary from the project root so that the `assets/` folder and `highscore.txt` are found correctly:

```bash
./flappy_bird
```

## Controls

| Key | Action |
|-----|--------|
| `Space` | Flap / Jump |
| `ESC` | Quit the game |
| `Space` (game over screen) | Restart |

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Preview

https://user-images.githubusercontent.com/49960367/231794639-7310b0e5-6e2c-4df5-9de0-3ee357408af7.mp4

