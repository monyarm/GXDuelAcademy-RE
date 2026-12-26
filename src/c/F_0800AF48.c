#include "global.h"
#include "structs/DuelState.h"

void F_08098A48(void);
s32 F_08098FA4(u32 text, u16 character, u16 picture);

void F_0800AF48(void) {
    u8 character = (u8)DuelState.screen_duelist;
    u8 picture = DuelState.screen_duelist >> 8;
    u32 text = DuelState.screen_param;

    if (character != 0) {
        switch (DuelState.screen_step) {
            case 0:
                F_08098A48();
                DuelState.screen_step++;
                return;
            case 1:
                if (F_08098FA4(text, character, picture)) DuelState.screen_step++;
                return;
        }
    }
    DuelState.screen_running = 0;
}
