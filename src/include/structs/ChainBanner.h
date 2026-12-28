#ifndef CHAIN_BANNER_H
#define CHAIN_BANNER_H

/* the "Chain activating" / "resolving" display (F_08081E50) */
struct ChainBanner
{
    u8 level; /* 0 not shown .. 16 */
    u8 frames;
    u8 unused_2[2];
};
extern struct ChainBanner ChainBanner;

#endif
