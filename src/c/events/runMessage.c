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
extern struct W RoomMessage;
u16 RunMessage(void) {
    s32 timer;
    u16 step = RoomMessage.step;
    switch (step) {
        case 0:
            DrawTextInBox(RoomMessage.text, RoomMessage.size);
            RoomMessage.timer = 30;
            RoomMessage.step++;
            break;
        case 1:
            RoomMessage.timer -= SAVE_ANIMATION_SPEED + 1;
            RoomMessage.timer = MAX0(RoomMessage.timer);
            if (RoomMessage.timer == 0) {
                REG_DISPCNT |= DISPCNT_BG1;
                RoomMessage.step++;
            }
            break;
        case 2:
            if (RunTextBox(0)) {
                REG_DISPCNT &= ~0x200;
                RoomMessage.timer = 30;
                RoomMessage.step++;
            }
            break;
        case 3:
            RoomMessage.timer -= SAVE_ANIMATION_SPEED + 1;
            RoomMessage.timer = MAX0(RoomMessage.timer);
            if (RoomMessage.timer == 0) RoomMessage.step++;
            break;
        case 4:
            RoomMessage.step++;
            break;
        default:
            step = 5;
            break;
    }
    return step;
}
