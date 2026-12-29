#include "global.h"
#include "structs/Duelist.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "characters.h"
#include "duels.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"
#include "structs/DuelProgress.h"
#include "structs/DuelState.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"

void AskQuestion(const char *text);
void AskYesOrNoQuestion(const char *text);
s32 CanAttackDirectly(u32 player, u16 location);
s32 CanAttackMonster(u16 attacker, u16 target);
void ClearShownQuote(enum QuoteSituation situation);
s32 CountMonsters(u32 player);
s32 CountMonstersLinkedTo(u32 player, u16 card);
u32 FindMonsterLinkedTo(u32 player, u16 card);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, u32 index);
const char *GetCardName(u32 location);
s32 PickFieldLocation(enum PickMask mask);
void PlaySfx(enum Sound sound);
void QueueHighlightCard(u32 player, u32 location);
void SayDuelQuote(enum Character character, enum QuoteSituation situation, const char *card,
                  const char *other);
void SetTargetSelectRequest(u32 player, enum TargetRequest request, u32 card, u32 source);

/* step 2 of the Battle Phase: what the attacker attacks */
u16 DeclareAttack(s32 player) {
    s32 i;

    if (CountMonsters(1 - player) == 0) {
        BattleState.direct_attack = 1;
        BattleState.target = LOCATION_NONE;
    }
    if (card_number_to_id[LOCATION_CARD(BattleState.attacker).card] == CARD_INABA_WHITE_RABBIT) {
        BattleState.direct_attack = 1;
        BattleState.target = LOCATION_NONE;
    }
    if (BattleState.direct_attack) {
        if (player) {
            s32 says_quote = 0;
            if (DuelState.quote_cards[QUOTE_DIRECT_ATTACK] == BattleState.attacker) says_quote = 1;
            if (LOCATION_CARD(BattleState.attacker).atk > 2000u) says_quote = 1;
            if ((u32)Duelist[0].life_points < LOCATION_CARD(BattleState.attacker).atk) {
                ClearShownQuote(QUOTE_DIRECT_ATTACK);
                says_quote = 1;
            }
            if (says_quote)
                SayDuelQuote(SysState.duel_opponent, QUOTE_DIRECT_ATTACK, GetCardName(BattleState.attacker),
                             NULL);
        }
        QueueActionParams(PLAYER_ACTION(player, ACTION_ATTACK_DIRECTLY), BattleState.attacker, 1);
        return 1;
    }
    switch (DUEL_FIELD->select.phase_substep) {
        case 0:
            if (CanAttackDirectly(player, BattleState.attacker)) {
                DUEL_FIELD->select.phase_substep = 10;
                return 0;
            }
            /* cut: Ring of Magnetism, the monster with it has to be attacked */
            if (CountMonstersLinkedTo(1 - player, CARD_ORD_4888) > 0) {
                for (i = 0; i < 5; i++) {
                    s32 location = GetCardLocationAtSlot(1 - player, ZONE_SPELL_TRAP, i);
                    if (location != LOCATION_NONE &&
                        card_number_to_id[LOCATION_CARD(location).card] == CARD_ORD_4888) {
                        QueueHighlightCard(1 - player, location);
                        break;
                    }
                }
                if (CountMonstersLinkedTo(1 - player, CARD_ORD_4888) == 1) {
                    BattleState.target = FindMonsterLinkedTo(1 - player, CARD_ORD_4888);
                    DUEL_FIELD->select.phase_substep = 4;
                } else if (player) {
                    BattleState.target = FindMonsterLinkedTo(1 - player, CARD_ORD_4888);
                    DUEL_FIELD->select.phase_substep = 4;
                } else {
                    DUEL_FIELD->select.phase_substep = 20;
                }
                return 0;
            }
            DUEL_FIELD->select.phase_substep++;
        case 1:
            if (player) {
                if (BattleState.target != LOCATION_NONE &&
                    CanAttackMonster(BattleState.attacker, BattleState.target)) {
                    DUEL_FIELD->select.phase_substep = 3;
                    return 0;
                }
                QueueActionParam(PLAYER_ACTION(player, ACTION_FORBID_ATTACK), BattleState.attacker);
                DUEL_FIELD->select.phase_step = BATTLE_PHASE_CHOOSE_ATTACKER;
                DUEL_FIELD->select.phase_substep = 0;
                return 0;
            }
            AskQuestion(str_select_opponents_monster_to_attack);
            DUEL_FIELD->select.phase_substep++;
            return 0;
        case 2:
            if (PickFieldLocation(PICK_OPPONENT(PICK_MONSTER))) {
                u8 target = DUEL_FIELD->select.picked_location;
                if (CanAttackMonster(BattleState.attacker, target)) {
                    PlaySfx(SOUND_CONFIRM);
                    BattleState.target = target;
                    DUEL_FIELD->select.phase_substep++;
                    return 0;
                }
                PlaySfx(SOUND_ERROR);
            }
            if (SysState.keys_pressed & KEY_B) {
                if (BattleState.attack_again) {
                    PlaySfx(SOUND_CANCEL);
                    DUEL_FIELD->select.phase_substep = 3;
                    DUEL_FIELD->select.phase_step = BATTLE_PHASE_ATTACK_AGAIN;
                } else {
                    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_CARD_STATS), BattleState.attacker);
                    PlaySfx(SOUND_CANCEL);
                    DUEL_FIELD->select.phase_substep = 0;
                    DUEL_FIELD->select.phase_step = BATTLE_PHASE_CHOOSE_ATTACKER;
                }
            }
            return 0;
        case 3:
            if (!BattleState.direct_attack) {
                QueueActionParams(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), BattleState.target, 1);
                if (player && LOCATION_CARD(BattleState.target).face_up)
                    SayDuelQuote(SysState.duel_opponent, QUOTE_ATTACK, GetCardName(BattleState.attacker),
                                 GetCardName(BattleState.target));
            }
            DUEL_FIELD->select.phase_substep++;
            return 0;
        case 4:
            QueueActionParams(PLAYER_ACTION(player, ACTION_ATTACK_MONSTER), BattleState.attacker,
                              BattleState.target);
            return 1;
        /* a monster that can attack directly: whether it does */
        case 10:
            if (player) {
                PromptState.answer = 1;
                DUEL_FIELD->select.phase_substep++;
                return 0;
            }
            if (DuelProgress.demo && SysState.duel == CYBER_END_DUEL) {
                PromptState.answer = 1;
                DUEL_FIELD->select.phase_substep++;
                return 0;
            }
            AskYesOrNoQuestion(str_this_monster_can_attack_opponents_lp_directly);
            DUEL_FIELD->select.phase_substep++;
            return 0;
        case 11:
            if (PromptState.answer) {
                BattleState.direct_attack = 1;
                QueueActionParams(PLAYER_ACTION(player, ACTION_ATTACK_DIRECTLY), BattleState.attacker, 1);
                return 1;
            }
            DUEL_FIELD->select.phase_substep = 2;
            return 0;
        case 20:
            SetTargetSelectRequest(1 - player, REQUEST_MAGIC_ARM_SHIELD_TARGET, 0, 0);
            DUEL_FIELD->select.phase_substep++;
            return 0;
        case 21:
            BattleState.target = DUEL_FIELD->select.answers[0];
            DUEL_FIELD->select.phase_substep = 3;
            return 0;
    }
    return 1;
}
