#include "global.h"
#include "characters.h"
#include "game/card.h"
#include "game/card_commands.h"
#include "game/duel.h"
#include "structs/AiState.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelQuote.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "audio_ids.h"
#include "structs/MonsterRecord.h"

s32 RunAiBattlePhase(void);
void QueueAction(u16 action);
void QueueActionParams(u16 action, u16 a, u16 b);
s32 FindEmptySpellTrapZone(u32 player);
void ActionMoveCard(u32 location, u32 settings);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
void RecordNormalSummon(u32 player, s32 location, u32 tributes, u16 face_up);
s32 DrawCards(s32 player, s32 count);
void RunCardCommand(void);
u16 RunFieldCommands(u32 timing, struct CardEffectArgs *trigger);
u16 BeginBattlePhaseStep(u32 player);
u16 ChooseAttacker(u32 player);
u16 RunBattleSteps(u32 player);
const char *GetCardName(u16 location);

/* locations of the cards of demo_cyber_end_setup */
#define CHANGE_OF_HEART          LOCATION(0, 6)
#define TOON_WORLD               LOCATION(1, 2)
#define TOON_GOBLIN_ATTACK_FORCE LOCATION(1, 3)

#define NEXT_STEP() DUEL_FIELD->select.phase_state++

/* the demo of a duel against Beauregard: the opponent's turn plays by itself, then the player has to take
   Toon Goblin Attack Force with Change of Heart and attack with it; 1 at the end */
s32 RunGoblinDemoScript(void) {
    s32 i;

    switch (DUEL_FIELD->select.phase_state) {
        case 0:
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_MAIN_PHASE_1);
            NEXT_STEP();
            return 0;
        case 1:
            AiState.step = 0;
            DUEL_FIELD->select.phase_frames = 0;
            NEXT_STEP();
        case 2:
            if (RunAiBattlePhase()) NEXT_STEP();
            return 0;
        case 3:
            ActionMoveCard(TOON_WORLD, CARD_PLACE(1, ZONE_SPELL_TRAP, FindEmptySpellTrapZone(1), 1, 0));
            NEXT_STEP();
            return 0;
        case 4:
            TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(1, 0, ORIGIN_HAND, TOON_WORLD), 0);
            NEXT_STEP();
            return 0;
        case 5:
            SayDuelQuote(CHARACTER_JADEN, QUOTE_SUMMON, GetCardName(TOON_GOBLIN_ATTACK_FORCE), NULL);
            NEXT_STEP();
            return 0;
        case 6:
            RecordNormalSummon(1, TOON_GOBLIN_ATTACK_FORCE, NO_TRIBUTES, 1);
            NEXT_STEP();
            return 0;
        case 7:
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_END_PHASE);
            QueueAction(ACTION_PLAYER_1 | ACTION_FINISH_TURN);
            QueueAction(ACTION_PLAYER_1 | ACTION_SHOW_TURN_PASS);
            NEXT_STEP();
            return 0;
        case 8:
            SayDuelQuote(CHARACTER_SYRUS, QUOTE_END_TURN, NULL, NULL);
            NEXT_STEP();
            return 0;
        case 9:
            DUEL_FIELD->select.turn_player = 0;
            DUEL_FIELD->select.turn++;
            QueueAction(ACTION_BEGIN_TURN);
            NEXT_STEP();
            return 0;
        case 10:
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
            Duelist[0].summon_limits |= SUMMON_LIMIT_NORMAL;
            Duelist[0].has_used_spell_trap = 1;
            NEXT_STEP();
            return 0;
        case 11:
            if (DUEL_FIELD->select.command_running) {
                RunCardCommand();
                return 0;
            }
            switch (RunFieldCommands(TIMING_UNK_0 | TIMING_FREE, NULL)) {
                case 2:
                    switch (DuelState.command) {
                        case COMMAND_DEFENSE_POSITION:
                            PlaySfx(SOUND_ERROR);
                            return 0;
                    }
                    DUEL_FIELD->select.command_running = 1;
                    DUEL_FIELD->select.command_step = 0;
                    DUEL_FIELD->select.summon_cost_step = 0;
                    DUEL_FIELD->select.summon_cost_paid = 0;
                    return 0;
                case 1:
                    if (LOCATION_CARD(TOON_GOBLIN_ATTACK_FORCE).zone & LOCATION_PLAYER_BIT) {
                        switch (LOCATION_CARD(CHANGE_OF_HEART).zone & 0x7F) {
                            case ZONE_HAND:
                                ActionMoveCard(CHANGE_OF_HEART, CARD_PLACE(0, ZONE_SPELL_TRAP,
                                                                           FindEmptySpellTrapZone(0), 1, 0));
                                break;
                            case ZONE_SPELL_TRAP:
                                QueueActionParam(ACTION_FLIP_CARD, CHANGE_OF_HEART);
                                break;
                        }
                        TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(0, 0, ORIGIN_HAND, CHANGE_OF_HEART),
                                                         0);
                        return 0;
                    }
                    DUEL_FIELD->select.phase_step = 0;
                    DUEL_FIELD->select.phase_substep = 0;
                    DUEL_FIELD->select.phase_frames = 0;
                    NEXT_STEP();
                    return 0;
            }
            return 0;
        case 12:
            if (BeginBattlePhaseStep(0)) {
                DUEL_FIELD->select.phase_substep = 0;
                DUEL_FIELD->select.phase_frames = 0;
                NEXT_STEP();
            }
            return 0;
        case 13:
            if (ChooseAttacker(0)) {
                BattleState.direct_attack = 1;
                QueueActionParams(ACTION_ATTACK_DIRECTLY, BattleState.attacker, 1);
                QueueActionParams(ACTION_SET_CARD_FLAG, BattleState.attacker, CARD_FLAG_ATTACK_DECLARED);
                for (i = 0; i <= 4; i++) BattleState.monsters[i] = DUEL_FIELD->select.field[1][i];
                DUEL_FIELD->select.phase_frames = 0;
                NEXT_STEP();
                BattleState.step = 0;
                BattleState.substep = 0;
                BattleState.unused_C[0] = 0;
                BattleState.unused_C[1] = 0;
            }
            return 0;
        case 14:
            DUEL_FIELD->select.duel_music_enabled = 0;
            return RunBattleSteps(0);
    }
    return 1;
}
