#include "global.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"

void F_0800F9DC(u32 player, u16 card);

/* gives player 0 the cards of the deck in use */
void LoadSavedDeck(void) {
    u32 deck = SAVE_DECK;
    s32 i;

    Duelist[0].slots_used = 0;
    for (i = 0; i < SaveData.decks[deck].main_count; i++) F_0800F9DC(0, SaveData.main_decks[deck][i]);
    for (i = 0; i < SaveData.decks[deck].fusion_count; i++) F_0800F9DC(0, SaveData.fusion_decks[deck][i]);
}
