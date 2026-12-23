#include "global.h"
#include "game/action.h"
#include "structs/DuelField.h"

/* parameters: the card and 1 to set card flag 31, shown on the screen first, or 0 to clear it */
void F_0801C6B0(void) {
    struct CardPosition position;
    u16 location = ActionQueue.current.params[0];
    u32 player = LOCATION_PLAYER(location);
    u32 slot = LOCATION_SLOT(location);
    u32 zone_player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
    u32 zone = LOCATION_SLOT(LOCATION_CARD(location).zone);
    u32 index = LOCATION_CARD(location).zone_index;
    u32 face_up = LOCATION_CARD(location).face_up;
    u32 defense = LOCATION_CARD(location).defense_position;
    switch (ActionQueue.step) {
        case 0:
            if (ActionQueue.current.params[1]) {
                position.player = zone_player;
                position.zone = zone;
                position.index = index;
                position.defense_position = defense;
                position.face_up = face_up;
                F_0800A3E0(&position, 3);
                ActionQueue.step++;
                return;
            }
        default:
            if (ActionQueue.current.params[1]) SetCardFlag(player, slot, 31);
            else ClearCardFlag(player, slot, 31);
            break;
    }
    ActionQueue.running = 0;
}
