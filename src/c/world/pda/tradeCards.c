#include "global.h"
#include "game/save.h"
#include "structs/CardTrade.h"
#include "structs/SaveData.h"

void RemoveCardFromTrunk(u32 card, u32 count);
void AddCopiesToTrunk(u32 card, u32 count);
void UpdateHeadChecksum(void);
void WriteSaveData(void);

/* then saves */
void TradeCards(u16 given, u16 received) {
    RemoveCardFromTrunk(given, 1);
    if (LOW_BYTE(SaveData.cards[received - 1].count) + 1 > 254) CardTrade.too_many = 1;
    AddCopiesToTrunk(received, 1);
    UpdateHeadChecksum();
    WriteSaveData();
}
