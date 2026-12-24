#include "global.h"
#include "flags.h"
#include "game/screen.h"
#include "rooms.h"
#include "game/event.h"
#include "structs/SaveData.h"

s32 F_080CE5F8(void) {
    struct SaveData *save = &SaveData;

    if (GetFlag(FLAG_DOROTHY_GIFT_PENDING) == 1) {
        save->room = ROOM_DUEL_ACADEMY_SHOP;
        SysState.unk_212 = 0x3F4;
        NextScreen = RunRoom;
    }
    return 0;
}
