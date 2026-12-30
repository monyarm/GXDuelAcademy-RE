#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "game/field_commands.h"
#include "structs/EffectContext.h"

s32 GetResponseCommands(struct CardEffectArgs *args, s32 location);

/* only what can answer the last effect of the chain; nothing calls this */
s32 RunResponseCommands(void) {
    if (DuelState.command_menu_step != 0) {
        RUN_OPEN_COMMAND_MENU();
    } else if (PickFieldPlace()) {
        u16 place = DUEL_FIELD->select.picked_place;
        u32 player = PLACE_PLAYER(place);
        Zone16 zone = PLACE_ZONE((u8)place);
        u32 index = LOCATION_SLOT(PLACE_INDEX(place));

        switch (zone) {
            case ZONE_GRAVEYARD:
                SHOW_PILE(EFFECT_LIST_GRAVEYARD, player);
                return 0;
            case ZONE_REMOVED:
                SHOW_PILE(EFFECT_LIST_REMOVED, player);
                return 0;
            case ZONE_FUSION_DECK:
                OPEN_PILE_MENU(
                    GetResponseCommands(&EffectContext.respond_to[1], DUEL_FIELD->select.picked_location),
                    player, zone, index);
                return 0;
            default:
                if (DUEL_FIELD->select.picked_location != LOCATION_NONE) {
                    u32 location = DUEL_FIELD->select.picked_location;

                    OPEN_CARD_MENU(GetResponseCommands(&EffectContext.respond_to[1], location), location);
                } else {
                    PlaySfx(SOUND_ERROR);
                }
                break;
        }
    } else if (LEAVES_FIELD_WITH_B()) {
        return FIELD_COMMANDS_LEFT;
    }
    return 0;
}
