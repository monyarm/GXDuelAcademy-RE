#include "global.h"
#include "characters.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Announcement.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"

s32 ReloadDuelField(void);
s32 FadeInDuelDisplay(void);
void QueueAction(u16 action);
void QueueActionParams(u16 action, u16 a, u16 b);
void QueueActionParams3(u16 action, u16 a, u16 b, u16 c);
s32 DrawCards(s32 player, s32 count);
s32 FindEmptySpellTrapZone(u32 player);
void ActionMoveCard(u32 location, u32 settings);
void QueueShowSummonFromHand(u32 player, u32 location);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u16 by);
void MoveCardToGraveyard(u32 player, u32 location, u16 reason);
void RecordSpecialSummon(u32 player, u32 location, u32 defense, u32 face_up, enum SummonFlags flags);
void QueueLinkCardOrZone(u32 player, u32 card, u32 target, enum CardLink kind);
u16 BeginBattlePhaseStep(u32 player);
void ReplaceMonsterOrSpellInTemplate(const char *template, const char *card, const char *other);
void EvaluateBattle(u32 player, u16 zero_atk);

/* locations of the cards of demo_cyber_end_setup_2 */
#define POWER_BOND       LOCATION(0, 4)
#define CYBER_DRAGON_1   LOCATION(0, 5)
#define CYBER_DRAGON_2   LOCATION(0, 7)
#define CYBER_DRAGON_3   LOCATION(0, 9)
#define CYBER_END_DRAGON LOCATION(0, 10)

#define NEXT_STEP() DUEL_FIELD->select.phase_state++

/* the duel of Zane against Dimitri, which plays by itself; 1 at the end */
s32 RunCyberEndDemoScript(void) {
    switch (DUEL_FIELD->select.phase_state) {
        case 0:
            if (ReloadDuelField()) NEXT_STEP();
            return 0;
        case 1:
            if (FadeInDuelDisplay()) NEXT_STEP();
            return 0;
        case 2:
            DUEL_FIELD->select.turn_player = 1;
            QueueActionParams(ACTION_PLAYER_1 | ACTION_DRAW, 0, 5);
            QueueActionParams(ACTION_DRAW, 0, 5);
            QueueAction(ACTION_START_DUEL);
            NEXT_STEP();
            return 0;
        case 3:
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_DRAW_PHASE);
            AnnounceMove(&demo_cyber_end_lines[0]);
            DrawCards(1, 1);
            NEXT_STEP();
            return 0;
        case 4:
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_STANDBY_PHASE);
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_MAIN_PHASE_1);
            AnnounceMove(&demo_cyber_end_lines[1]);
            NEXT_STEP();
            return 0;
        case 5:
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_END_PHASE);
            QueueAction(ACTION_PLAYER_1 | ACTION_FINISH_TURN);
            QueueAction(ACTION_PLAYER_1 | ACTION_SHOW_TURN_PASS);
            NEXT_STEP();
            return 0;
        case 6:
            DUEL_FIELD->select.turn_player = 0;
            DUEL_FIELD->select.turn++;
            QueueAction(ACTION_BEGIN_TURN);
            NEXT_STEP();
            return 0;
        case 7:
            QueueAction(ACTION_ENTER_DRAW_PHASE);
            AnnounceMove(&demo_cyber_end_lines[2]);
            DrawCards(0, 1);
            NEXT_STEP();
            return 0;
        case 8:
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_STANDBY_PHASE);
            QueueAction(ACTION_PLAYER_1 | ACTION_ENTER_MAIN_PHASE_1);
            Duelist[0].has_used_spell_trap = 1;
            NEXT_STEP();
            return 0;
        case 9:
            DUEL_FIELD->select.duel_music_enabled = 1;
            ActionMoveCard(POWER_BOND, CARD_PLACE(0, ZONE_SPELL_TRAP, FindEmptySpellTrapZone(0), 1, 0));
            QueueActionParams(ACTION_REFRESH_SELECTED_CARD, POWER_BOND, 1);
            AnnounceMove(&demo_cyber_end_lines[3]);
            QueueShowSummonFromHand(0, POWER_BOND);
            NEXT_STEP();
            return 0;
        case 10:
            AnnounceMove(&demo_cyber_end_lines[4]);
            CleanupCardActions();
            SendCardToGraveyard(CYBER_DRAGON_1, CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
            SendCardToGraveyard(CYBER_DRAGON_2, CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
            SendCardToGraveyard(CYBER_DRAGON_3, CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
            ProcessCardActions();
            NEXT_STEP();
            return 0;
        case 11:
            AnnounceMove(&demo_cyber_end_lines[5]);
            NEXT_STEP();
            return 0;
        case 12:
            RecordSpecialSummon(0, CYBER_END_DRAGON, 0, 1, SUMMON_PROPER);
            NEXT_STEP();
            return 0;
        case 13:
            QueueLinkCardOrZone(0, POWER_BOND, CYBER_END_DRAGON, CARD_LINK_POWER_BOND);
            MoveCardToGraveyard(0, POWER_BOND, LOCATION_NONE);
            QueueAction(ACTION_REFRESH_ALL_CARD_STATS);
            QueueActionParams(ACTION_REFRESH_SELECTED_CARD, CYBER_END_DRAGON, 1);
            DUEL_FIELD->select.phase_frames = 6;
            NEXT_STEP();
            return 0;
        case 14:
            AnnounceMove(&demo_cyber_end_lines[DUEL_FIELD->select.phase_frames]);
            DUEL_FIELD->select.phase_frames++;
            if (DUEL_FIELD->select.phase_frames < 10u) return 0;
            DUEL_FIELD->select.phase_step = 0;
            DUEL_FIELD->select.phase_substep = 0;
            NEXT_STEP();
            return 0;
        case 15:
            if (BeginBattlePhaseStep(0)) {
                DUEL_FIELD->select.phase_substep = 0;
                DUEL_FIELD->select.phase_frames = 0;
                NEXT_STEP();
            }
            return 0;
        case 16:
            AnnounceMove(&demo_cyber_end_lines[10]);
            BattleState.direct_attack = 1;
            BattleState.attacker = CYBER_END_DRAGON;
            QueueActionParams(ACTION_REFRESH_SELECTED_CARD, CYBER_END_DRAGON, 1);
            QueueActionParams(ACTION_ATTACK_DIRECTLY, CYBER_END_DRAGON, 1);
            NEXT_STEP();
            return 0;
        case 17:
            ReplaceMonsterOrSpellInTemplate(demo_cyber_end_lines[11].text, NULL, NULL);
            QueueActionParams3(ACTION_SHOW_CUT_IN, CHARACTER_ZANE, WORD_PARAMS(DuelState.message));
            EvaluateBattle(0, 0);
            NEXT_STEP();
            return 0;
        case 18:
            QueueActionParams(ACTION_OPEN_BATTLE_DISPLAY, BattleState.attacker, BattleState.target);
            NEXT_STEP();
            return 0;
        case 19:
            QueueActionParams3(ACTION_RUN_BATTLE_DISPLAY, 8000, 0,
                               BATTLE_SHOWS_CARD | BATTLE_SHOWS_DAMAGE << 8);
            NEXT_STEP();
            return 0;
        case 20:
            DUEL_FIELD->select.duel_music_enabled = 0;
            AnnounceMove(&demo_cyber_end_lines[12]);
            QueueActionParams(ACTION_PLAYER_1 | ACTION_DAMAGE, 8000, 0);
            NEXT_STEP();
            return 0;
        case 21:
            NEXT_STEP();
            return 0;
    }
    return 1;
}
