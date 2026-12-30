#include "global.h"
#include "structs/Duelist.h"
#include "structs/TargetSelect.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/MonsterRecord.h"
#include "structs/SysState.h"
#include "card_predicates/exodia_piece_cases.inc"

s32 GetCardLocationAtSlot(s32 player, enum Zone zone, s32 index);
s32 CanActivateOnEvent(u32 player, u32 location, u16 event);
u16 CardMatchesFilter(u32 location, enum CardId card, enum ZoneMask zones, u32 states);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void ChangeBattlePosition(u32 player, u32 location, u32 turns, u32 activate_flip_effect);
void DestroyCard(u32 player, u32 location, u16 by);
void ExamDialogueShow(const char *text);
void ChangeNegatedCardEffect(u32 location, u16 negated, u16 *occupied);
void QueueAction(enum Action action);
void QueueActionParams(enum Action action, u16 a, u16 b);
void QueueAddSpellCounter(u32 location);
void QueueHighlightCard(u32 player, u32 location);
void QueueShowCardToGraveyard(u32 player, u32 location);
void QueueShowSummonFromHand(u32 player, u32 location);
void SetSummonedCardFlags(s32 location, u16 flags, u32 kind);
void TriggerCardEffectEvent(u32 player, u16 event, u16 card);
void TriggerCardEffectEventAtLocation(u32 trigger, u16 card);

#define CASE_SPECIAL_SUMMONS                          \
    case MONSTER_RECORD_SPECIAL_SUMMON:               \
    case MONSTER_RECORD_SPECIAL_SUMMON_ASK_POSITION:  \
    case MONSTER_RECORD_SPECIAL_SUMMON_WITH_TRIBUTES: \
    case 6

#define NEGATE_FACE_UP_CARDS(type)                                                                           \
    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), location);                         \
    QueueShowSummonFromHand(player, location);                                                               \
    for (i = 0; i < 2; i++)                                                                                  \
        for (j = 5; j <= 10; j++) {                                                                          \
            u32 other = DUEL_FIELD->select.field[i][j];                                                      \
                                                                                                             \
            if (other != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(other)) && other != location &&   \
                LOCATION_U8_CARD(other).face_up &&                                                           \
                CARD_STATS_RACE(card_stats[LOCATION_U8_CARD(other).card]) == type &&                         \
                !TestCardFlagAt(other, CARD_FLAG_NEGATED)) {                                                 \
                QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), other);                \
                QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), other, CARD_FLAG_NEGATED);    \
                if (TestCardFlagAt(other, CARD_FLAG_ACTIVATED)) ChangeNegatedCardEffect(other, 1, occupied); \
            }                                                                                                \
        }

/* what a summon sets off, a step a call; returns 1 when it is done */
s32 FinishSummon(u32 player, s32 location, s32 kind, u16 flags) {
    u16 occupied[2];
    s32 i, j;
    s32 starts_effect = 0;
    s32 cannot_attack = 0;
    u16 event;

    for (i = 0; i < 2; i++) {
        occupied[i] = 0;
        for (j = 0; j < 10; j++)
            if (DUEL_FIELD->select.field[i][j] != LOCATION_NONE) occupied[i] |= MASK_BIT(j);
    }
    if (!LOCATION_CARD(location).face_up) {
        switch (kind) {
        CASE_SPECIAL_SUMMONS:
            TriggerCardEffectEvent(player, CARD_EFFECT_EVENT_SPECIAL_SUMMONED, location);
            QueueActionParams(PLAYER_ACTION(player, ACTION_SET_SUMMON_FLAGS), location, flags);
            break;
            default:
                TriggerCardEffectEvent(player, CARD_EFFECT_EVENT_MONSTER_SET, location);
                break;
        }
        return 1;
    }
    switch (MonsterRecord.finish_step) {
        case 0:
            switch (kind) {
            CASE_SPECIAL_SUMMONS:
                if (Duelist[0].special_summons < 127u) Duelist[0].special_summons++;
                if (SysState.duel_kind == DUEL_KIND_EXAM)
                    if (SysState.duel == PRACTICAL_EXAM_SPECIAL_SUMMON && player == 0)
                        ExamDialogueShow(str_special_summon_a_monster_good);
                break;
            }
            QueueActionParams(PLAYER_ACTION(player, ACTION_SET_SUMMON_FLAGS), location, flags);
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_COPYCAT:
                    QueueActionParams(PLAYER_ACTION(player, ACTION_SET_EFFECT_VALUE), location, 255);
                    break;
                case CARD_LAVA_GOLEM:
                    switch (kind) {
                    CASE_SPECIAL_SUMMONS:
                        QueueActionParams(PLAYER_ACTION(player, ACTION_LIMIT_SUMMONS), SUMMON_LIMIT_NORMAL,
                                          0);
                        break;
                    }
                    break;
            }
            MonsterRecord.finish_step++;
            return 0;
        case 1:
            SetSummonedCardFlags(location, flags, kind);
            MonsterRecord.finish_step++;
            return 0;
        case 2:
            QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_CARD_STATS), MonsterRecord.location);
            QueueAction(ACTION_REFRESH_ALL_CARD_STATS);
            MonsterRecord.finish_step++;
            return 0;
        case 3:
            switch (kind) {
                case MONSTER_RECORD_NORMAL_SUMMON:
                CASE_SPECIAL_SUMMONS:
                    if ((u32)LOCATION_CARD(location).atk <= 1400 &&
                        CountCardInZones(CARD_ORD_5016, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_MONSTER,
                                         14, 1)) {
                        for (i = 0; i < 5; i++) {
                            s32 at = GetCardLocationAtSlot(player, ZONE_MONSTER, i);

                            if (at != LOCATION_NONE &&
                                card_number_to_id[LOCATION_CARD(at).card] == CARD_ORD_5016) {
                                QueueHighlightCard(player, at);
                                break;
                            }
                        }
                        DestroyCard(player, location, LOCATION_NONE);
                        return 1;
                    }
                    break;
            }
            MonsterRecord.finish_step++;
            return 0;
    }
    event = 0;
    switch (kind) {
        case MONSTER_RECORD_NORMAL_SUMMON:
            event = CARD_EFFECT_EVENT_SUMMONED;
            break;
        case MONSTER_RECORD_FLIP_SUMMON:
            event = CARD_EFFECT_EVENT_FLIP_SUMMONED;
            break;
        CASE_SPECIAL_SUMMONS:
            event = CARD_EFFECT_EVENT_SPECIAL_SUMMONED;
            break;
    }
    for (i = 0; i < 2; i++)
        for (j = 0; j < 5; j++) {
            u32 other = DUEL_FIELD->select.field[i][j];

            if (other != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(other)) && other != location)
                switch (card_number_to_id[LOCATION_U8_CARD(other).card]) {
                    case CARD_MYSTERIOUS_PUPPETEER:
                        if (LOCATION_U8_CARD(other).face_up)
                            TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(i, event, ORIGIN_MONSTER, other),
                                                             location);
                }
        }
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_BREAKER_THE_MAGICAL_WARRIOR:
            if (kind == MONSTER_RECORD_NORMAL_SUMMON) {
                QueueShowSummonFromHand(player, location);
                QueueAddSpellCounter(location);
            }
            break;
        case CARD_HANNIBAL_NECROMANCER:
            QueueShowSummonFromHand(player, location);
            QueueAddSpellCounter(location);
            break;
        case CARD_ORD_4760:
        case CARD_COPYCAT:
        case CARD_BYSER_SHOCK:
        case CARD_RYU_KISHIN_CLOWN:
        case CARD_GRAVEKEEPERS_CURSE:
        case CARD_APPRENTICE_MAGICIAN:
        case CARD_GRANADORA:
        case CARD_ORD_5706:
        case CARD_ELEMENTAL_HERO_BUBBLEMAN:
            starts_effect = 1;
            break;
        case CARD_ORD_4925:
        case CARD_ORD_5096:
            if (kind == MONSTER_RECORD_NORMAL_SUMMON) {
                QueueShowSummonFromHand(player, location);
                DestroyCard(player, location, location);
            }
            break;
        case CARD_HARPIE_LADY:
        case CARD_HARPIE_LADY_SISTERS:
        case CARD_CYBER_HARPIE_LADY:
        case CARD_HARPIE_LADY_1:
        case CARD_HARPIE_LADY_2:
        case CARD_HARPIE_LADY_3:
            switch (kind) {
                case MONSTER_RECORD_NORMAL_SUMMON:
                CASE_SPECIAL_SUMMONS:
                    for (i = 0; i < 2; i++) {
                        u32 owner = i ? 1 - player : player;
                        u32 field = TargetSelect.field[owner][10];

                        if (CardMatchesFilter(field, CARD_HARPIES_HUNTING_GROUND, ZONE_MASK_FIELD, 270))
                            TriggerCardEffectEventAtLocation(
                                EFFECT_TRIGGER(owner, event, ORIGIN_FACE_UP, field), location);
                    }
                    break;
            }
            break;
        case CARD_MYSTICAL_BEAST_SERKET:
            if (!CountCardInZones(CARD_CATHEDRAL_OF_NOBLES, LOCATION_NONE, (u16)PLAYER_MASK(player),
                                  ZONE_MASK_SPELL_TRAP, STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 1)) {
                QueueShowCardToGraveyard(player, location);
                DestroyCard(player, location, location);
            }
            break;
        case CARD_EXODIA_NECROSS: {
            s32 found = 0;

            for (i = 0; i < Duelist[LOCATION_PLAYER(LOCATION_CARD(location).zone)].graveyard_count; i++) {
                s32 at = Duelist[LOCATION_PLAYER(LOCATION_CARD(location).zone)].graveyard[i];

                if (at != location) switch (card_number_to_id[LOCATION_CARD(at).card]) {
                        EXODIA_PIECE_MARK_CASES(found)
                    }
            }
            if (found != EXODIA_PIECE_ALL)
                DestroyCard(LOCATION_PLAYER(LOCATION_CARD(location).zone), location, location);
            break;
        }
        case CARD_GIANT_KOZAKY: {
            s32 no_kozaky = 1;

            for (i = 0; i < 2 && no_kozaky; i++)
                for (j = 0; j < 5 && no_kozaky; j++) {
                    u32 other = DUEL_FIELD->select.field[i][j];

                    if (other != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(other)) &&
                        LOCATION_U8_CARD(other).face_up)
                        switch (card_number_to_id[LOCATION_U8_CARD(other).card]) {
                            case CARD_KOZAKY:
                                no_kozaky = 0;
                        }
                }
            if (no_kozaky) DestroyCard(LOCATION_PLAYER(LOCATION_CARD(location).zone), location, location);
            break;
        }
        case CARD_DRAGON_SEEKER:
        case CARD_ORD_4746:
        case CARD_BERFOMET:
        case CARD_SENJU_OF_THE_THOUSAND_HANDS:
        case CARD_SONIC_BIRD:
        case CARD_THE_HUNTER_WITH_7_WEAPONS:
        case CARD_ORD_5373:
        case CARD_ORD_5379:
        case CARD_DARK_DUST_SPIRIT:
        case CARD_KINGS_KNIGHT:
        case CARD_TSUKUYOMI:
        case CARD_DON_TURTLE:
        case CARD_MANJU_OF_THE_TEN_THOUSAND_HANDS:
            switch (kind) {
                case MONSTER_RECORD_NORMAL_SUMMON:
                case MONSTER_RECORD_FLIP_SUMMON:
                    starts_effect = 1;
                    break;
            }
            break;
        case CARD_ORD_4622:
            switch (kind) {
                case MONSTER_RECORD_NORMAL_SUMMON:
                case MONSTER_RECORD_FLIP_SUMMON:
                    QueueShowSummonFromHand(player, location);
                    QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), location, 17);
                    break;
            }
            break;
        case CARD_TOTAL_DEFENSE_SHOGUN:
            switch (kind) {
                case MONSTER_RECORD_NORMAL_SUMMON:
                case MONSTER_RECORD_FLIP_SUMMON:
                    if (!LOCATION_CARD(location).defense_position) {
                        QueueShowSummonFromHand(player, location);
                        ChangeBattlePosition(player, location, 0, 0);
                    }
                    break;
            }
            break;
        case CARD_SWARM_OF_SCARABS:
        case CARD_SWARM_OF_LOCUSTS:
        case CARD_GUARDIAN_SPHINX:
        case CARD_DES_LACOODA:
        case CARD_ORD_5820:
        case CARD_STEALTH_BIRD:
        case CARD_GOLEM_SENTRY:
        case CARD_GUARDIAN_STATUE:
        case CARD_MEDUSA_WORM:
            if (kind == MONSTER_RECORD_FLIP_SUMMON) starts_effect = 1;
            break;
        case CARD_MARAUDING_CAPTAIN:
        case CARD_DECAYED_COMMANDER:
        case CARD_VAMPIRE_ORCHIS:
            if (kind == MONSTER_RECORD_NORMAL_SUMMON) starts_effect = 1;
            break;
        case CARD_ZABORG_THE_THUNDER_MONARCH:
        case CARD_MOBIUS_THE_FROST_MONARCH:
        case CARD_THESTALOS_THE_FIRESTORM_MONARCH:
        case CARD_GRANMARG_THE_ROCK_MONARCH:
        case CARD_DES_FROG:
            if (kind == MONSTER_RECORD_NORMAL_SUMMON && MonsterRecord.tributes != NO_TRIBUTES)
                starts_effect = 1;
            break;
        case CARD_DARK_SAGE:
            switch (kind) {
            CASE_SPECIAL_SUMMONS:
                if (flags & SUMMON_PROPER) {
                    QueueAction(PLAYER_ACTION(player, ACTION_SHUFFLE_DECK));
                    starts_effect = 1;
                }
                break;
            }
            break;
        case CARD_THE_LAST_WARRIOR_FROM_ANOTHER_PLANET:
        case CARD_DARK_MAGICIAN_KNIGHT:
        case CARD_SACRED_CRANE:
        case CARD_SPIRIT_OF_THE_PHARAOH:
        case CARD_THEINEN_THE_GREAT_SPHINX:
            switch (kind) {
            CASE_SPECIAL_SUMMONS:
                starts_effect = 1;
                break;
            }
            break;
        case CARD_MOLTEN_ZOMBIE:
            switch (kind) {
                case MONSTER_RECORD_SPECIAL_SUMMON:
                case MONSTER_RECORD_SPECIAL_SUMMON_ASK_POSITION:
                    if (flags & SUMMON_FROM_GRAVEYARD) starts_effect = 1;
                    break;
            }
            break;
        case CARD_DARK_MAGICIAN_OF_CHAOS:
        case CARD_GREEN_GADGET:
        case CARD_RED_GADGET:
        case CARD_YELLOW_GADGET:
            switch (kind) {
                case MONSTER_RECORD_NORMAL_SUMMON:
                CASE_SPECIAL_SUMMONS:
                    starts_effect = 1;
                    break;
            }
            break;
        case CARD_OJAMA_KING:
            starts_effect = 1;
            break;
        case CARD_JINZO:
            NEGATE_FACE_UP_CARDS(TYPE_TRAP)
            break;
        case CARD_SPELL_CANCELLER:
            NEGATE_FACE_UP_CARDS(TYPE_SPELL)
            break;
    }
    switch (card_number_to_id[LOCATION_CARD(location).card]) {
        case CARD_MANGA_RYU_RAN:
        case CARD_TOON_MERMAID:
        case CARD_TOON_SUMMONED_SKULL:
        case CARD_BLUE_EYES_TOON_DRAGON:
        case CARD_TOON_MASKED_SORCERER:
        case CARD_TOON_GEMINI_ELF:
        case CARD_TOON_CANNON_SOLDIER:
        case CARD_TOON_GOBLIN_ATTACK_FORCE:
        case CARD_ARMOR_EXE:
            cannot_attack = 1;
            break;
        case CARD_ANDRO_SPHINX:
        case CARD_SPHINX_TELEIA:
            if (kind != MONSTER_RECORD_FLIP_SUMMON) cannot_attack = 1;
            break;
    }
    if (CountCardInZones(CARD_ORD_6245, LOCATION_NONE, (u16)PLAYER_MASK(OPPONENT(player)), ZONE_MASK_MONSTER,
                         14, 0) > 0)
        cannot_attack = 1;
    if (cannot_attack)
        QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), location,
                          CARD_FLAG_NO_ATTACK_THIS_TURN);
    if (starts_effect) {
        if (!event) return 1;
        if (CanActivateOnEvent(player, location, event))
            TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(player, event, ORIGIN_MONSTER, location),
                                             location);
    }
    if (EffectContext.unused_2D4[1].unused_14 == 0) TriggerCardEffectEvent(player, event, location);
    return 1;
}
