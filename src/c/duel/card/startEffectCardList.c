#include "global.h"
#include "game/effect_list.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"

void AddLocationToCardList(u8 location);

/* fills the card list with a player's pile */
void StartEffectCardList(EffectListSource16 source, u32 player) {
    s32 i;

    DuelState.effect_list_source = source;
    FastClearMemory(&CardListData, sizeof(CardListData));
    switch (source) {
        case EFFECT_LIST_FUSION_DECK:
            for (i = 0; i < Duelist[player].fusion_deck_count; i++)
                AddLocationToCardList(Duelist[player].fusion_deck[i]);
            break;
        case EFFECT_LIST_DECK:
            for (i = 0; i < Duelist[player].deck_count; i++) AddLocationToCardList(Duelist[player].deck[i]);
            break;
        case EFFECT_LIST_GRAVEYARD:
            for (i = 0; i < Duelist[player].graveyard_count; i++)
                AddLocationToCardList(Duelist[player].graveyard[Duelist[player].graveyard_count - i - 1]);
            break;
        case EFFECT_LIST_REMOVED:
            for (i = 0; i < Duelist[player].removed_count; i++)
                AddLocationToCardList(Duelist[player].removed[Duelist[player].removed_count - i - 1]);
            break;
        case EFFECT_LIST_HAND:
            for (i = 0; i < Duelist[player].hand_count; i++) AddLocationToCardList(Duelist[player].hand[i]);
            break;
        case EFFECT_LIST_EMPTY:
            break;
    }
}
