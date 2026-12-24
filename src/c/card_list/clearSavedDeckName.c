#include "global.h"
#include "structs/SaveData.h"

void DrawDeckListRow(u16 deck);

void ClearSavedDeckName(u16 deck) {
    FastClearMemory(SaveData.decks[deck].name, sizeof(SaveData.decks[deck].name));
    DrawDeckListRow(deck);
}
