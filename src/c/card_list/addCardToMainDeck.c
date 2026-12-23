#include "global.h"
#include "structs/SaveData.h"

s32 IsFusionMonster(u16 card);

/* puts a card into a saved deck, a Fusion Monster into its Fusion Deck; 0 if they are full */
s32 AddCardToMainDeck(s32 deck, u16 card) {
    if (card == 0) goto full;
    if (IsFusionMonster(card)) {
        if (SaveData.decks[deck].main_count + SaveData.decks[deck].fusion_count >= 99) goto full;
        SaveData.fusion_decks[deck][SaveData.decks[deck].fusion_count] = card;
        SaveData.decks[deck].fusion_count++;
        return 1;
    }
    if (SaveData.decks[deck].main_count + SaveData.decks[deck].fusion_count >= 99) return 0;
    SaveData.main_decks[deck][SaveData.decks[deck].main_count] = card;
    SaveData.decks[deck].main_count++;
    return 1;
full:
    return 0;
}
