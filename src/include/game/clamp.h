#ifndef GAME_CLAMP_H
#define GAME_CLAMP_H

#define MAX(a, b)           ((a) > (b) ? (a) : (b))
#define MIN(a, b)           ((a) < (b) ? (a) : (b))
#define CLAMP(x, low, high) MIN(MAX(x, low), high)

/* a statement that lowers x to limit; the loop is in the original */
#define AT_MOST(x, limit)         \
    do {                          \
        if (x > limit) x = limit; \
    } while (0)

#endif
