#ifndef CARD_LIST_PARAMS_H
#define CARD_LIST_PARAMS_H

#include "structs/CardListData.h"

/* what the card list screen is opened for (InitCardListScreen) */
struct CardListParams
{
    u8 marks_changed:1;
    u16 chosen_count:10; /* cards chosen so far, in DuelState.chosen */
    u16 required_count:10 __attribute__((packed));
    u32 unk_0_21:11;
    struct CardListEntry *chosen_entries;
    u16 unk_8_0:12;
    u16 unk_8_12:5 __attribute__((packed));
    u32 unk_8_17:15;
    u16 unk_C[16];
    u8 unk_2C_0:1;
    u8 unk_2C_1:7;
    u8 unk_2D[3];
};
ASSERT_SIZE(CardListParams, 0x30);

extern struct CardListParams CardListParams;

#endif
