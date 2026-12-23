#ifndef GAME_CARD_LIST_H
#define GAME_CARD_LIST_H

#include "global.h"

/* the order of entries a and b of a list: negative, 0 or positive */
typedef s32 (*CompareCardListEntries)(u16 list, s32 a, s32 b);

extern const CompareCardListEntries card_list_sorts[];

#endif
