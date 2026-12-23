#include "global.h"
#include "structs/SaveData.h"

s32 IsFusionMonster(u16 card);
void UpdateHeadChecksum(void);

/* puts a card into a saved deck's Side Deck, or a Fusion Monster into its Fusion Deck; 0 if it is full */
s32 AddCardToSideDeck(s32 deck, u16 card) {
    if (card == 0) goto full;
    if (IsFusionMonster(card)) {
        if (SaveData.decks[deck].main_count + SaveData.decks[deck].fusion_count >= 99) goto full;
        SaveData.fusion_decks[deck][(u8)SaveData.decks[deck].fusion_count] = card;
        SaveData.decks[deck].fusion_count++;
    } else {
        if (SaveData.decks[deck].side_count >= 15u) goto full;
        SaveData.side_decks[deck][SaveData.decks[deck].side_count] = card;
        SaveData.decks[deck].side_count++;
    }
    UpdateHeadChecksum();
    return 1;
full:
    return 0;
}
