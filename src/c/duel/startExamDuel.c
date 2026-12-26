#include "global.h"
#include "characters.h"
#include "structs/LinkMatch.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

void ClearDuel(void);
void InitDuelState(void);
void FastClearMemory(void *dst, s32 size);
void LoadSavedDeck(void);
void FillDecks(s32 player);
void BuildFittedDeck(enum Character character);
void ShuffleDeck(s32 player, s32 rounds);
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
    ShuffleDeck(1, 8);
    SetDuelTimers(0);
    DuelState.setup_step = 0;
    DuelState.setup_prompt = SETUP_COIN_CALL;
    DuelState.overlay = OVERLAY_SETUP;
    return 1;
}
