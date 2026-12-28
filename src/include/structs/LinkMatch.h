#ifndef LINK_MATCH_H
#define LINK_MATCH_H

#include "structs/SysState.h"

/* a match of one or three link duels */
struct LinkMatch
{
    enum DuelResult results[3];
    u8 duel_count:2; /* played so far */
    u8 match_length:2;
    u8 time_limit:2; /* 0 for none */
    u8 unused_6_6:2;
    u8 unused_7;
};
ASSERT_SIZE(LinkMatch, 8);

extern struct LinkMatch LinkMatch;

#endif
