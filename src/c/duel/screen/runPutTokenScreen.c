#include "global.h"
#include "structs/DuelState.h"

s32 RunCardPutDown(void);
void DrawTokenInZone(u32 player, u32 zone, u32 defense, u32 card);

void RunPutTokenScreen(void) {
    u32 player = DuelState.screen_to.player;
    u32 zone = DuelState.screen_to.zone;
    u32 index = DuelState.screen_to.index;
    u32 defense = DuelState.screen_to.defense_position;

    switch (DuelState.screen_step) {
        case 0:
            if (RunCardPutDown()) DuelState.screen_step++;
            return;
        case 1:
            switch (zone) {
                case 0:
                case 5:
                    DrawTokenInZone(player, zone + index, defense, DuelState.screen_card);
                    break;
            }
            break;
    }
    DuelState.screen_running = 0;
}
