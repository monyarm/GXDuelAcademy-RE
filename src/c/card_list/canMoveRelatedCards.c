#include "global.h"
#include "game/card.h"
#include "game/card_list.h"
#include "structs/CardListData.h"

u16 GetCardLocationInList(u16 list, u32 card);
u16 CountSameNameCards(u32 card);
u16 GetNthSameNameCard(u32 card, u32 n);
void ShowCardListMessage(enum CardListMessage message);

/* all of them, or the reason is shown */
s32 CanMoveRelatedCards(u16 to, u16 side, u16 count, struct CardListEntry *entries) {
    u16 others, fusions;
    u16 there, copies, card, names;
    s32 i, j;

    others = fusions = 0;
    for (i = 0; i < count; i++) {
        card = entries[i].card;
        if (IsFusionMonster(card)) fusions += entries[i].location;
        else others += entries[i].location;
    }
    for (i = 0; i < count; i++) {
        copies = entries[i].location;
        card = entries[i].card;
        there = GetCardLocationInList(OTHER_LIST_OF(to), card);
        if (there < copies) {
            ShowCardListMessage(LIST_MESSAGE_TOO_FEW_RELATED_CARDS);
            return 0;
        }
    }
    switch (CardListData.screen) {
        case LIST_SCREEN_DECK_EDITOR:
            if (to != 1) break;
            for (i = 0; i < count; i++) {
                card = entries[i].card;
                copies = GetCardLocationInList(1, card);
                there = GetCardLocationInList(0, card);
                copies += entries[i].location;
                names = CountSameNameCards(card);
                if (there < copies) {
                    ShowCardListMessage(LIST_MESSAGE_TOO_FEW_RELATED_CARDS);
                    return 0;
                }
                for (j = 0; j < names; j++) copies += GetCardLocationInList(1, GetNthSameNameCard(card, j));
                if (copies > 3) {
                    ShowCardListMessage(LIST_MESSAGE_CANNOT_MOVE_RELATED_CARDS);
                    return 0;
                }
            }
            if (CardListData.main_count + CardListData.fusion_count + fusions > 98 ||
                (side && CardListData.side_count + others > 14)) {
                ShowCardListMessage(LIST_MESSAGE_CANNOT_MOVE_RELATED_CARDS);
                return 0;
            }
            break;
        default:
            return 0;
    }
    return 1;
}
