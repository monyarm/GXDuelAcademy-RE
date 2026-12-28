#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/DuelFieldState.h"

extern const StepFunc duel_card_list_steps[];
void InitCardListScreen(u16 screen, u16 required, u32 chosen, u16 kind);

/* 1 when it is over */
u32 RunDuelCardList(const u16 *screen, const u16 *required, u32 chosen, u16 kind) {
    if (DuelFieldState.step == 0) {
        InitCardListScreen(*screen, *required, chosen, kind);
        DuelFieldState.step = 1;
        return 0;
    }
    if (duel_card_list_steps[DuelFieldState.step] != NULL) {
        if (duel_card_list_steps[DuelFieldState.step]()) {
            DuelFieldState.step++;
            DuelFieldState.show_step = 0;
        }
        return 0;
    }
    return 1;
}
