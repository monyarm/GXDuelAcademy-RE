#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 FindCardEffect(u16 card);
s32 GetSpellSpeed(u16 card);
s32 IsHandRevealed(u32 player);
u32 GetHandCardCommands(s32 location, u16 timing, struct CardEffectArgs *trigger);
u32 GetMonsterCommands(s32 location, u16 timing, struct CardEffectArgs *trigger);
u32 GetSpellTrapCommands(s32 location, u16 timing, struct CardEffectArgs *trigger);

u32 GetFieldCardCommands(s32 location, u16 timing, struct CardEffectArgs *trigger) {
    u16 commands = 0;
    u16 player = LOCATION_PLAYER(LOCATION_CARD(location).zone);
    u16 card;

    switch (LOCATION_SLOT(LOCATION_CARD(location).zone)) {
        case ZONE_HAND:
            if (player == 0) {
                commands = MASK_BIT(COMMAND_DETAILS);
                if (SAVE_OPTIONS.confirm_activation && SysState.duel_kind != DUEL_KIND_POOL) {
                    card = LOCATION_CARD(location).card;
                    if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL &&
                        CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_QUICK_PLAY &&
                        FindCardEffect(card) >= 0 && GetSpellSpeed(card) > 1 &&
                        CARD_STATS_SUBTYPE(card_stats[card]) != SUBTYPE_COUNTER &&
                        card_number_to_id[card] != CARD_SEBEKS_BLESSING &&
                        card_number_to_id[card] != CARD_INFERNO_TEMPEST)
                        ALLOW_COMMAND(COMMAND_ACTIVATION_SETTING);
                }
                if (!DUEL_FIELD->select.turn_player)
                    commands |= GetHandCardCommands(location, timing, trigger);
            } else if (IsHandRevealed(1) || SysState.duel_kind == DUEL_KIND_POOL) {
                commands = MASK_BIT(COMMAND_DETAILS);
            }
            break;
        case ZONE_MONSTER:
            if (location != LOCATION_NONE) {
                if (player == 0)
                    commands = GetMonsterCommands(location, timing, trigger) | MASK_BIT(COMMAND_DETAILS);
                else if (LOCATION_CARD(location).face_up || SysState.duel_kind == DUEL_KIND_POOL)
                    commands = MASK_BIT(COMMAND_DETAILS);
            }
            if (CountCardInZones(CARD_LIGHT_OF_INTERVENTION, LOCATION_NONE, PLAYER_MASK_BOTH,
                                 ZONE_MASK_SPELL_TRAP,
                                 STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT, 1))
                FORBID_COMMAND(COMMAND_SET);
            break;
        case ZONE_SPELL_TRAP:
            if (location != LOCATION_NONE) {
                if (player == 0) {
                    commands = GetSpellTrapCommands(location, timing, trigger) | MASK_BIT(COMMAND_DETAILS);
                    if (SAVE_OPTIONS.confirm_activation && SysState.duel_kind != DUEL_KIND_POOL) {
                        card = LOCATION_CARD(location).card;
                        if (FindCardEffect(card) >= 0 && GetSpellSpeed(card) > 1 &&
                            CARD_STATS_SUBTYPE(card_stats[card]) != SUBTYPE_COUNTER &&
                            !CARD_STATS_IS_MONSTER(card_stats[card]) &&
                            card_number_to_id[card] != CARD_SEBEKS_BLESSING &&
                            card_number_to_id[card] != CARD_INFERNO_TEMPEST)
                            ALLOW_COMMAND(COMMAND_ACTIVATION_SETTING);
                    }
                } else if (LOCATION_CARD(location).face_up || SysState.duel_kind == DUEL_KIND_POOL) {
                    commands = MASK_BIT(COMMAND_DETAILS);
                }
            }
            break;
        case ZONE_FIELD:
            if (location != LOCATION_NONE) {
                if (player == 0)
                    commands = GetSpellTrapCommands(location, timing, trigger) | MASK_BIT(COMMAND_DETAILS);
                else if (LOCATION_CARD(location).face_up) commands = MASK_BIT(COMMAND_DETAILS);
            }
            break;
    }
    if (!(timing & TIMING_FREE) || timing & TIMING_AFTER_EVENT || timing & TIMING_IN_CHAIN)
        commands &= ~(MASK_BIT(COMMAND_DEFENSE_POSITION) | MASK_BIT(COMMAND_ATTACK_POSITION) |
                      MASK_BIT(COMMAND_FLIP_SUMMON) | MASK_BIT(COMMAND_SET) | MASK_BIT(COMMAND_SUMMON) |
                      MASK_BIT(COMMAND_SPECIAL_SUMMON));
    return commands;
}
