#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "game/card_commands.h"
#include "game/field_commands.h"

u16 GetPileCommands(u16 timing, s32 player, s32 zone);
u16 GetFieldCardCommands(s32 location, u16 timing, struct CardEffectArgs *trigger);

/* timing: enum CommandTiming, or 0 when nothing can be chosen */
s32 RunFieldCommands(u16 timing, struct CardEffectArgs *trigger) {
    if (DuelState.command_menu_step != 0) {
        RUN_OPEN_COMMAND_MENU();
    } else if (PickFieldPlace()) {
        if (timing != 0) {
            u16 place = DUEL_FIELD->select.picked_place;
            u32 player = (u8)(place & LOCATION_PLAYER_BIT) >> 7;
            u16 zone = (u8)LOCATION_SLOT(place);
            u32 index = place >> 8 & 127;

            switch (zone) {
                case ZONE_GRAVEYARD:
                    SHOW_PILE(EFFECT_LIST_GRAVEYARD, player);
                    return 0;
                case ZONE_REMOVED:
                    SHOW_PILE(EFFECT_LIST_REMOVED, player);
                    return 0;
                case ZONE_FUSION_DECK:
                case ZONE_DECK:
                    OPEN_PILE_MENU(GetPileCommands(timing, player, zone), player, zone, index);
                    return 0;
                default:
                    if (DUEL_FIELD->select.picked_location != LOCATION_NONE) {
                        u32 location = DUEL_FIELD->select.picked_location;

                        OPEN_CARD_MENU(GetFieldCardCommands(location, timing, trigger), location);
                    } else {
                        PlaySfx(SOUND_ERROR);
                    }
                    break;
            }
        }
    } else if (LEAVES_FIELD_WITH_B()) {
        return 1;
    }
    return 0;
}
