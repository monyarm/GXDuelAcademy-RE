#include "global.h"
#include "structs/DuelState.h"

void ResetDuelTextBox(void);
s32 RunDuelistSpeech(u32 text, u16 character, u16 picture);

void RunDuelistSpeakingScreen(void) {
    u8 character = LOW_BYTE(DuelState.screen_duelist);
    u8 picture = HIGH_BYTE(DuelState.screen_duelist);
    u32 text = DuelState.screen_param;

    if (character != 0) {
        switch (DuelState.screen_step) {
            case 0:
                ResetDuelTextBox();
                DuelState.screen_step++;
                return;
            case 1:
                if (RunDuelistSpeech(text, character, picture)) DuelState.screen_step++;
                return;
        }
    }
    DuelState.screen_running = 0;
}
