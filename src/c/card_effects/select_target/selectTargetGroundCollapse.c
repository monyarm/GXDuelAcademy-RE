#include "global.h"
#include "audio_ids.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 SelectTargetGroundCollapse(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_monster_card_zone_location_to_ren);
            args->target_count = 0;
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (PickFieldPlace()) {
                u32 at = DUEL_FIELD->select.picked_place;
                u8 player = PLACE_PLAYER(at);
                u8 zone = LOCATION_SLOT(at);
                s32 slot = LOCATION_SLOT(HIGH_BYTE(at));
                if (zone == 0 && DUEL_FIELD->select.field[player][slot] == LOCATION_NONE &&
                    !HAS_BIT(Duelist[player].blocked_monster_zones, slot)) {
                    u16 side;
                    PlaySfx(SOUND_CONFIRM);
                    side = LOCATION(player, 0);
                    AddEffectTarget(args, side | LOCATION_SLOT(slot));
                    QueueActionParam(PLAYER_ACTION(args->player, ACTION_POINT_TO_ZONE), HALFWORD((u8)side, slot));
                    EffectContext.select_target_step++;
                } else {
                    PlaySfx(SOUND_ERROR);
                }
            }
            return 0;
        case 2:
            AskQuestion(str_select_another_monster_card_zone_locatio);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            if (PickFieldPlace()) {
                u32 at = DUEL_FIELD->select.picked_place;
                u8 player = PLACE_PLAYER(at);
                u8 zone = LOCATION_SLOT(at);
                s32 slot = LOCATION_SLOT(HIGH_BYTE(at));
                if (zone == 0 && DUEL_FIELD->select.field[player][slot] == LOCATION_NONE &&
                    !HAS_BIT(Duelist[player].blocked_monster_zones, slot)) {
                    u16 side = LOCATION(player, 0);
                    u32 location = side | LOCATION_SLOT(slot);
                    if (args->targets[0] != location) {
                        PlaySfx(SOUND_CONFIRM);
                        AddEffectTarget(args, location);
                        QueueActionParam(PLAYER_ACTION(args->player, ACTION_POINT_TO_ZONE), HALFWORD((u8)side, slot));
                        return 1;
                    }
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
    }
    return 0;
}
