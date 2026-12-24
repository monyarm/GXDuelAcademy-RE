#include "global.h"
#include "duels.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

struct Unk02019EE0
{
    u8 unk_0_0:1;
    u8 unk_0_1:7;
};
extern struct Unk02019EE0 UnkRam_02019EE0;
extern u8 UnkRam_02020C88[];

s32 OpenUnusedTrunkList(s32);
s32 RunTrunkListSteps(void);
s32 F_080ABAB0(void);
void ClearDuel(void);
void F_080061E8(void);
void FastClearMemory(void *, s32);
void LoadSavedDeck(void);
void FillDecks(s32);
void ShuffleZone(s32, s32);
void BuildFittedDeck(s32);
void FillAndShuffleDeck(s32, const void *, u16);
void SetDuelTimers(s32);

/* the duel's own deck (duels.json "deck") in place of the opponent's */
#define PRESET_DECK(deck, count)        \
    FillAndShuffleDeck(1, deck, count); \
    FillDecks(1);                       \
    ShuffleZone(1, 8)
#define PRESET_DECK_BOTH(deck, count)       \
    for (i = 0; i < 2; i++) {               \
        FillAndShuffleDeck(i, deck, count); \
        FillDecks(i);                       \
        ShuffleZone(i, 8);                  \
    }

s32 F_08005640(void) {
    s32 i;
    switch (SysState.duel_substep) {
        case 0:
            SysState.unk_20C = 0;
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
                SysState.unk_20C = F_080ABAB0();
                SysState.duel_substep = 1;
            }
            return 0;
    }
    ClearDuel();
    F_080061E8();
    FastClearMemory(UnkRam_02020C88, 8);
    switch (SysState.duel) {
        case POWER_BOND_DUEL:
        case CYBER_END_DUEL:
            UnkRam_02019EE0.unk_0_0 = 1;
            break;
        case SCRIPTED_DUEL:
            UnkRam_02019EE0.unk_0_0 = 1;
            return 1;
    }
    LoadSavedDeck();
    FillDecks(0);
    BuildFittedDeck(SysState.unk_208_4);
    FillDecks(1);
    ShuffleZone(1, 8);
    switch (SysState.duel) { PRESET_DECK_CASES }
    SetDuelTimers(0);
    {
        struct DuelState *p = &DuelState;
        u8 *q = (u8 *)p + 0x437;
        s32 m = -16;
        s32 v = 32;
        *q = v;
        *(u8 *)p = (*(u8 *)p & m) | 6;
    }
    return 1;
}
