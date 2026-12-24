#include "global.h"
#include "event_ids.h"
#include "flags.h"
#include "game/event.h"
#include "game/screen.h"
#include "rooms.h"
#include "structs/SaveData.h"

/* starts the scene of Dorothy's gift in the shop if one waits */
s32 CheckShopDay(void) {
    struct SaveData *save = &SaveData;

    if (GetFlag(FLAG_DOROTHY_GIFT_PENDING) == 1) {
        save->room = ROOM_DUEL_ACADEMY_SHOP;
        SysState.event = EVENT_DOROTHY_THANKS;
        NextScreen = RunRoom;
    }
    return 0;
}
