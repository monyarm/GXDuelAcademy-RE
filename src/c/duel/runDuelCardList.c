#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/DuelFieldState.h"

extern const StepFunc duel_card_list_steps[];
void InitCardListScreen(u16 a0, u16 a1, u32 a2, u16 a3);

/* shows a list of cards to choose from in a duel; 1 when it is over */
u32 RunDuelCardList(const u16 *a0, const u16 *a1, u32 a2, u16 a3) {
    if (DuelFieldState.step == 0) {
        InitCardListScreen(*a0, *a1, a2, a3);
        DuelFieldState.step = 1;
        return 0;
    }
    if (duel_card_list_steps[DuelFieldState.step] != NULL) {
        if (duel_card_list_steps[DuelFieldState.step]()) {
            DuelFieldState.step++;
            DuelFieldState.unk_0_17 = 0;
        }
        return 0;
    }
    return 1;
}
