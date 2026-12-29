#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "structs/MonsterRecord.h"

u32 ChooseAiNormalSummon(void);
s32 CanPayLifePoints(u32 player, s32 location, u32 cost);
s32 CountCardInHand(u32 player, enum CardId card);
u32 GetFieldSpell(void);
s32 FindWeakestTributeForAi(s32 limit, u32 tribute_for, u32 source, s32 except);
void RecordNormalSummon(u32 player, s32 location, u32 tributes, u32 face_up);
extern const u16 ai_group_spell_priority_b[56];

/* Normal Summons or Sets a monster of the hand, with the weakest Tributes it can take; whether there was one */
s32 RunAiNormalSummon(void) {
    u16 found;
    s32 location;
    u32 level;
    s32 face_up;
    u16 first, second;
    u32 i;

    if (Duelist[1].normal_summon_used) return 0;
    found = ChooseAiNormalSummon();
    if (found == LOCATION_NONE) return 0;
    location = found;
    level = LOCATION_CARD(location).level;
    face_up = 0;
    if (!CanPayLifePoints(1, location, 0)) return 0;
    switch (level) {
        case 0:
            break;
        case 1:
        case 2:
        case 3:
        case 4:
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_DIMENSIONAL_WARRIOR:
                case CARD_D_D_CRAZY_BEAST:
                case CARD_D_D_WARRIOR_LADY:
                    face_up = 1;
                case CARD_MAHA_VAILO:
                    for (i = 0; i < ARRAY_SIZE(ai_group_spell_priority_b) && !face_up; i++)
                        if (CountCardInHand(1, ai_group_spell_priority_b[i])) face_up = 1;
                    break;
                case CARD_WARRIOR_OF_ZERA:
                    if (GetFieldSpell() == CARD_THE_SANCTUARY_IN_THE_SKY &&
                        CountCardInHand(1, CARD_ARCHLORD_ZERATO))
                        face_up = 1;
                    break;
            }
            RecordNormalSummon(1, location, NO_TRIBUTES, face_up);
            return 1;
        case 5:
        case 6:
            first = FindWeakestTributeForAi(9999, TRIBUTE_FOR_NORMAL_SUMMON, LOCATION_CARD(location).card,
                                            LOCATION_NONE);
            if (first == LOCATION_NONE) break;
            RecordNormalSummon(1, location, (u16)(LOW_BYTE(first) | LOCATION_NONE << 8) | NO_THIRD_TRIBUTE,
                               0);
            return 1;
        default:
            first = FindWeakestTributeForAi(9999, TRIBUTE_FOR_NORMAL_SUMMON, LOCATION_CARD(location).card,
                                            LOCATION_NONE);
            second =
                FindWeakestTributeForAi(9999, TRIBUTE_FOR_NORMAL_SUMMON, LOCATION_CARD(location).card, first);
            if (first == LOCATION_NONE || second == LOCATION_NONE) break;
            RecordNormalSummon(1, location,
                               (u16)HALFWORD(LOW_BYTE(first), LOW_BYTE(second)) | NO_THIRD_TRIBUTE, 0);
            return 1;
    }
    return 0;
}
