#include "global.h"
#include "game/random.h"

/* a step of rand() for a seed the caller keeps */
u32 RandomFromSeed(u32 seed) {
    u32 next = RAND_MULTIPLIER;
    u32 increment;

    next = seed * next;
    increment = RAND_INCREMENT;
    next += increment;
    increment <<= 16;
    next >>= 16;
    return next | increment;
}
