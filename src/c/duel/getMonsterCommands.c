#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/EffectContext.h"
#include "structs/DuelField.h"

s32 CanActivateAfterEvent(u32 player, s32 location, struct CardEffectArgs *event);
s32 CanActivateInResponse(struct CardEffectArgs *link, s32 location);
s32 CanActivateOutsideChain(u32 player, u32 location);
s32 CanActivateOnEvent(u32 player, u32 location, u16 event);
s32 CanActivateAsCard(struct CardEffectArgs *event, struct CardEffectArgs *link, u32 player, u32 location);
u16 CanChangePosition(u32 location);
u16 CanActivateMonsterEffect(u32 player, u32 location);
s32 CanFlipFaceDownAtLocation(s32 location);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);

u32 GetMonsterCommands(s32 location, u16 timing) {
    struct CardEffectArgs unused;
    u16 commands = 0;
    u32 card = LOCATION_CARD(location).card; /* not used */

    if (location == LOCATION_NONE) return 0;
    switch (DUEL_FIELD->select.phase) {
        case PHASE_STANDBY:
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_BLAST_JUGGLER:
                    if (LOCATION_CARD(location).face_up && CanActivateOnEvent(0, location, STANDBY_PHASE))
                        commands = MASK_BIT(COMMAND_ACTIVATE);
                    break;
                case CARD_ORD_6101:
                    switch (EffectContext.respond_to[0].event) {
                        case STANDBY_PHASE:
                            if (EffectContext.respond_step != 0 &&
                                CanActivateAsCard(&EffectContext.respond_to[0], &EffectContext.respond_to[1],
                                                  0, location))
                                commands = MASK_BIT(COMMAND_ACTIVATE);
                    }
                    break;
            }
            break;
        case PHASE_MAIN_1:
        case PHASE_MAIN_2:
            if (!DUEL_FIELD->select.turn_player && timing & TIMING_FREE && CanChangePosition(location)) {
                if (LOCATION_CARD(location).face_up) {
                    if (LOCATION_CARD(location).defense_position) ALLOW_COMMAND(COMMAND_ATTACK_POSITION);
                    else ALLOW_COMMAND(COMMAND_DEFENSE_POSITION);
                } else {
                    ALLOW_COMMAND(COMMAND_FLIP_SUMMON);
                    if (CountCardInZones(CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET, LOCATION_NONE,
                                         PLAYER_MASK_BOTH, ZONE_MASK_MONSTER | ZONE_MASK_SPELL_TRAP,
                                         STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1))
                        FORBID_COMMAND(COMMAND_FLIP_SUMMON);
                    if (!LOCATION_CARD(location).defense_position) ALLOW_COMMAND(COMMAND_DEFENSE_POSITION);
                    if (Duelist[0].summon_limits & 2) FORBID_COMMAND(COMMAND_FLIP_SUMMON);
                }
            }
            if (!LOCATION_CARD(location).face_up) break;
            if (CanActivateMonsterEffect(0, location)) {
                if (timing & TIMING_IN_CHAIN && CanActivateInResponse(&EffectContext.respond_to[1], location))
                    ALLOW_COMMAND(COMMAND_ACTIVATE);
                if (timing & TIMING_AFTER_EVENT &&
                    CanActivateAfterEvent(0, location, &EffectContext.respond_to[0]))
                    ALLOW_COMMAND(COMMAND_ACTIVATE);
                if (timing & TIMING_FREE) {
                    if (CanActivateOutsideChain(0, location)) ALLOW_COMMAND(COMMAND_ACTIVATE);
                    switch (card_number_to_id[LOCATION_CARD(location).card]) {
                        case CARD_RED_EYES_B_DRAGON:
                        case CARD_ORD_4372:
                        case CARD_ZOA:
                            ALLOW_COMMAND(COMMAND_ACTIVATE);
                    }
                }
            }
            if (CanFlipFaceDownAtLocation(location) &&
                (LOCATION_CARD(location).face_up || !LOCATION_CARD(location).defense_position) &&
                TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT_2) &&
                !CountCardInZones(CARD_LIGHT_OF_INTERVENTION, LOCATION_NONE, PLAYER_MASK_BOTH,
                                  ZONE_MASK_SPELL_TRAP,
                                  STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT, 1))
                ALLOW_COMMAND(COMMAND_ACTIVATE);
            break;
        case PHASE_BATTLE:
            if (TestCardFlagAt(location, CARD_FLAG_CAN_ATTACK) && timing & TIMING_FREE) {
                ALLOW_COMMAND(COMMAND_ATTACK);
                if (BattleState.attacker != LOCATION_NONE &&
                    CountCardInZones(CARD_THE_DARK_DOOR, LOCATION_NONE, PLAYER_MASK_BOTH,
                                     ZONE_MASK_SPELL_TRAP,
                                     STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT, 1))
                    commands = 0;
            }
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_INJECTION_FAIRY_LILY:
                case CARD_WINGED_KURIBOH_LV10:
                    if (timing & TIMING_IN_CHAIN &&
                        CanActivateInResponse(&EffectContext.respond_to[1], location))
                        ALLOW_COMMAND(COMMAND_ACTIVATE);
                    if (timing & TIMING_AFTER_EVENT &&
                        CanActivateAfterEvent(0, location, &EffectContext.respond_to[0]))
                        ALLOW_COMMAND(COMMAND_ACTIVATE);
            }
            if (EffectContext.respond_step != 0) {
                switch (EffectContext.respond_to[0].event) {
                    case CARD_EFFECT_EVENT_DAMAGE_STEP:
                        FORBID_COMMAND(COMMAND_ATTACK);
                }
            }
            break;
    }
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_MARYOKUTAI:
        case CARD_DARK_PALADIN:
        case CARD_A_TEAM_TRAP_DISPOSAL_UNIT:
            if (timing & TIMING_IN_CHAIN && CanActivateInResponse(&EffectContext.respond_to[1], location))
                ALLOW_COMMAND(COMMAND_ACTIVATE);
    }
    if (!(timing & TIMING_FREE)) {
        FORBID_COMMAND(COMMAND_DEFENSE_POSITION);
        FORBID_COMMAND(COMMAND_ATTACK_POSITION);
        FORBID_COMMAND(COMMAND_FLIP_SUMMON);
        FORBID_COMMAND(COMMAND_SET);
        FORBID_COMMAND(COMMAND_ATTACK);
    }
    if (CountLinkedCardsNamed(location, CARD_NIGHTMARE_WHEEL, 1, MASK_BIT(CARD_LINK_WHILE_ON_FIELD)))
        commands &= ~(MASK_BIT(COMMAND_DEFENSE_POSITION) | MASK_BIT(COMMAND_ATTACK_POSITION) |
                      MASK_BIT(COMMAND_FLIP_SUMMON) | MASK_BIT(COMMAND_SET));
    return commands;
}
