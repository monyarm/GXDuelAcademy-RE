#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/AiSummon.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

s32 AddAiSummon(u16 *list, s32 count, s32 location, s32 kind);
u16 CanPlayerSpecialSummon(u32 player);
u16 CanPlayerNormalSummon(u32 player);
s32 CanSpecialSummonFromHand(s32 player, s32 location);
enum NormalSummonWays GetNormalSummonWays(u32 player, u32 location);
s32 CanActivateOutsideChain(u32 player, u32 location);
s32 ListRitualCandidates(s32 player, s32 ritual, u8 *candidates);
s32 ListFusionMaterials(s32 player, u32 monster, u8 *list);
s32 ListGraveyardFusionMaterials(s32 player, u32 monster, u8 *list);
s32 CountEffectCandidates(u32 player, enum CardId card, u32 location);
s32 FindAiActivatableCards(struct CardEffectArgs *event, struct CardEffectArgs *link, s32 player, u8 *list);

/* lists the summons `player`, the AI, can make; returns their number */
s32 BuildAiSummonList(s32 player, u16 *list) {
    u8 cards[24];
    struct CardEffectArgs args;
    u8 candidates[8];
    u8 materials[128];
    s32 count = 0;
    s32 can_special_summon = CanPlayerSpecialSummon(player);
    s32 can_normal_summon = CanPlayerNormalSummon(player);
    s32 i;

    for (i = 0; i < Duelist[player].hand_count; i++) {
        u32 at = Duelist[player].hand[i];

        switch (card_number_to_id[LOCATION_CARD(at).card]) {
            /* these it never summons from the hand */
            case CARD_ORD_4375:
            case CARD_ORD_5097:
            case CARD_LAVA_GOLEM:
            case CARD_MIRAGE_KNIGHT:
            case CARD_ORD_5700:
            case CARD_EXODIA_NECROSS:
            case CARD_DARK_MAGICIAN_KNIGHT:
            case CARD_ORD_5868:
            case CARD_ORD_5925:
            case CARD_ORD_5929:
            case CARD_ORD_5996:
            case CARD_SPIRIT_OF_THE_PHARAOH:
            case CARD_ORD_6082:
            case CARD_ORD_6086:
            case CARD_ORD_6100:
            case CARD_ORD_6107:
            case CARD_ORD_6166:
            case CARD_GEARFRIED_THE_SWORDMASTER:
            case CARD_RED_EYES_DARKNESS_DRAGON:
            case CARD_ORD_6293:
            case CARD_MEGAROCK_DRAGON:
            case CARD_MASTER_MONK:
            case CARD_ORD_6368:
            case CARD_OCEAN_DRAGON_LORD_NEO_DAEDALUS:
#if !REGION_JP
            case CARD_GIANT_KOZAKY:
#endif
                break;
            default:
                if (can_normal_summon &&
                    GetNormalSummonWays(player, at) & (NORMAL_SUMMON_NOW | NORMAL_SUMMON_WITH_TRIBUTE) &&
                    !Duelist[player].normal_summon_used)
                    count = AddAiSummon(list, count, at, AI_SUMMON_NORMAL);
                if (can_special_summon && CanSpecialSummonFromHand(player, at))
                    count = AddAiSummon(list, count, at, AI_SUMMON_OWN_RULE);
                break;
        }
    }
    if (can_special_summon) {
        for (i = 0; i < Duelist[player].hand_count; i++) {
            u32 at = Duelist[player].hand[i];

            if (IS_RITUAL_SPELL(LOCATION_CARD(at).card) && CanActivateOutsideChain(player, at)) {
                s32 found = ListRitualCandidates(1, at, candidates);
                s32 j;

                for (j = 0; j < found; j++) count = AddAiSummon(list, count, candidates[j], AI_SUMMON_RITUAL);
            }
        }
    }
    if (can_special_summon) {
        s32 last = 0;

        for (i = 0; i < Duelist[1].fusion_deck_count; i++) {
            u32 at = Duelist[1].fusion_deck[i];

            if (last != LOCATION_CARD(at).card) {
                last = LOCATION_CARD(at).card;
                if (ListFusionMaterials(player, at, materials))
                    count = AddAiSummon(list, count, at, AI_SUMMON_FUSION);
                else if (ListGraveyardFusionMaterials(player, at, materials))
                    count = AddAiSummon(list, count, at, AI_SUMMON_GRAVEYARD_FUSION);
            }
        }
    }
    args.event = 0;
    {
        s32 found = FindAiActivatableCards(&args, NULL, 1, cards);

        for (i = 0; i < found; i++) {
            switch (card_number_to_id[LOCATION_CARD(cards[i]).card]) {
                AI_SUMMONING_CARD_CASES {
                    s32 targets =
                        CountEffectCandidates(1, card_number_to_id[LOCATION_CARD(cards[i]).card], 0);
                    s32 j;

                    for (j = 0; j < targets; j++)
                        count = AddAiSummon(list, count, DuelState.chosen[j].location, AI_SUMMON_BY_EFFECT);
                }
            }
        }
    }
    return count;
}
