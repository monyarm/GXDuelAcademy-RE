#include "global.h"
#include "game/duel.h"
#include "structs/CardListData.h"
#include "structs/Duelist.h"

/* adds a monster to the lists by level: up to 4, 5 and 6, 7 and more */
void F_08085F34(struct CardListHalf *list, u16 location, u16 entry) {
    list->unk_12E8[6][list->unk_12C0[6]++] = entry;
    if ((s16)(u32)LOCATION_CARD(location).level <= 4) list->unk_12E8[1][list->unk_12C0[1]++] = entry;
    else if ((u32)LOCATION_CARD(location).level <= 6) list->unk_12E8[2][list->unk_12C0[2]++] = entry;
    else list->unk_12E8[3][list->unk_12C0[3]++] = entry;
    list->unk_12E8[0][list->unk_12C0[0]++] = entry;
}
