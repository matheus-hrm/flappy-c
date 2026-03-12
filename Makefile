TARGET = flappy_bird
CC = gcc
SRCDIR = src
SRCS = $(SRCDIR)/main.c
OBJS = $(SRCS:.c=.o)
PKG_CONFIG ?= pkg-config

# Fallback flags when pkg-config is unavailable
ALLEGRO_FALLBACK_FLAGS = -lallegro -lallegro_image -lallegro_font -lallegro_audio -lallegro_acodec

# Detect platform
UNAME_S := $(shell uname -s)

HAVE_PKG_CONFIG := $(shell command -v $(PKG_CONFIG) >/dev/null 2>&1 && echo 1 || echo 0)

ifeq ($(UNAME_S), Linux)
  ifeq ($(HAVE_PKG_CONFIG),1)
    ALLEGRO_FLAGS = $(shell $(PKG_CONFIG) --cflags --libs allegro-5 allegro_image-5 allegro_font-5 allegro_audio-5 allegro_acodec-5)
  else
    $(warning pkg-config not found; using fallback Allegro linker flags)
    ALLEGRO_FLAGS = $(ALLEGRO_FALLBACK_FLAGS)
  endif
endif
ifeq ($(UNAME_S), Darwin)
  ifeq ($(HAVE_PKG_CONFIG),1)
    ALLEGRO_FLAGS = $(shell $(PKG_CONFIG) --cflags --libs allegro-5 allegro_image-5 allegro_font-5 allegro_audio-5 allegro_acodec-5)
  else
    $(warning pkg-config not found; using fallback Allegro linker flags)
    ALLEGRO_FLAGS = $(ALLEGRO_FALLBACK_FLAGS)
  endif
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
