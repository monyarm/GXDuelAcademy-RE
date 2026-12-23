#ifndef CARD_LIST_PARAMS_H
#define CARD_LIST_PARAMS_H

#include "structs/CardListData.h"

/* what the card list screen is opened for (InitEffectDialogue); fields unk_<offset>[_<bit>] until named */
struct CardListParams
{
    u8 unk_0_0:1;
    u16 chosen_count:10;   /* cards chosen so far, in DuelState.chosen */
    u32 required_count:10; /* how many InitEffectDialogue asks for */
    u32 unk_0_21:11;
    struct CardListEntry *unk_4; /* gets the entries of the list (F_08088850) */
    u32 unk_8_0:12;
    u32 unk_8_12:5;
    u32 unk_8_17:15;
    u16 unk_C[16]; /* indexed (_F_080888C0, _F_0808897C) */
    u8 unk_2C_0:1;
    u8 unk_2C_1:7;
    u8 unk_2D[3];
}; /* size 0x30 */

extern struct CardListParams CardListParams;

#endif
