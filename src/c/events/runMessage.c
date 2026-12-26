#include "global.h"
#include "structs/TextState.h"
#include "game/textbox.h"
#include "structs/SaveData.h"
#include "structs/RoomMessage.h"
#include "game/clamp.h"

/* one step of the message; returns the step before it */
u32 RunMessage(void) {
    enum MessageStep step = RoomMessage.step;
    switch (step) {
        case MESSAGE_START:
            DrawTextInBox(RoomMessage.text, RoomMessage.text_size);
            RoomMessage.timer = 30;
            RoomMessage.step++;
            break;
        case MESSAGE_OPENING:
            RoomMessage.timer -= SAVE_ANIMATION_SPEED + 1;
            RoomMessage.timer = MAX(RoomMessage.timer, 0);
            if (RoomMessage.timer == 0) {
                REG_DISPCNT |= DISPCNT_BG1;
                RoomMessage.step++;
            }
            break;
        case MESSAGE_SHOWN:
            if (RunTextBox(0)) {
                REG_DISPCNT &= ~DISPCNT_BG1;
                RoomMessage.timer = 30;
                RoomMessage.step++;
            }
            break;
        case MESSAGE_CLOSING:
            RoomMessage.timer -= SAVE_ANIMATION_SPEED + 1;
            RoomMessage.timer = MAX(RoomMessage.timer, 0);
            if (RoomMessage.timer == 0) RoomMessage.step++;
            break;
        case MESSAGE_CLOSED_NEXT:
            RoomMessage.step++;
            break;
        default:
            step = MESSAGE_CLOSED;
            break;
    }
    return step;
}
