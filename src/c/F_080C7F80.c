#include "global.h"
#include "game/save.h"
#include "structs/CardTrade.h"
#include "structs/SaveData.h"

void RemoveCardFromTrunk(u32 card, u32 count);
void AddCopiesToTrunk(u32 card, u32 count);
void UpdateHeadChecksum(void);
void WriteSaveData(void);

/* trades a card for another, and saves */
void F_080C7F80(u16 given, u16 received) {
    RemoveCardFromTrunk(given, 1);
    if ((u8)SaveData.cards[received - 1].count + 1 > 254) CardTrade.unk_8_3 = 1;
    AddCopiesToTrunk(received, 1);
    UpdateHeadChecksum();
    WriteSaveData();
}
