#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"
#include "structs/DuelCard.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"

s32 CountCardInZones(enum CardId, s32, u16, enum ZoneMask, enum CardStateMask, s32);
s32 CountOtherTributableMonsters(u32 player, u32 except, enum TributeFor tribute_for, u32 source);
void RequestTribute(u32 player, u32 except, enum TributeFor tribute_for, u32 source);
void SetTargetSelectRequest(u32 player, enum TargetRequest request, u32 card, u32 source);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, s32 slot);
void QueueHighlightCard(u32 player, u32 location);
void QueueActionParam(u16 action, u16 param);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void MillCards(u32 player, s32 count, u32 reason);
void PayLifePoints(u32 player, u32 amount);
s32 HalveLifePoints(s32 points);

#define ACTIVE_STATES (STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT)

/* the attacker may not attack: back to choosing one */
#define REFUSE_ATTACK()                                                                      \
    {                                                                                        \
        QueueActionParam(PLAYER_ACTION(player, ACTION_FORBID_ATTACK), BattleState.attacker); \
        DUEL_FIELD->select.phase_step = BATTLE_PHASE_CHOOSE_ATTACKER;                        \
        DUEL_FIELD->select.phase_substep = 0;                                                \
        return 0;                                                                            \
    }
#define MARK_DECLARED() \
    QueueActionParams(ACTION_SET_CARD_FLAG, BattleState.attacker, CARD_FLAG_ATTACK_DECLARED)
/* the first `id` in the player's Spell & Trap Zones lights up */
#define HIGHLIGHT_FIRST(id)                                                                       \
    for (i = 0; i < 5; i++) {                                                                     \
        s32 location = GetCardLocationAtSlot(player, ZONE_SPELL_TRAP, i);                         \
                                                                                                  \
        if (location != LOCATION_NONE && card_number_to_id[LOCATION_CARD(location).card] == id) { \
            QueueHighlightCard(player, location);                                                 \
            break;                                                                                \
        }                                                                                         \
    }

/* step of the Battle Phase: what must be paid for the attack, by the cards in play and by the attacker itself */
u16 ResolveAttackDeclaration(s32 player) {
    s32 count, i;

    switch (DUEL_FIELD->select.phase_substep) {
        case 0:
            count = CountCardInZones(CARD_GRAVEKEEPERS_SERVANT, LOCATION_NONE, PLAYER_MASK(OPPONENT(player)),
                                     ZONE_MASK_SPELL_TRAP, ACTIVE_STATES, 0);
            if (count > 0) {
                HIGHLIGHT_FIRST(CARD_GRAVEKEEPERS_SERVANT);
                if (Duelist[player].deck_count < count) REFUSE_ATTACK();
                MillCards(player, count, 1);
            }
            count = CountCardInZones(CARD_TOLL, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                                     ACTIVE_STATES, 0);
            if (count > 0) {
                HIGHLIGHT_FIRST(CARD_TOLL);
                if ((u32)Duelist[player].life_points < count * 500) REFUSE_ATTACK();
                PayLifePoints(player, count * 500);
            }
            switch (card_number_to_id[LOCATION_CARD(BattleState.attacker).card]) {
                case CARD_MANGA_RYU_RAN:
                case CARD_TOON_MERMAID:
                case CARD_TOON_SUMMONED_SKULL:
                case CARD_BLUE_EYES_TOON_DRAGON:
                    if (!TestCardFlagAt(BattleState.attacker, CARD_FLAG_ATTACK_DECLARED)) {
                        if ((u32)Duelist[player].life_points < 500) REFUSE_ATTACK();
                        MARK_DECLARED();
                        PayLifePoints(player, 500);
                    }
                    return 1;
                case CARD_DARK_ELF:
                    if (!TestCardFlagAt(BattleState.attacker, CARD_FLAG_ATTACK_DECLARED)) {
                        if ((u32)Duelist[player].life_points < 1000) REFUSE_ATTACK();
                        MARK_DECLARED();
                        PayLifePoints(player, 1000);
                    }
                    return 1;
                case CARD_PANTHER_WARRIOR:
                case CARD_INSECT_QUEEN:
                    if (!TestCardFlagAt(BattleState.attacker, CARD_FLAG_ATTACK_DECLARED)) {
                        if (CountOtherTributableMonsters(player, BattleState.attacker, TRIBUTE_FOR_EFFECT,
                                                         BattleState.attacker) == 0)
                            REFUSE_ATTACK();
                        MARK_DECLARED();
                        RequestTribute(player, BattleState.attacker, TRIBUTE_FOR_EFFECT,
                                       BattleState.attacker);
                        return 1;
                    }
                    break;
                case CARD_JIRAI_GUMO:
                    if (!TestCardFlagAt(BattleState.attacker, CARD_FLAG_ATTACK_DECLARED)) {
                        SetTargetSelectRequest(player, REQUEST_COIN_CALL, 0, 0);
                        MARK_DECLARED();
                        DUEL_FIELD->select.phase_substep = 20;
                        return 0;
                    }
                    break;
            }
            MARK_DECLARED();
            return 1;
        case 10:
            RequestTribute(player, BattleState.attacker, TRIBUTE_FOR_EFFECT, BattleState.attacker);
            return 1;
        case 20:
            if (DUEL_FIELD->select.answers[0] == 0) /* called wrong */
                PayLifePoints(player, HalveLifePoints(Duelist[player].life_points));
            MARK_DECLARED();
            return 1;
    }
    return 1;
}

/* no caller */
s32 AttackDeclarationStub(void) {
    return 1;
}
