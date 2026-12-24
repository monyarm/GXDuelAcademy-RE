#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "strings/system_string.h"

u16 CardIdToNumber(u16 id);
const char *GetCardNameFromOrdId(u16 card);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void AskQuestion(const char *text);
s32 PickFieldLocation(u32 mask);
s32 CountLinkedCardsNamed(u32 location, u32, u32, u32);
void PlaySfx(u32 id);
void QueueActionParams(u16 action, u16 a, u16 b);

/* asks for the monster with the Equip Card 4888 that an attack is turned to */
s32 AskForMagicArmShieldTarget(void) {
    char text[256];

    if (DUEL_FIELD->select.action_step == 0) {
        ReplaceStringInTemplate2(text, str_select_monster_equipped_with_5_s_7_to_re,
                                 GetCardNameFromOrdId(CardIdToNumber(CARD_ORD_4888)));
        AskQuestion(text);
        DUEL_FIELD->select.action_step++;
    } else if (PickFieldLocation(224)) {
        u32 location = DUEL_FIELD->select.picked_location;
        if (CountLinkedCardsNamed(location, CARD_ORD_4888, 1, 2)) {
            PlaySfx(1);
            QueueActionParams(PLAYER_ACTION(DUEL_FIELD->select.request_player, ACTION_REFRESH_SELECTED_CARD),
                              location, 1);
            DUEL_FIELD->select.unk_46 = location;
            if (DUEL_FIELD->select.unk_30_8 && !DUEL_FIELD->select.request_player)
                DUEL_FIELD->select.unk_46 = location != LOCATION_NONE
                                                ? ((location >> 7) ^ 1) << 7 | LOCATION_SLOT(location)
                                                : LOCATION_NONE;
            return 1;
        }
    }
    return 0;
}
