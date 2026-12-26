#include "global.h"
#include "game/action.h"
#include "structs/Duelist.h"

/* parameters: a card location and 1 to add it, 0 to take it out */
void ActionListLocation(void) {
    u32 player = ACTION_PLAYER();
    s32 i, j;
    if (ActionQueue.current.params[1]) {
        s32 count = Duelist[player].listed_location_count;
        if (count < 64) {
            Duelist[player].listed_locations[count] = ActionQueue.current.params[0];
            Duelist[player].listed_location_count++;
        }
    } else {
        for (i = 0; i < (s32)Duelist[player].listed_location_count; i++) {
            if (Duelist[player].listed_locations[i] == LOW_BYTE(ActionQueue.current.params[0])) {
                Duelist[player].listed_location_count = (u8)(Duelist[player].listed_location_count - 1);
                for (j = i; j < (s32)Duelist[player].listed_location_count; j++)
                    Duelist[player].listed_locations[j] = Duelist[player].listed_locations[j + 1];
                ActionQueue.running = 0;
                return;
            }
        }
    }
    ActionQueue.running = 0;
}
