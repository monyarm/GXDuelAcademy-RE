#include "global.h"
#include "structs/Duelist.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

#ifdef REGION_JP
#define SECOND_TEXT 0x3A
#else
#define SECOND_TEXT 0x36
#endif
s32 SelectTargetGroundCollapse(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            AskQuestion(str_select_monster_card_zone_location_to_ren);
            args->target_count = 0;
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (F_08008FF8()) {
                u32 at = DUEL_FIELD->select.unk_56;
                u8 player = LOCATION_PLAYER((u8)at);
                u8 zone = LOCATION_SLOT(at);
                s32 slot = (at >> 8) & 0x7F;
                if (zone == 0 && DUEL_FIELD->select.field[player][slot] == LOCATION_NONE &&
                    !((Duelist[player].blocked_monster_zones >> slot) & 1)) {
                    u16 side;
                    PlaySfx(1);
                    side = (player & 1) << 7;
                    AddEffectTarget(args, side | (slot & 0x7F));
                    QueueActionParam(PLAYER_ACTION(args->player, 7), (u8)side | (slot << 8));
                    EffectContext.select_target_step++;
                } else {
                    PlaySfx(3);
                }
            }
            return 0;
        case 2:
            AskQuestion(str_select_monster_card_zone_location_to_ren + SECOND_TEXT);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            if (F_08008FF8()) {
                u32 at = DUEL_FIELD->select.unk_56;
                u8 player = LOCATION_PLAYER((u8)at);
                u8 zone = LOCATION_SLOT(at);
                s32 slot = (at >> 8) & 0x7F;
                if (zone == 0 && DUEL_FIELD->select.field[player][slot] == LOCATION_NONE &&
                    !((Duelist[player].blocked_monster_zones >> slot) & 1)) {
                    u16 side = (player & 1) << 7;
                    u32 location = side | (slot & 0x7F);
                    if (args->targets[0] != location) {
                        PlaySfx(1);
                        AddEffectTarget(args, location);
                        QueueActionParam(PLAYER_ACTION(args->player, 7), (u8)side | (slot << 8));
                        return 1;
                    }
                }
                PlaySfx(3);
            }
            return 0;
    }
    return 0;
}
