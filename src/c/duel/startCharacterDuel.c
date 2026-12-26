#include "global.h"
#include "duels.h"
#include "structs/LinkMatch.h"
#include "structs/DuelProgress.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

s32 OpenUnusedTrunkList(s32);
s32 RunTrunkListSteps(void);
s32 GetPickedListCard(void);
void ClearDuel(void);
void InitDuelState(void);
void FastClearMemory(void *, s32);
void LoadSavedDeck(void);
void FillDecks(s32);
void ShuffleDeck(s32, s32);
void BuildFittedDeck(s32);
void FillAndShuffleDeck(s32, const void *, u16);
void SetDuelTimers(s32);

/* the duel's own deck (duels.json "deck") in place of the opponent's */
#define PRESET_DECK(deck, count)        \
    FillAndShuffleDeck(1, deck, count); \
    FillDecks(1);                       \
    ShuffleDeck(1, 8)
#define PRESET_DECK_BOTH(deck, count)       \
    for (i = 0; i < 2; i++) {               \
        FillAndShuffleDeck(i, deck, count); \
        FillDecks(i);                       \
        ShuffleDeck(i, 8);                  \
    }

s32 StartCharacterDuel(void) {
    s32 i;
    switch (SysState.duel_substep) {
        case 0:
            SysState.staked_card = 0;
            if (SysState.duel == DUEL_TITAN_SHADOW_DUEL) {
                SysState.duel_substep = 100;
                return 0;
            }
            break;
        case 100:
            if (OpenUnusedTrunkList(1)) SysState.duel_substep++;
            return 0;
        case 101:
            if (RunTrunkListSteps()) {
                SysState.staked_card = GetPickedListCard();
                SysState.duel_substep = 1;
            }
            return 0;
    }
    ClearDuel();
    InitDuelState();
    FastClearMemory(&LinkMatch, sizeof(LinkMatch));
    switch (SysState.duel) {
        case POWER_BOND_DUEL:
        case CYBER_END_DUEL:
            DuelProgress.demo = 1;
            break;
        case SCRIPTED_DUEL:
            DuelProgress.demo = 1;
            return 1;
    }
    LoadSavedDeck();
    FillDecks(0);
    BuildFittedDeck(SysState.duel_opponent);
    FillDecks(1);
    ShuffleDeck(1, 8);
    switch (SysState.duel) { PRESET_DECK_CASES }
    SetDuelTimers(0);
    DuelState.setup_step = 0;
    DuelState.setup_prompt = SETUP_COIN_CALL;
    DuelState.overlay = OVERLAY_SETUP;
    return 1;
}
