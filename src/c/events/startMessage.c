#include "global.h"
#include "structs/RoomMessage.h"

void StartMessage(const char *text, u32 size) {
    RoomMessage.step = MESSAGE_START;
    RoomMessage.timer = 0;
    RoomMessage.text = text;
    RoomMessage.text_size = size;
}
