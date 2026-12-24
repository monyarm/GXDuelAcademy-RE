#include "global.h"
#include "structs/LinkMatch.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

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
    FastClearMemory(&LinkMatch, sizeof(LinkMatch));
    LoadSavedDeck();
    FillDecks(0);
    BuildFittedDeck(SysState.duel_opponent);
    FillDecks(1);
    ShuffleZone(1, 8);
    SetDuelTimers(0);
    DuelState.setup_step = 0;
    DuelState.setup_prompt = 2;
    DuelState.overlay = OVERLAY_SETUP;
    return 1;
}
