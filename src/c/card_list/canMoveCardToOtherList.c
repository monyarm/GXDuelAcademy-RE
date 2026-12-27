#include "global.h"
#include "game/card.h"
#include "structs/CardListData.h"
#include "structs/SaveData.h"

u16 GetCardLocationInList(u32 list, u32 card);
u16 CountSameNameCards(u32 card);
u16 GetNthSameNameCard(u32 card, u32 n);

/* one more copy of a card, to the list `to`; a deck holds 99 cards with the Fusion Monsters, the side deck 15 */
s32 CanMoveCardToOtherList(u16 to, u16 side, u16 card) {
    u16 copies, total, names;
    s32 i;

    if (!GetCardLocationInList(OTHER_LIST_OF(to), card)) return 0;
    switch (CardListData.screen) {
        case LIST_SCREEN_DECK_EDITOR:
            if (to != 1) break;
            copies = GetCardLocationInList(1, card);
            total = GetCardLocationInList(0, card);
            names = CountSameNameCards(card);
            if (total <= copies) return 0;
            for (i = 0; i < names; i++) copies += GetCardLocationInList(1, GetNthSameNameCard(card, i));
            if (copies > 2) return 0;
            if (IsFusionMonster(card)) {
                if (CardListData.main_count + CardListData.fusion_count >= DECK_MAX_CARDS) return 0;
                return 1;
            }
            if (CardListData.main_count + CardListData.fusion_count >= DECK_MAX_CARDS) return 0;
            if (side && CardListData.side_count >= SIDE_DECK_MAX_CARDS) return 0;
            break;
        case LIST_SCREEN_SIDE_DECK_EDITOR:
            if (IsFusionMonster(card)) return 0;
            break;
    }
    return 1;
}
