TARGET = flappy_bird
CC = gcc
SRCDIR = src
SRCS = $(SRCDIR)/main.c
OBJS = $(SRCS:.c=.o)

# Detect platform
UNAME_S := $(shell uname -s)

ifeq ($(UNAME_S), Linux)
    ALLEGRO_FLAGS = $(shell pkg-config --cflags --libs allegro-5 allegro_image-5 allegro_font-5 allegro_audio-5 allegro_acodec-5)
endif
ifeq ($(UNAME_S), Darwin)
    ALLEGRO_FLAGS = $(shell pkg-config --cflags --libs allegro-5 allegro_image-5 allegro_font-5 allegro_audio-5 allegro_acodec-5)
endif

# Windows (MinGW): set ALLEGRO_DIR to your Allegro installation path
# e.g. make ALLEGRO_DIR=C:/allegro
ifdef ALLEGRO_DIR
    ALLEGRO_FLAGS = -I $(ALLEGRO_DIR)/include -L $(ALLEGRO_DIR)/lib -lallegro_monolith
endif

CFLAGS = -Wall -I $(SRCDIR)

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CC) $(OBJS) $(ALLEGRO_FLAGS) -o $(TARGET)

$(SRCDIR)/%.o: $(SRCDIR)/%.c
	$(CC) $(CFLAGS) $(ALLEGRO_FLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)

.PHONY: all clean
