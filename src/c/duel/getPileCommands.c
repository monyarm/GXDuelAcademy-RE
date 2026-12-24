#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelProgress.h"
#include "structs/SysState.h"
#include "structs/DuelField.h"

s32 HasDragonCannonMaterials(s32 player, u16 card);
s32 CanPlayerSpecialSummon(u32 player);
s32 ConditionFusion(struct CardEffectArgs *args, u32 target);
s32 GetFieldSpell(void);
s32 GetFieldSpellLocation(void);

u16 GetPileCommands(u16 timing, s32 player, s32 zone) {
    struct CardEffectArgs args;
    u16 commands = 0;
    s32 i;

    switch (zone) {
        case ZONE_DECK:
            if (!SysState.duel_linked && player == 0 && !DUEL_FIELD->select.turn_player && !DuelProgress.demo)
                commands = timing & TIMING_FREE ? MASK_BIT(COMMAND_SURRENDER) : 0;
            if (SysState.duel_kind == DUEL_KIND_POOL && player == 0) ALLOW_COMMAND(COMMAND_DETAILS);
            break;
        case ZONE_FUSION_DECK:
            if (Duelist[0].fusion_deck_count != 0 && player == 0) {
                if (timing & TIMING_FREE && !(timing & TIMING_IN_CHAIN) && !DUEL_FIELD->select.turn_player) {
                    switch (DUEL_FIELD->select.phase) {
                        case PHASE_MAIN_1:
                        case PHASE_MAIN_2:
                            for (i = 0; i < Duelist[0].fusion_deck_count; i++) {
                                u16 location = Duelist[0].fusion_deck[i];

                                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                                    case CARD_XY_DRAGON_CANNON:
                                    case CARD_XYZ_DRAGON_CANNON:
                                    case CARD_XZ_TANK_CANNON:
                                    case CARD_YZ_TANK_DRAGON:
                                        if (HasDragonCannonMaterials(0, LOCATION_CARD(location).card) &&
                                            CanPlayerSpecialSummon(0))
                                            ALLOW_COMMAND(COMMAND_SPECIAL_SUMMON);
                                }
                            }
                            if (GetFieldSpell() == CARD_FUSION_GATE) {
                                args.player = 0;
                                args.location = GetFieldSpellLocation();
                                switch (DUEL_FIELD->select.phase) {
                                    case PHASE_MAIN_1:
                                    case PHASE_MAIN_2:
                                        if (ConditionFusion(&args, 0)) ALLOW_COMMAND(COMMAND_FUSION);
                                }
                            }
                    }
                }
                ALLOW_COMMAND(COMMAND_DETAILS);
            }
            break;
    }
    return commands;
}
