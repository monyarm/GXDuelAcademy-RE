#include "global.h"
#include "audio_ids.h"
#include "characters.h"
#include "game/card.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "structs/AiState.h"
#include "structs/AiWork.h"
#include "structs/Announcement.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelQuote.h"
#include "structs/Duelist.h"

void QueueAction(u16 action);
void QueueActionParam(u16 action, u16 param);
void QueueActionParams(u16 action, u16 a, u16 b);
s32 DrawCards(s32 player, s32 count);
s32 FindEmptySpellTrapZone(u32 player);
void ActionMoveCard(u32 location, u32 settings);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
void PlayMusic(enum Music song);
s32 RunAiBattlePhase(void);
void RunCardCommand(void);
u16 RunFieldCommands(u32 timing, struct CardEffectArgs *trigger);
u16 RunBattleSteps(u32 player);

/* locations of the cards of demo_power_bond_setup */
#define POLYMERIZATION LOCATION(0, 4)
#define THUNDER_GIANT  LOCATION(0, 5)
#define GYROID         LOCATION(1, 0)
#define STEAMROID      LOCATION(1, 1)
#define SYRUS_FUSION   LOCATION(1, 2)
#define STEAM_GYROID   LOCATION(1, 4)

#define NEXT_STEP() DUEL_FIELD->select.phase_state++

/* the demo of a duel against Syrus: the opponent's turn plays by itself, then the player has to summon
   Elemental Hero Thunder Giant with Polymerization and attack with it; 1 at the end */
s32 RunPowerBondDemoScript(void) {
    switch (DUEL_FIELD->select.phase_state) {
        case 0:
            AnnounceMove(&demo_power_bond_lines[0]);
            NEXT_STEP();
            return 0;
        case 1:
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_DRAW_PHASE);
            DrawCards(1, 1);
            DUEL_FIELD->select.phase_frames = 1;
            NEXT_STEP();
            return 0;
        case 2:
            AnnounceMove(&demo_power_bond_lines[DUEL_FIELD->select.phase_frames]);
            switch (DUEL_FIELD->select.phase_frames) {
                case 1:
                    DUEL_FIELD->select.duel_music_enabled = 0;
                    PlayMusic(MUSIC_ADVICE_DUEL);
                    break;
            }
            DUEL_FIELD->select.phase_frames++;
            if (DUEL_FIELD->select.phase_frames < 8u) return 0;
            NEXT_STEP();
            return 0;
        case 3:
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_STANDBY_PHASE);
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_MAIN_PHASE_1);
            AnnounceMove(&demo_power_bond_lines[8]);
            NEXT_STEP();
            return 0;
        case 4:
            AnnounceMove(&demo_power_bond_lines[9]);
            NEXT_STEP();
            return 0;
        case 5:
            ActionMoveCard(SYRUS_FUSION, CARD_PLACE(1, ZONE_SPELL_TRAP, FindEmptySpellTrapZone(1), 1, 0));
            NEXT_STEP();
            return 0;
        case 6:
            DUEL_FIELD->select.duel_music_enabled = 1;
            AiWork.planned_summon.materials[0] = GYROID;
            AiWork.planned_summon.materials[1] = STEAMROID;
            AiWork.planned_summon.location = STEAM_GYROID;
            TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(1, 0, ORIGIN_HAND, SYRUS_FUSION), 0);
            NEXT_STEP();
            return 0;
        case 7:
            AiState.step = 0;
            DUEL_FIELD->select.phase_frames = 0;
            NEXT_STEP();
        case 8:
            if (RunAiBattlePhase()) NEXT_STEP();
            return 0;
        case 9:
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_END_PHASE);
            QueueAction(ACTION_PLAYER_1 | ACTION_FINISH_TURN);
            QueueAction(ACTION_PLAYER_1 | ACTION_SHOW_TURN_PASS);
            NEXT_STEP();
            return 0;
        case 10:
            SayDuelQuote(CHARACTER_SYRUS, QUOTE_END_TURN, NULL, NULL);
            NEXT_STEP();
            return 0;
        case 11:
            DUEL_FIELD->select.turn_player = 0;
            DUEL_FIELD->select.turn++;
            QueueAction(ACTION_BEGIN_TURN);
            NEXT_STEP();
            return 0;
        case 12:
            QueueAction(ACTION_ENTER_DRAW_PHASE);
            DrawCards(0, 1);
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_STANDBY_PHASE);
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_MAIN_PHASE_1);
            Duelist[0].battle_phase_used = 0;
            Duelist[0].has_used_spell_trap = 0;
            Duelist[0].normal_summon_used = 0;
            Duelist[0].has_normal_summoned = 0;
            Duelist[0].has_special_summoned = 0;
            Duelist[0].piercing_damage = 0;
            Duelist[0].normal_summon_used = 1;
            Duelist[0].summon_limits |= SUMMON_LIMIT_NORMAL;
            Duelist[0].has_used_spell_trap = 1;
            NEXT_STEP();
            return 0;
        case 13:
            if (DUEL_FIELD->select.command_running) {
                RunCardCommand();
                return 0;
            }
            switch (RunFieldCommands(TIMING_UNK_0 | TIMING_FREE, NULL)) {
                case 2:
                    DUEL_FIELD->select.command_running = 1;
                    DUEL_FIELD->select.command_step = 0;
                    DUEL_FIELD->select.summon_cost_step = 0;
                    DUEL_FIELD->select.summon_cost_paid = 0;
                    return 0;
                case 1:
                    if ((LOCATION_CARD(THUNDER_GIANT).zone & 0x7F) == ZONE_FUSION_DECK) {
                        switch (LOCATION_CARD(POLYMERIZATION).zone & 0x7F) {
                            case ZONE_HAND:
                                ActionMoveCard(POLYMERIZATION, CARD_PLACE(0, ZONE_SPELL_TRAP,
                                                                          FindEmptySpellTrapZone(0), 1, 0));
                                break;
                            case ZONE_SPELL_TRAP:
                                QueueActionParam(ACTION_FLIP_CARD, POLYMERIZATION);
                                break;
                        }
                        TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(0, 0, ORIGIN_HAND, POLYMERIZATION),
                                                         0);
                        return 0;
                    }
                    if ((LOCATION_CARD(STEAM_GYROID).zone & 0x7F) == ZONE_MONSTER) {
                        QueueActionParam(ACTION_REFRESH_SELECTED_CARD, THUNDER_GIANT);
                        TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(0, 0, ORIGIN_MONSTER, THUNDER_GIANT),
                                                         0);
                        return 0;
                    }
                    DUEL_FIELD->select.phase_step = 0;
                    DUEL_FIELD->select.phase_substep = 0;
                    NEXT_STEP();
                    return 0;
            }
            return 0;
        case 14:
            QueueActionParams(ACTION_ALLOW_ATTACKS, 1, 0);
            QueueAction(ACTION_ENTER_BATTLE_PHASE);
            QueueActionParam(ACTION_REFRESH_SELECTED_CARD, THUNDER_GIANT);
            QueueActionParams(ACTION_ATTACK_DIRECTLY, THUNDER_GIANT, 1);
            QueueActionParams(ACTION_SET_CARD_FLAG, THUNDER_GIANT, CARD_FLAG_ATTACK_DECLARED);
            BattleState.direct_attack = 1;
            BattleState.attacker = THUNDER_GIANT;
            BattleState.step = 0;
            BattleState.substep = 0;
            NEXT_STEP();
            return 0;
        case 15:
            DUEL_FIELD->select.duel_music_enabled = 0;
            return RunBattleSteps(0);
    }
    return 1;
}
