#include "global.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

s32 StartCutIn(u32 character, u32 picture, u32 text);
s32 RunCutIn(u32 character, u32 picture);

/* a duelist's cut-in, unless the player turned them off */
void RunCutInScreen(void) {
    u32 character = LOW_BYTE(DuelState.screen_duelist);
    u32 picture = HIGH_BYTE(DuelState.screen_duelist);
    u32 text = DuelState.screen_param;

    if (SAVE_SHOW_CUT_INS && character) {
        switch (DuelState.screen_step) {
            case 0:
                if (StartCutIn(character, picture, text)) DuelState.screen_step++;
                return;
            case 1:
                if (RunCutIn(character, picture)) DuelState.screen_step++;
                return;
        }
    }
    DuelState.screen_running = 0;
}
