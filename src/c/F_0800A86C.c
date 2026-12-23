#include "global.h"
#include "structs/DuelState.h"

s32 F_08091ED4(void);
void F_08009F5C(u32 player, u32 zone, u32 defense, u32 card);

void F_0800A86C(void) {
    u32 player = DuelState.screen_to.player;
    u32 zone = DuelState.screen_to.zone;
    u32 index = DuelState.screen_to.index;
    u32 defense = DuelState.screen_to.defense_position;

    switch (DuelState.screen_step) {
        case 0:
            if (F_08091ED4()) DuelState.screen_step++;
            return;
        case 1:
            switch (zone) {
                case 0:
                case 5:
                    F_08009F5C(player, zone + index, defense, DuelState.screen_card);
                    break;
            }
            break;
    }
    DuelState.screen_running = 0;
}
