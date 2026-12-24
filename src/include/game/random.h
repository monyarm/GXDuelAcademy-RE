#ifndef GAME_RANDOM_H
#define GAME_RANDOM_H

/* the step of MSVC's rand() */
#define RAND_MULTIPLIER 0x343FD
#define RAND_INCREMENT  0x269EC3

s32 Mod(s32 a, s32 b);
s32 Random(void);

/* one of 0 .. n - 1 */
#define RANDOM(n) Mod(Random() & 0xFFFF, n)

#endif
