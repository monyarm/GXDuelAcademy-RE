#include "global.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"

s32 StartCutIn(u32 character, u32 a1, u32 a2);
s32 RunCutIn(u32 character, u32 a1);

/* a duelist's cut-in, unless the player turned them off */
void RunCutInScreen(void) {
    u32 character = (u8)DuelState.unk_4;
    u32 unk = DuelState.unk_4 >> 8;
    u32 param = DuelState.screen_param;

    if (SAVE_SHOW_CUT_INS && character) {
        switch (DuelState.screen_step) {
            case 0:
                if (StartCutIn(character, unk, param)) DuelState.screen_step++;
                return;
            case 1:
                if (RunCutIn(character, unk)) DuelState.screen_step++;
                return;
        }
    }
    DuelState.screen_running = 0;
}
