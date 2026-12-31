#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "card_types.h"
#include "characters.h"
#include "tokens.h"
#include "game/action.h"
#include "game/bg.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/EffectContext.h"
#include "structs/SysState.h"

void ActionMoveCard(u32 location, u32 place);
void QueueActionParams(enum Action action, u16 a, u16 b);
s32 CanActivateOnEvent(u32 player, u32 location, u16 event);
u16 CardMatchesFilter(u32 location, enum CardId card, enum ZoneMask zones, u32 states);
s32 CountCardInZones(enum CardId, s32, u16, enum ZoneMask, enum CardStateMask, s32);
s32 FindEquippedUnion(s32 location);
void FreeBlockedZones(s32 location);
s32 GetLinkedSpellTrap(s32 location);
void InflictDamage(u32 player, u32 amount);
u16 IsCardMoveQueued(u32 location);
void ProcessMovedCardEffects(void);
void QueueShowSummonFromHand(u32 player, u32 location);
void SayDuelQuote(enum Character character, enum QuoteSituation situation, const char *card,
                  const char *monster);
const char *GetCardName(u32 location);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u16 by);
s32 SwitchControl(u32 location, u32 taken_zones);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void TriggerCardEffectEvent(u32 player, u32 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
s32 TriggerMajiGirePandaEffect(u32 location);
s32 TryTriggerCardEffect(u32 trigger, u32 value);

#define NUMBER(location)         card_number_to_id[LOCATION_CARD(location).card]
#define FIELD_CARD(player, zone) DUEL_FIELD->select.field[player][zone]
#define CONTROLLER(location)     LOCATION_PLAYER(LOCATION_CARD(location).zone)
#define ZONE_OF(location)        PLACE_ZONE(LOCATION_CARD(location).zone)
#define IS_TOKEN(location)       IS_TOKEN_SLOT_U32(LOCATION_SLOT(location))
#define WITH_ZONE(location)      LocationAndZone(location, LOCATION_CARD(location).zone)
#define SENT_TRIGGER(player) \
    EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD, ORIGIN_GRAVEYARD, location)
#define TRIGGER_SENT(player) \
    TryTriggerCardEffect(SENT_TRIGGER(player), HALVES(WITH_ZONE(location), WITH_ZONE(by)))

/* bits of sphinxes[player]: which of the monsters that call Theinen the Great Sphinx were destroyed, and that it came */
#define ANDRO_SPHINX_DESTROYED  1
#define SPHINX_TELEIA_DESTROYED 2
#define THEINEN_TRIGGERED       4
#define BOTH_DESTROYED          (ANDRO_SPHINX_DESTROYED | SPHINX_TELEIA_DESTROYED)

static inline u16 AreQuotesShown(u32 mask) {
    return DuelState.shown_quotes & mask;
}

static inline u16 GetBattledWith(s32 location) {
    return LOCATION_CARD(location).battled_with;
}

/* carries out the queued card moves and triggers the effects of what was destroyed, sent away or removed */
void ProcessCardActions(void) {
    u16 graveyard_counts[2], removed_counts[2], hand_counts[2], taken_zones[2];
    u8 sphinxes[2], from_hand[2], to_graveyard[2], monsters_lost[2], monsters_sent[2], removed[2],
        fire_lost[2];
    s32 i;
    s32 beast = LOCATION_NONE;
    s32 beast_destroyed = 0;
    s32 destroyed = 0;
    s32 in_battle = 0;
    s32 sent = 0;
    s32 last = LOCATION_NONE;
    s32 last_by = LOCATION_NONE;
    s32 j, k, m;
    u8 count;

    for (i = 0; i < 2; i++) {
        graveyard_counts[i] = Duelist[i].graveyard_count;
        removed_counts[i] = Duelist[i].removed_count;
        hand_counts[i] = Duelist[i].hand_count;
        sphinxes[i] = 0;
        from_hand[i] = 0;
        to_graveyard[i] = 0;
        monsters_lost[i] = 0;
        monsters_sent[i] = 0;
        removed[i] = 0;
        fire_lost[i] = 0;
        taken_zones[i] = 0;
        for (j = 0; j < 5; j++)
            if (FIELD_CARD(i, j) != LOCATION_NONE) taken_zones[i] |= MASK_BIT(j);
    }
    do {
        count = ActionQueue.move_count;
        ProcessMovedCardEffects();
    } while (ActionQueue.move_count != count);
    if (ActionQueue.move_count == 0) return;
    for (i = 0; i < ActionQueue.move_count; i++) {
        s32 location = ActionQueue.moved_cards[i];
        u16 flags = ActionQueue.move_flags[i];
        u16 by = ActionQueue.moved_by[i];
        s32 controller = CONTROLLER(location);
        s32 zone = ZONE_OF(location);
        s32 to_player = controller;
        s32 to_zone = zone;
        s32 index = ZONE_INDEX(LOCATION_CARD(location));
        s32 face_up = LOCATION_CARD(location).face_up;
        s32 defense = LOCATION_CARD(location).defense_position;
        s32 stays = 0;
        s32 reason;
        s32 absorbed;

        if (flags & CARD_DESTINATION_HAND) {
            to_player = LOCATION_PLAYER(location);
            to_zone = ZONE_HAND;
        }
        if (flags & CARD_MOVE_DESTROYED) {
            in_battle = 0;
            destroyed = 1;
            sent = 0;
            last = location;
            last_by = by;
            if (NUMBER(location) == CARD_EXODIA_NECROSS && ZONE_OF(location) == ZONE_MONSTER &&
                flags & (CARD_MOVE_SOURCE_SPELL | CARD_MOVE_SOURCE_TRAP))
                stays = 1;
        }
        if (flags & CARD_DESTINATION_GRAVEYARD) {
            to_player = LOCATION_PLAYER(location);
            to_zone = ZONE_GRAVEYARD;
            if (!(flags & CARD_MOVE_RESOLVED)) {
                in_battle = 0;
                destroyed = 0;
                sent = 1;
                last = location;
                last_by = by;
            }
        }
        if (flags & CARD_DESTINATION_REMOVED) {
            to_player = LOCATION_PLAYER(location);
            to_zone = ZONE_REMOVED;
        }
        if (flags & CARD_MOVE_IN_BATTLE) {
            to_zone = ZONE_NONE;
            switch (NUMBER(location)) {
                case CARD_RELINQUISHED:
                case CARD_THOUSAND_EYES_RESTRICT:
                    absorbed = GetLinkedSpellTrap(location);
                    if (absorbed != LOCATION_NONE) {
                        stays = 1;
                        QueueActionParam(ACTION_FORBID_ATTACK, location);
                        QueueActionParams(ACTION_SET_CARD_FLAG, location, CARD_FLAG_POSITION_FIXED);
                        if (NUMBER(location) == CARD_RELINQUISHED)
                            BattleState.sides[LOCATION_PLAYER(absorbed)].damage +=
                                BattleState.sides[to_player].damage;
                    }
                    break;
                case CARD_X_HEAD_CANNON:
                case CARD_Y_DRAGON_HEAD:
                case CARD_DARK_BLADE:
                case CARD_DECAYED_COMMANDER:
                case CARD_GIANT_ORC:
                case CARD_VAMPIRE_ORCHIS:
                case CARD_ORD_5590:
                case CARD_ORD_5591:
                case CARD_AITSU:
                case CARD_SOITSU:
                case CARD_INDOMITABLE_FIGHTER_LEI_LEI:
                    absorbed = FindEquippedUnion(location);
                    if (absorbed != LOCATION_NONE) stays = 1;
                    break;
                case CARD_EXODIA_NECROSS:
                    stays = 1;
                    break;
            }
        }
        if (flags & CARD_DESTINATION_DECK_TOP) {
            to_player = LOCATION_PLAYER(location);
            to_zone = ZONE_DECK;
            index = 0;
        }
        if (flags & CARD_DESTINATION_DECK_BOTTOM) {
            to_player = LOCATION_PLAYER(location);
            to_zone = ZONE_DECK;
            index = Duelist[to_player].deck_count;
        }
        switch (to_zone) {
            case ZONE_GRAVEYARD:
                index = graveyard_counts[to_player]++;
                break;
            case ZONE_REMOVED:
                index = removed_counts[to_player]++;
                break;
            case ZONE_HAND:
                index = hand_counts[to_player]++;
                break;
        }
        reason = 0;
        switch (zone) {
            case ZONE_MONSTER:
                taken_zones[controller] &= ~MASK_BIT(ZONE_INDEX(LOCATION_CARD(location)));
            case ZONE_SPELL_TRAP:
            case ZONE_FIELD:
                if (flags & CARD_MOVE_DESTROYED) reason = 1;
                if (flags & CARD_MOVE_BY_ITSELF) reason = 1;
                if (flags & CARD_MOVE_TRIBUTED) reason = 2;
        }
        if (flags & CARD_MOVE_FUSION_MATERIAL)
            QueueActionParams(ACTION_SET_CARD_FLAG, location, CARD_FLAG_UNK_4);
        if (!stays && flags) {
            ActionMoveCard(location, CARD_PLACE(to_player, to_zone & 31, index, face_up, defense) | reason);
            switch (to_zone) {
                case ZONE_GRAVEYARD:
                    if (!IS_TOKEN(location)) {

                        if (ZONE_OF(location) == ZONE_HAND) from_hand[LOCATION_PLAYER(location)]++;
                        if (ZONE_OF(location) != ZONE_REMOVED) to_graveyard[LOCATION_PLAYER(location)]++;
                        switch (ZONE_OF(location)) {
                            case ZONE_MONSTER:
                            case ZONE_NONE:
                                if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card]))
                                    monsters_lost[LOCATION_PLAYER(location)]++;
                        }
                        if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card]) &&
                            ZONE_OF(location) != ZONE_REMOVED)
                            monsters_sent[LOCATION_PLAYER(location)]++;
                    }
                    break;
                case ZONE_REMOVED:
                    if (!IS_TOKEN(location)) removed[LOCATION_PLAYER(location)]++;
                    break;
            }
        }
        switch (NUMBER(location)) {
            case CARD_SNATCH_STEAL:
                if (ZONE_OF(location) == ZONE_SPELL_TRAP &&
                    LOCATION_CARD(location).link_target != LOCATION_NONE) {
                    s32 target = LOCATION_CARD(location).link_target;

                    if (!IsCardMoveQueued(target) && ZONE_OF(target) == ZONE_MONSTER &&
                        CONTROLLER(target) == CONTROLLER(location)) {
                        s32 switched = SwitchControl(target, taken_zones[OPPONENT(CONTROLLER(target))]);

                        if (!switched) {
                            SendCardToGraveyard(target,
                                                CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD |
                                                    CARD_MOVE_BY(CONTROLLER(location) & 1),
                                                location);
                            do {
                                count = ActionQueue.move_count;
                                ProcessMovedCardEffects();
                            } while (ActionQueue.move_count != count);
                        } else taken_zones[OPPONENT(CONTROLLER(target))] |= switched;
                    }
                }
                break;
            case CARD_GROUND_COLLAPSE:
            case CARD_OJAMA_KING:
                FreeBlockedZones(location);
                break;
        }
        if (flags & CARD_MOVE_IN_BATTLE) {
            in_battle = 1;
            destroyed = 0;
            sent = 0;
            last = location;
            last_by = GetBattledWith(location);
            QueueActionParams(ACTION_SET_CARD_FLAG, location, CARD_FLAG_UNK_5);
            if (IS_TOKEN(location)) {
                if (LOCATION_CARD(location).card == TOKEN_POISONOUS_SNAKE)
                    InflictDamage(OPPONENT(controller), 500);
            } else {
                s32 other = LOCATION_CARD(location).battled_with;
                CardId16 card = NUMBER(location);

                if (card == CARD_APPRENTICE_MAGICIAN || card == CARD_D_D_ASSAILANT)
                    TryTriggerCardEffect(
                        EFFECT_TRIGGER(CONTROLLER(location), CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE,
                                       ORIGIN_MONSTER, last),
                        HALVES(WITH_ZONE(other), LocationAndZone(last, LOCATION_CARD(location).zone)));
                switch (NUMBER(other)) {
                    case CARD_ANDRO_SPHINX:
                    case CARD_SPHINX_TELEIA:
                        if (ZONE_OF(other) == ZONE_MONSTER && LOCATION_CARD(location).defense_position)
                            TryTriggerCardEffect(EFFECT_TRIGGER(CONTROLLER(other),
                                                                CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE,
                                                                ORIGIN_MONSTER, other),
                                                 HALVES(WITH_ZONE(other), WITH_ZONE(location)));
                        break;
                }
            }
            /* original mistake: a bit is the index, and the bits of two other quotes are tested */
            if (CONTROLLER(location) &&
                DuelState.quote_cards[MASK_BIT(QUOTE_MONSTER_DESTROYED)] == location &&
                !AreQuotesShown(MASK_BIT(QUOTE_EFFECT) | MASK_BIT(QUOTE_TRAP)))
                SayDuelQuote(SysState.duel_opponent, QUOTE_MONSTER_DESTROYED, GetCardName(location), NULL);
        }
        if (flags & CARD_DESTINATION_GRAVEYARD && TestCardFlagAt(location, CARD_FLAG_UNK_5) &&
            !IS_TOKEN(location)) {
            s32 other = LOCATION_CARD(location).battled_with;

            switch (NUMBER(other)) {
                case CARD_SHINATO_KING_OF_A_HIGHER_PLANE:
                    if (ZONE_OF(other) == ZONE_MONSTER && LOCATION_CARD(location).defense_position)
                        TryTriggerCardEffect(EFFECT_TRIGGER(CONTROLLER(other),
                                                            CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD,
                                                            ORIGIN_MONSTER, other),
                                             HALVES(WITH_ZONE(other), WITH_ZONE(location)));
                    break;
                case CARD_MILLENNIUM_SCORPION:
                    if (ZONE_OF(other) == ZONE_MONSTER)
                        TryTriggerCardEffect(EFFECT_TRIGGER(CONTROLLER(other),
                                                            CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD,
                                                            ORIGIN_MONSTER, other),
                                             HALVES(WITH_ZONE(other), WITH_ZONE(location)));
                    break;
            }
            switch (NUMBER(location)) {
                case CARD_THE_UNHAPPY_MAIDEN:
                case CARD_GIANT_RAT:
                case CARD_UFO_TURTLE:
                case CARD_GIANT_GERM:
                case CARD_NIMBLE_MOMONGA:
                case CARD_SHINING_ANGEL:
                case CARD_MOTHER_GRIZZLY:
                case CARD_FLYING_KAMAKIRI_1:
                case CARD_MYSTIC_TOMATO:
                case CARD_BIRDFACE:
                case CARD_KRYUEL:
                case CARD_ORD_5063:
                case CARD_TROOP_DRAGON:
                case CARD_KELDO:
                case CARD_AGIDO:
                case CARD_PYRAMID_TURTLE:
                case CARD_NEWDORIA:
                case CARD_ORD_5485:
                case CARD_ORD_5489:
                case CARD_YOMI_SHIP:
                case CARD_ORD_5654:
                case CARD_DARK_FLARE_KNIGHT:
                case CARD_GIGANTES:
                case CARD_SILPHEED:
                case CARD_ORD_6102:
                case CARD_HOWLING_INSECT:
                case CARD_MASKED_DRAGON:
                case CARD_HYENA:
                case CARD_MECHA_DOG_MARRON:
                case CARD_MINE_GOLEM:
                case CARD_KING_OF_THE_SKULL_SERVANTS:
                case CARD_UFOROID:
                case CARD_WROUGHTWEILER:
                case CARD_T_A_D_P_O_L_E:
                case CARD_WASTELAND_AMAZON:
                    if (NUMBER(other) != CARD_ANCIENT_GEAR_BEAST)
                        TryTriggerCardEffect(SENT_TRIGGER(to_player),
                                             HALVES(WITH_ZONE(location), WITH_ZONE(other)));
                    break;
            }
        }
        if (flags & (CARD_MOVE_DESTROYED | CARD_MOVE_BY_ITSELF)) {
            if (flags & CARD_DESTINATION_GRAVEYARD && zone != ZONE_GRAVEYARD && to_zone == ZONE_GRAVEYARD) {
                switch (NUMBER(location)) {
                    case CARD_ORD_5030:
                    case CARD_ORD_5222:
                    case CARD_KAISER_GLIDER:
                    case CARD_GRANADORA:
                    case CARD_ORD_5711:
                    case CARD_WINGED_KURIBOH:
                        TRIGGER_SENT(to_player);
                        break;
                    case CARD_STATUE_OF_THE_WICKED:
                    case CARD_ORD_5444:
                        if (!LOCATION_CARD(location).face_up && zone == ZONE_SPELL_TRAP)
                            TRIGGER_SENT(to_player);
                        break;
                    case CARD_THE_THING_IN_THE_CRATER:
                        switch (zone) {
                            case ZONE_MONSTER:
                            case ZONE_SPELL_TRAP:
                            case ZONE_FIELD:
                            case ZONE_NONE:
                                TRIGGER_SENT(to_player);
                        }
                        break;
                    case CARD_MECHA_DOG_MARRON:
                        switch (zone) {
                            case ZONE_MONSTER:
                            case ZONE_SPELL_TRAP:
                            case ZONE_FIELD:
                                if (!(flags & CARD_MOVE_IN_BATTLE) &&
                                    !TestCardFlagAt(location, CARD_FLAG_UNK_5))
                                    TRIGGER_SENT(to_player);
                        }
                        break;
                }
                switch (zone) {
                    case ZONE_MONSTER:
                    case ZONE_SPELL_TRAP:
                    case ZONE_FIELD:
                    case ZONE_NONE:
                        if (CARD_STATS_ATTRIBUTE(card_stats[LOCATION_CARD(location).card]) == ATTR_FIRE ||
                            NUMBER(location) == CARD_ELEMENTAL_MISTRESS_DORIADO)
                            fire_lost[controller]++;
                }
            }
        }
        if (flags & (CARD_MOVE_DESTROYED | CARD_MOVE_BY_ITSELF)) {
            if (LOCATION_CARD(location).race == TYPE_BEAST && ZONE_OF(location) == ZONE_MONSTER) {
                beast_destroyed = 1;
                beast = location;
            }
            if (IS_TOKEN(location)) {
                if (zone == ZONE_MONSTER && LOCATION_CARD(location).card == TOKEN_OJAMA)
                    InflictDamage(controller, 300);
            } else {
                switch (NUMBER(location)) {
                    case CARD_CHIMERA_THE_FLYING_MYTHICAL_BEAST:
                        if (zone == ZONE_MONSTER) TRIGGER_SENT(to_player);
                        break;
                    case CARD_BALLOON_LIZARD:
                        if (by != LOCATION_NONE && LOCATION_CARD(location).turn_counter) {
                            QueueShowSummonFromHand(controller, location);
                            InflictDamage(CONTROLLER(by), LOCATION_CARD(location).turn_counter * 400);
                        }
                        break;
                    case CARD_ANDRO_SPHINX:
                        sphinxes[controller] |= ANDRO_SPHINX_DESTROYED;
                        break;
                    case CARD_SPHINX_TELEIA:
                        sphinxes[controller] |= SPHINX_TELEIA_DESTROYED;
                        break;
                    case CARD_KOZAKYS_SELF_DESTRUCT_BUTTON:
                        if (!LOCATION_CARD(location).face_up && zone == ZONE_SPELL_TRAP)
                            TRIGGER_SENT(flags & CARD_MOVE_BY(1) ? 1 : 0);
                        break;
                    case CARD_GIANT_KOZAKY:
                        if (LOCATION_CARD(location).face_up && zone == ZONE_MONSTER) TRIGGER_SENT(controller);
                        break;
                }
                if (zone == ZONE_MONSTER) Duelist[controller].monsters_destroyed++;
            }
            if (LOCATION_CARD(location).race == TYPE_FAIRY && ZONE_OF(location) == ZONE_MONSTER) {
                s32 smackdown = LOCATION_NONE;

                for (k = 5; k < 10 && smackdown == LOCATION_NONE; k++) {
                    s32 other = FIELD_CARD(controller, k);

                    if (other != LOCATION_NONE && !IS_TOKEN(other) &&
                        CardMatchesFilter(other, CARD_MOKEY_MOKEY_SMACKDOWN, ZONE_MASK_SPELL_TRAP,
                                          STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT))
                        smackdown = other;
                }
                if (smackdown != LOCATION_NONE &&
                    CountCardInZones(CARD_MOKEY_MOKEY, location, PLAYER_MASK(controller), ZONE_MASK_MONSTER,
                                     STATE_FACE_UP | STATE_ATTACK | STATE_DEFENSE, 1)) {
                    QueueShowSummonFromHand(controller, smackdown);
                    QueueActionParams(PLAYER_ACTION(controller, ACTION_CARD_EFFECT),
                                      CARD_MOKEY_MOKEY_SMACKDOWN, 1);
                }
            }
        }
    }
    for (i = 0; i < 2; i++) {
        for (j = 5; j < 10; j++) {
            s32 location = FIELD_CARD(i, j);

            if (location != LOCATION_NONE && LOCATION_CARD(location).face_up &&
                !TestCardFlagAt(location, CARD_FLAG_NEGATED) &&
                TestCardFlagAt(location, CARD_FLAG_ACTIVATED) && !IsCardMoveQueued(location)) {
                switch (NUMBER(location)) {
                    case CARD_MAGICAL_THORN: {
                        s32 opponent = OPPONENT(i);

                        if (from_hand[opponent]) {
                            QueueShowSummonFromHand(i, location);
                            InflictDamage(opponent, from_hand[opponent] * 500);
                        }
                        break;
                    }
                    case CARD_SKULL_INVITATION:
                        if (to_graveyard[0] || to_graveyard[1]) {
                            QueueShowSummonFromHand(i, location);
                            InflictDamage(0, to_graveyard[0] * 300);
                            InflictDamage(1, to_graveyard[1] * 300);
                        }
                        break;
                    case CARD_FATAL_ABACUS:
                        if (monsters_lost[0] || monsters_lost[1]) {
                            QueueShowSummonFromHand(i, location);
                            InflictDamage(0, monsters_lost[0] * 500);
                            InflictDamage(1, monsters_lost[1] * 500);
                        }
                        break;
                    case CARD_COFFIN_SELLER: {
                        s32 opponent = OPPONENT(i);

                        if (monsters_sent[opponent]) {
                            QueueShowSummonFromHand(i, location);
                            InflictDamage(opponent, 300);
                        }
                        break;
                    }
                    case CARD_SOUL_ABSORPTION:
                        if (removed[0] + removed[1] > 0) {
                            QueueShowSummonFromHand(i, location);
                            GainLifePoints(i, (removed[0] + removed[1]) * 500);
                        }
                        break;
                    case CARD_BACKFIRE:
                        if (fire_lost[i]) {
                            QueueShowSummonFromHand(i, location);
                            InflictDamage(OPPONENT(i), 500);
                        }
                        break;
                }
            }
        }
        if (sphinxes[i] == BOTH_DESTROYED) {
            for (m = 0; m < Duelist[i].hand_count && sphinxes[i] <= BOTH_DESTROYED; m++) {
                s32 card = Duelist[i].hand[m];

                if (NUMBER(card) == CARD_THEINEN_THE_GREAT_SPHINX &&
                    CanActivateOnEvent(i, card, CARD_EFFECT_EVENT_DESTROYED)) {
                    TriggerCardEffectEventAtLocation(
                        EFFECT_TRIGGER(i, CARD_EFFECT_EVENT_DESTROYED, ORIGIN_HAND, card),
                        HALVES(LocationAndZone(card, LOCATION_CARD(last).zone),
                               HALFWORD(LOCATION_NONE, LOCATION_NONE)));
                    sphinxes[i] |= THEINEN_TRIGGERED;
                }
            }
            if (sphinxes[i] <= BOTH_DESTROYED) {
                for (m = 0; m < Duelist[i].deck_count && sphinxes[i] <= BOTH_DESTROYED; m++) {
                    s32 card = Duelist[i].deck[m];

                    if (NUMBER(card) == CARD_THEINEN_THE_GREAT_SPHINX &&
                        CanActivateOnEvent(i, card, CARD_EFFECT_EVENT_DESTROYED)) {
                        TriggerCardEffectEventAtLocation(
                            EFFECT_TRIGGER(i, CARD_EFFECT_EVENT_DESTROYED, ORIGIN_MONSTER, card),
                            HALVES(LocationAndZone(card, LOCATION_CARD(last).zone),
                                   HALFWORD(LOCATION_NONE, LOCATION_NONE)));
                        sphinxes[i] |= THEINEN_TRIGGERED;
                    }
                }
            }
        }
    }
    if (beast_destroyed) TriggerMajiGirePandaEffect(beast);
    ActionQueue.move_count = 0;
    FastClearMemory(ActionQueue.moved_cards, sizeof(ActionQueue.moved_cards));
    if (EffectContext.unused_2D4[1].unused_14) return;
    if (in_battle)
        TriggerCardEffectEvent(DUEL_FIELD->select.turn_player, CARD_EFFECT_EVENT_DESTROYED_IN_BATTLE,
                               HALVES(WITH_ZONE(last), WITH_ZONE(last_by)));
    else if (destroyed)
        TriggerCardEffectEvent(DUEL_FIELD->select.turn_player, CARD_EFFECT_EVENT_DESTROYED,
                               HALVES(WITH_ZONE(last), WITH_ZONE(last_by)));
    else if (sent)
        TriggerCardEffectEvent(DUEL_FIELD->select.turn_player, CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD,
                               HALVES(WITH_ZONE(last), WITH_ZONE(last_by)));
}
