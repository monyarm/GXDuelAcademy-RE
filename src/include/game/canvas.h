#ifndef GAME_CANVAS_H
#define GAME_CANVAS_H

/* repeats a color in all four pixels of a halfword of 4-bit tiles */
#define FILL_4BPP(color)     \
    (color) &= 15;           \
    (color) |= (color) << 4; \
    (color) |= (color) << 8

/* puts four pixels of the text canvas on a halfword of 4-bit tiles; color 0 leaves what was there */
#define PUT_CANVAS_PIXELS(out, pixels) \
    if ((pixels)[0]) {                 \
        *(out) &= 0xFFF0;              \
        *(out) |= (pixels)[0];         \
    }                                  \
    if ((pixels)[1]) {                 \
        *(out) &= 0xFF0F;              \
        *(out) |= (pixels)[1] << 4;    \
    }                                  \
    if ((pixels)[2]) {                 \
        *(out) &= 0xF0FF;              \
        *(out) |= (pixels)[2] << 8;    \
    }                                  \
    if ((pixels)[3]) {                 \
        *(out) &= 0x0FFF;              \
        *(out) |= (pixels)[3] << 12;   \
    }

#endif
