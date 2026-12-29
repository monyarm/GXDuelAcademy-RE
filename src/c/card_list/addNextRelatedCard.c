#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/RelatedCards.h"

u16 CardIdToNumber(u16 id);
u16 FindCardInList(u32 list, u32 card);
s32 CanMoveCardToOtherList(u32 to, u32 side, u32 card);
void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawChosenCardCounts(u32 list, u32 entry);
void LoadChosenCardPicture(struct CardListEntry *entry);
void SetCardMotion(enum CardMotion motion);
void MoveCardToOtherList(u32 side, u32 to, u32 card);
void PlaySfx(enum Sound sound);

/* moves the next of the related cards that can be moved to the other list; 0 when there is none left */
s32 AddNextRelatedCard(void) {
    u16 whose = CardListScreen.related_card;
    u32 side, to;
    u32 one = 1; /* a variable, or the code differs */
    struct RelatedCards *related;

    side = RELATED_CARD_SIDE(whose);
    to = whose >> 12 & one;
    related = CardListScreen.related;
    while (CardListScreen.related_index < related->count) {
        u16 card = CardIdToNumber(related->cards[CardListScreen.related_index++]);
        u32 from = OTHER_LIST_OF(to);
        u16 place = FindCardInList(from, card);
        struct CardListEntry *entry = &CardListData.lists[from].entries[place];

        if (related->kind == RELATED_CARDS_ANY_OF) CardListScreen.related_index = related->count;
        if (CanMoveCardToOtherList(to, side, card)) {
            DrawChosenCardInfo(entry);
            DrawChosenCardCounts(CardListData.active_list, place);
            LoadChosenCardPicture(entry);
            SetCardMotion(CARD_MOTION_UNCOVER);
            MoveCardToOtherList(side, to, card);
            PlaySfx(SOUND_CARD_SLIDE);
            return 1;
        }
    }
    return 0;
}
