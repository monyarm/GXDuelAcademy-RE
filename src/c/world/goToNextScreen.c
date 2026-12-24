#include "global.h"
#include "flags.h"
#include "rooms.h"
#include "game/event.h"
#include "game/screen.h"
#include "structs/SaveData.h"

/* goes back to the room or map the player is in, or on with the screen that waits */
s32 GoToNextScreen(void) {
    if (NextScreen != NULL) {
        StartScreen(NextScreen);
    } else if (SaveData.room == ROOM_DUEL_ACADEMY_DUEL_ACADEMY) {
        StartScreen(RunMapScreen);
    } else if (GetFlag(FLAG_DAY_OVER) == 1) {
        StartScreen(RunRoomAtNight);
    } else {
        StartScreen(RunRoom);
    }
    return 0;
}
