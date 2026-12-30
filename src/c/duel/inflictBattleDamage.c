#include "global.h"
#include "card_ids.h"
#include "card_types.h"
#include "characters.h"
#include "duels.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelQuote.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"

s32 FindCardInZones(enum CardId card, s32 exclude, u16 players, enum ZoneMask zones,
                    enum CardStateMask states, s32 first_only, u8 *location);
s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, s32 slot);
void SendCardToGraveyard(s32 location, CardDestination16 destination, u16 source);
void InflictDamage(s32 player, u32 amount);
void MillCards(u32 player, s32 count, u32 reason);
void RequestRandomDiscard(u32 player, u16 cause, u32 count);
void ExamDialogueShow(const char *text);
void CleanupCardActions(void);
void ProcessCardActions(void);

#define ACTIVE_STATES (STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE | STATE_IN_EFFECT)
#define FIELD_ZONES   (ZONE_MASK_MONSTER | ZONE_MASK_SPELL_TRAP | ZONE_MASK_FIELD)

/* battle damage to a player by the monster at `attacker`, and what cards do because of it */
void InflictBattleDamage(s32 player, u32 amount, u16 attacker) {
    u8 location = LOCATION_NONE;
    enum QuoteSituation quote = 0;
    s32 count, i;

    if (amount == 0) return;
    if (card_number_to_id[LOCATION_CARD(attacker).card] == CARD_GRAVEKEEPERS_VASSAL) {
        QueueActionParams(PLAYER_ACTION(OPPONENT(player), ACTION_HIGHLIGHT_CARD), attacker, 1);
        InflictDamage(player, amount);
        return;
    }
    if (player != 0) {
        u32 left;

        if (amount > (u32)Duelist[player].life_points / 2) quote = QUOTE_DAMAGED;
        left = Duelist[player].life_points - amount;
        if (left < 3000) quote = QUOTE_DAMAGED;
        if (left < 1000) {
            ClearShownQuote(QUOTE_DAMAGED);
            quote = QUOTE_DAMAGED;
        }
        if (Duelist[player].life_points <= amount) {
            quote = QUOTE_DEFEATED;
            ClearShownQuote(QUOTE_DEFEATED);
        }
        if (quote == QUOTE_DEFEATED) SayDuelQuote(SysState.duel_opponent, QUOTE_DEFEATED, NULL, NULL);
    }
    QueueActionParams(PLAYER_ACTION(player, ACTION_DAMAGE), WORD_PARAMS(amount));
    if (player != 0 && quote == QUOTE_DAMAGED)
        SayDuelQuote(SysState.duel_opponent, QUOTE_DAMAGED, NULL, NULL);
    if (SysState.duel_kind == DUEL_KIND_EXAM) {
        if (SysState.duel == 0 && !DUEL_FIELD->select.turn_player && player != 0)
            ExamDialogueShow(str_hmm_nice_attack);
    }
    Duelist[player].battle_damage += amount;
    Duelist[player].total_damage += amount;
    if (Duelist[player].life_points <= amount) return;

    count = FindCardInZones(CARD_ROBBIN_GOBLIN, LOCATION_NONE, PLAYER_MASK(OPPONENT(player)), FIELD_ZONES,
                            ACTIVE_STATES, 0, &location);
    if (count > 0 && location != LOCATION_NONE) {
        QueueActionParams(PLAYER_ACTION(OPPONENT(player), ACTION_HIGHLIGHT_CARD), location, 1);
        RequestRandomDiscard(player, 1, count);
    }
    count = FindCardInZones(CARD_BEGONE_KNAVE, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                            ACTIVE_STATES, 0, &location);
    if (count > 0 && location != LOCATION_NONE) {
        QueueActionParams(PLAYER_ACTION(player, ACTION_HIGHLIGHT_CARD), location, 1);
        CleanupCardActions();
        SendCardToGraveyard(attacker, CARD_DESTINATION_HAND, LOCATION_NONE);
        ProcessCardActions();
    }
    count = FindCardInZones(CARD_ROBBIN_ZOMBIE, LOCATION_NONE, PLAYER_MASK(OPPONENT(player)), FIELD_ZONES,
                            ACTIVE_STATES, 0, &location);
    if (count > 0 && location != LOCATION_NONE) {
        QueueActionParams(PLAYER_ACTION(OPPONENT(player), ACTION_HIGHLIGHT_CARD), location, 1);
        MillCards(player, count, 1);
    }
    count = CountLinkedCardsNamed(attacker, CARD_CESTUS_OF_DAGLA, 1, MASK_BIT(CARD_LINK_EQUIP));
    if (count > 0) {
        for (i = 0; i < 5; i++) {
            s32 equip = GetCardLocationAtSlot(OPPONENT(player), ZONE_SPELL_TRAP, i);

            if (equip != LOCATION_NONE &&
                card_number_to_id[LOCATION_CARD(equip).card] == CARD_CESTUS_OF_DAGLA) {
                QueueActionParams(PLAYER_ACTION(OPPONENT(player), ACTION_HIGHLIGHT_CARD), (u16)equip, 1);
                break;
            }
        }
        for (; count != 0; count--) GainLifePoints(OPPONENT(player), amount);
    }
    if (LOCATION_CARD(attacker).race == TYPE_BEAST) {
        count = FindCardInZones(CARD_POISON_FANGS, LOCATION_NONE, PLAYER_MASK(OPPONENT(player)),
                                ZONE_MASK_SPELL_TRAP, ACTIVE_STATES, 0, &location);
        if (count > 0 && location != LOCATION_NONE) {
            QueueActionParams(PLAYER_ACTION(player, ACTION_HIGHLIGHT_CARD), location, 1);
            InflictDamage(player, count * 500);
        }
    }
    if (card_number_to_id[LOCATION_CARD(attacker).card] == CARD_BLOOD_SUCKER) {
        QueueActionParams(PLAYER_ACTION(player, ACTION_HIGHLIGHT_CARD), attacker, 1);
        MillCards(player, 1, 1);
    }
}
