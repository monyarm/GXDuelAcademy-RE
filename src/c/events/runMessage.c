#include "global.h"
#include "structs/TextState.h"
#include "game/textbox.h"
#include "structs/SaveData.h"
#define MAX0(x) ((x) < 0 ? 0 : (x))
struct W
{
    u16 step;
    s16 timer;
    const void *text;
    u16 size;
};
extern struct W UnkRam_03003280;
u16 RunMessage(void) {
    s32 timer;
    u16 step = UnkRam_03003280.step;
    switch (step) {
        case 0:
            F_0809DB58(UnkRam_03003280.text, UnkRam_03003280.size);
            UnkRam_03003280.timer = 30;
            UnkRam_03003280.step++;
            break;
        case 1:
            UnkRam_03003280.timer -= SAVE_ANIMATION_SPEED + 1;
            UnkRam_03003280.timer = MAX0(UnkRam_03003280.timer);
            if (UnkRam_03003280.timer == 0) {
                REG_DISPCNT |= 0x200;
                UnkRam_03003280.step++;
            }
            break;
        case 2:
            if (RunTextBox(0)) {
                REG_DISPCNT &= ~0x200;
                UnkRam_03003280.timer = 30;
                UnkRam_03003280.step++;
            }
            break;
        case 3:
            UnkRam_03003280.timer -= SAVE_ANIMATION_SPEED + 1;
            UnkRam_03003280.timer = MAX0(UnkRam_03003280.timer);
            if (UnkRam_03003280.timer == 0) UnkRam_03003280.step++;
            break;
        case 4:
            UnkRam_03003280.step++;
            break;
        default:
            step = 5;
            break;
    }
    return step;
}
