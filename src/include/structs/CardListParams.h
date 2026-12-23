#ifndef CARD_LIST_PARAMS_H
#define CARD_LIST_PARAMS_H

#include "structs/CardListData.h"

/* what the card list screen is opened for (InitEffectDialogue) */
struct CardListParams
{
    u8 unk_0_0:1;
    u16 chosen_count:10; /* cards chosen so far, in DuelState.chosen */
    u16 required_count:10 __attribute__((packed));
    u32 unk_0_21:11;
    struct CardListEntry *unk_4; /* gets the entries of the list (F_08088850) */
    u16 unk_8_0:12;
    u16 unk_8_12:5 __attribute__((packed));
    u32 unk_8_17:15;
    u16 unk_C[16];
    u8 unk_2C_0:1;
    u8 unk_2C_1:7;
    u8 unk_2D[3];
}; /* size 0x30 */

extern struct CardListParams CardListParams;

#endif
