#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/EffectContext.h"
#include "structs/DuelField.h"

s32 CanActivateAfterEvent(u32 player, s32 location, struct CardEffectArgs *event);
s32 CanActivateInResponse(struct CardEffectArgs *link, s32 location);
s32 CanActivateOutsideChain(u32 player, u32 location);
u16 HasZoneForSpellTrap(u32 player, u32 card);
enum NormalSummonWays GetNormalSummonWays(u32 player, u32 location);
s32 CanPlayerNormalSummon(u32 player);
s32 CanPlayerSpecialSummon(u32 player);
s32 CanSpecialSummonFromHand(u32 player, u32 location);
s32 CountEmptyFieldSlots(u32 player);
s32 CountMonsters(u32 player);
s32 AreEventsBlocked(u16 a0);
s32 CanPayLifePoints(u32 player, u32 location, u32 amount);

u32 GetHandCardCommands(s32 location, u16 timing) {
    struct CardEffectArgs unused;
    u16 commands = 0;
    u32 card = LOCATION_CARD(location).card;
    u16 ways;

    if (timing & TIMING_AFTER_EVENT) {
        if (CanActivateAfterEvent(0, location, &EffectContext.respond_to[0]))
            return MASK_BIT(COMMAND_ACTIVATE);
        return 0;
    }
    if (timing & TIMING_IN_CHAIN) {
        if (CanActivateInResponse(&EffectContext.respond_to[1], location)) return MASK_BIT(COMMAND_ACTIVATE);
        return 0;
    }
    switch (DUEL_FIELD->select.phase) {
        case PHASE_MAIN_1:
        case PHASE_MAIN_2:
            switch (CARD_STATS_RACE(card_stats[card])) {
                case TYPE_SPELL:
                    if (HasZoneForSpellTrap(0, card)) {
                        if (CanActivateOutsideChain(0, location)) commands = MASK_BIT(COMMAND_ACTIVATE);
                        ALLOW_COMMAND(COMMAND_SET);
                        switch (card_number_to_id[card]) {
                            case CARD_SPIRIT_MESSAGE_I:
                            case CARD_SPIRIT_MESSAGE_N:
                            case CARD_SPIRIT_MESSAGE_A:
                            case CARD_SPIRIT_MESSAGE_L:
                            case CARD_THE_THIRD_SARCOPHAGUS:
                            case CARD_THE_SECOND_SARCOPHAGUS:
                                FORBID_COMMAND(COMMAND_SET);
                        }
                    }
                    break;
                case TYPE_TRAP:
                    if (HasZoneForSpellTrap(0, card)) commands = MASK_BIT(COMMAND_SET);
                    break;
                default:
                    if (!Duelist[0].normal_summon_used) {
                        ways = GetNormalSummonWays(0, location);
                        if (ways & (NORMAL_SUMMON_NOW | NORMAL_SUMMON_WITH_TRIBUTE))
                            commands = MASK_BIT(COMMAND_SUMMON);
                        if (ways & NORMAL_SUMMON_ALLOWED) ALLOW_COMMAND(COMMAND_SET);
                    }
                    switch (card_number_to_id[LOCATION_CARD(location).card]) {
                        case CARD_SWIFT_GAIA_THE_FIERCE_KNIGHT:
                            if (LOCATION_SLOT(LOCATION_CARD(location).zone) == ZONE_HAND &&
                                Duelist[0].hand_count == 1 && !Duelist[0].normal_summon_used &&
                                CountEmptyFieldSlots(0) > 0)
                                ALLOW_COMMAND(COMMAND_SUMMON);
                            break;
                        case CARD_ORD_6104:
                        case CARD_ORD_6179:
                            FORBID_COMMAND(COMMAND_SUMMON);
                            break;
                    }
                    if (!CanPlayerNormalSummon(0)) FORBID_COMMAND(COMMAND_SUMMON);
                    if (CanSpecialSummonFromHand(0, location)) ALLOW_COMMAND(COMMAND_SPECIAL_SUMMON);
                    if (!CanPlayerSpecialSummon(0)) FORBID_COMMAND(COMMAND_SPECIAL_SUMMON);
                    switch (card_number_to_id[card]) {
                        case CARD_ORD_4078:
                            if (HasZoneForSpellTrap(0, card) && CanActivateOutsideChain(0, location) &&
                                CountEmptyFieldSlots(0) > 0 && !Duelist[0].normal_summon_used)
                                ALLOW_COMMAND(COMMAND_ACTIVATE);
                            break;
                        case CARD_THUNDER_DRAGON:
                            if (CanActivateOutsideChain(0, location)) ALLOW_COMMAND(COMMAND_ACTIVATE);
                            break;
                        case CARD_THE_FIEND_MEGACYBER:
                            if (CountMonsters(0) + 1 < CountMonsters(1) && CountEmptyFieldSlots(0) > 0)
                                ALLOW_COMMAND(COMMAND_SPECIAL_SUMMON);
                            break;
                    }
                    if (CountCardInZones(CARD_LIGHT_OF_INTERVENTION, LOCATION_NONE, PLAYER_MASK_BOTH,
                                         ZONE_MASK_SPELL_TRAP,
                                         STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT, 1)) {
                        FORBID_COMMAND(COMMAND_SET);
                        if (commands & MASK_BIT(COMMAND_SUMMON)) ALLOW_COMMAND(COMMAND_SET);
                    }
                    break;
            }
    }
    if (!DUEL_FIELD->select.turn_player && CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL &&
        CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_QUICK_PLAY && HasZoneForSpellTrap(0, card) &&
        CanActivateOutsideChain(0, location))
        ALLOW_COMMAND(COMMAND_ACTIVATE);
    if (AreEventsBlocked(1)) {
        FORBID_COMMAND(COMMAND_SET);
        FORBID_COMMAND(COMMAND_SUMMON);
        FORBID_COMMAND(COMMAND_SPECIAL_SUMMON);
    }
    if (!CanPayLifePoints(0, location, 0)) {
        FORBID_COMMAND(COMMAND_ACTIVATE);
        FORBID_COMMAND(COMMAND_SET);
        FORBID_COMMAND(COMMAND_SUMMON);
        FORBID_COMMAND(COMMAND_SPECIAL_SUMMON);
    }
    return commands;
}
