#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void QueueActionParams(enum Action action, u32 a, u32 b);
void CleanupCardActions(void);
void ProcessCardActions(void);
void QueueShowSummonFromHand(u32 player, u32 location);
void QueueHighlightCard(u32 player, u32 location);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 by);
void ChangeBattlePosition(u32 player, u32 location, u32 turns, u32 activate_flip_effect);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, s32 slot);

#define NUMBER(location)      card_number_to_id[LOCATION_CARD(location).card]
#define IS_ON_FIELD(location) (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_MONSTER)
#define DESTROYED_BY(player)  (CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD | CARD_MOVE_BY((player) & 1))

/* it was stronger during the battle: its bonus is over */
#define END_BATTLE_BONUS(player, monster)                            \
    if (TestCardFlagAt(monster, CARD_FLAG_ONCE_PER_TURN_EFFECT)) {   \
        CLEAR_FLAG(player, monster, CARD_FLAG_ONCE_PER_TURN_EFFECT); \
    }
#define CLEAR_FLAG(player, monster, flag)                                            \
    QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), monster, flag); \
    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), monster)

/* destroys a monster of one of two types that `monster` has battled with */
#define DESTROY_TYPES(owner, monster, other, type_1, type_2)              \
    switch (LOCATION_CARD(other).race) {                                  \
        case type_1:                                                      \
        case type_2:                                                      \
            if (IS_ON_FIELD(other)) {                                     \
                QueueShowSummonFromHand(player, monster);                 \
                SendCardToGraveyard(other, DESTROYED_BY(owner), monster); \
            }                                                             \
    }

/* shows the player's Kaminote Blow */
#define SHOW_KAMINOTE_BLOW()                                               \
    for (i = 0; i <= 4; i++) {                                             \
        s32 trap = GetCardLocationAtSlot(player, ZONE_SPELL_TRAP, i);      \
                                                                           \
        if (trap != LOCATION_NONE && NUMBER(trap) == CARD_KAMINOTE_BLOW) { \
            QueueShowSummonFromHand(player, trap);                         \
            break;                                                         \
        }                                                                  \
    }

/* takes a counter from a monster that has battled, or destroys it when it has none left */
#define TAKE_COUNTER(player, monster)                                                        \
    if (IS_ON_FIELD(monster)) {                                                              \
        if (LOCATION_CARD(monster).turn_counter) {                                           \
            QueueActionParam(PLAYER_ACTION(player, ACTION_DECREMENT_TURN_COUNTER), monster); \
            QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), monster);  \
        } else SendCardToGraveyard(monster, DESTROYED_BY(player), monster);                  \
    }

/* the last step of a battle: what the two monsters' effects do at the end of the Damage Step */
u16 ResolveEndOfBattle(s32 player) {
    s32 i;

    CleanupCardActions();
    switch (NUMBER(BattleState.attacker)) {
        case CARD_INSECT_SOLDIERS_OF_THE_SKY:
        case CARD_LUMINOUS_SOLDIER:
        case CARD_PENUMBRAL_SOLDIER_LADY:
            END_BATTLE_BONUS(player, BattleState.attacker);
            break;
        case CARD_SPEAR_DRAGON:
            if (!BattleState.sides[player].destroyed && IS_ON_FIELD(BattleState.attacker) &&
                !LOCATION_CARD(BattleState.attacker).defense_position) {
                QueueHighlightCard(player, BattleState.attacker);
                ChangeBattlePosition(player, BattleState.attacker, 0, 0);
            }
            break;
        case CARD_GETSU_FUHMA:
            if (BattleState.direct_attack) break;
            DESTROY_TYPES(player, BattleState.attacker, BattleState.target, TYPE_ZOMBIE, TYPE_FIEND);
            break;
        case CARD_RYU_KOKKI:
            if (BattleState.direct_attack) break;
            DESTROY_TYPES(player, BattleState.attacker, BattleState.target, TYPE_WARRIOR, TYPE_SPELLCASTER);
            break;
        case CARD_CHU_SKE_THE_MOUSE_FIGHTER:
        case CARD_MONK_FIGHTER:
        case CARD_MASTER_MONK:
            if (BattleState.direct_attack) break;
            if (Duelist[player].kaminote_blow_active && IS_ON_FIELD(BattleState.target)) {
                SHOW_KAMINOTE_BLOW();
                SendCardToGraveyard(BattleState.target, DESTROYED_BY(player), BattleState.attacker);
            }
            break;
        case CARD_BIG_CORE:
        case CARD_B_E_S_CRYSTAL_CORE:
            TAKE_COUNTER(player, BattleState.attacker);
            break;
        case CARD_STEAMROID:
            CLEAR_FLAG(player, BattleState.attacker, CARD_FLAG_ATTACKS_MONSTER);
            break;
    }
    if (!BattleState.direct_attack) {
        switch (NUMBER(BattleState.target)) {
            case CARD_LUMINOUS_SOLDIER:
            case CARD_PENUMBRAL_SOLDIER_LADY:
                END_BATTLE_BONUS(OPPONENT(player), BattleState.target);
                break;
            case CARD_ORD_4764: {
                s32 opponent = OPPONENT(player);
                if (!BattleState.sides[opponent].destroyed &&
                    LOCATION_CARD(BattleState.sides[opponent].location).defense_position) {
                    QueueHighlightCard(opponent, BattleState.target);
                    ChangeBattlePosition(player, BattleState.sides[opponent].location, 0, 0);
                }
                break;
            }
            case CARD_GETSU_FUHMA:
                DESTROY_TYPES(OPPONENT(player), BattleState.target, BattleState.attacker, TYPE_ZOMBIE,
                              TYPE_FIEND);
                break;
            case CARD_RYU_KOKKI:
                DESTROY_TYPES(OPPONENT(player), BattleState.target, BattleState.attacker, TYPE_WARRIOR,
                              TYPE_SPELLCASTER);
                break;
            case CARD_BIG_CORE:
            case CARD_B_E_S_CRYSTAL_CORE:
                TAKE_COUNTER(OPPONENT(player), BattleState.target);
                break;
            case CARD_CHU_SKE_THE_MOUSE_FIGHTER:
            case CARD_MONK_FIGHTER:
            case CARD_MASTER_MONK:
                if (Duelist[OPPONENT(player)].kaminote_blow_active && IS_ON_FIELD(BattleState.attacker)) {
                    SHOW_KAMINOTE_BLOW();
                    /* the original's mistake: the monk itself instead of the attacker */
                    SendCardToGraveyard(BattleState.target, DESTROYED_BY(OPPONENT(player)),
                                        BattleState.target);
                }
                break;
            case CARD_STEAMROID:
                CLEAR_FLAG(OPPONENT(player), BattleState.target, CARD_FLAG_IS_ATTACKED);
                break;
            case CARD_GIANT_KOZAKY: {
                s32 no_kozaky = 1;
                s32 zone;

                for (i = 0; i < 2 && no_kozaky; i++)
                    for (zone = 0; zone < 5 && no_kozaky; zone++) {
                        s32 other = DUEL_FIELD->select.field[i][zone];
                        if (other != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(other)) &&
                            LOCATION_CARD(other).face_up)
                            switch (card_number_to_id[LOCATION_CARD(other).card]) {
                                case CARD_KOZAKY:
                                    no_kozaky = 0;
                            }
                    }
                if (no_kozaky)
                    SendCardToGraveyard(BattleState.target, DESTROYED_BY(OPPONENT(player)),
                                        BattleState.target);
                break;
            }
        }
    }
    ProcessCardActions();
    return 1;
}
