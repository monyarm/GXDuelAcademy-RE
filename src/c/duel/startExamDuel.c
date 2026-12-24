#include "global.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

extern u8 UnkRam_02020C88[];
void ClearDuel(void);
void InitDuelState(void);
void FastClearMemory(void *dst, s32 size);
void LoadSavedDeck(void);
void FillDecks(s32 player);
void BuildFittedDeck(s32 character);
void ShuffleZone(s32 player, s32 times);
void SetDuelTimers(s32 seconds);

/* a step of a DuelRunner */
u16 StartExamDuel(void) {
    ClearDuel();
    InitDuelState();
    FastClearMemory(UnkRam_02020C88, 8);
    LoadSavedDeck();
    FillDecks(0);
    BuildFittedDeck(SysState.duel_opponent);
    FillDecks(1);
    ShuffleZone(1, 8);
    SetDuelTimers(0);
    DuelState.unk_437_0 = 0;
    DuelState.unk_437_4 = 2;
    DuelState.unk_0_0 = 6;
    return 1;
}
