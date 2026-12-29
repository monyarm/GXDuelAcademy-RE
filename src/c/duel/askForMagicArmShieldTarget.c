#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "strings/system_string.h"

u16 CardIdToNumber(u16 id);
const char *GetCardNameFromOrdId(u16 card);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void AskQuestion(const char *text);
s32 PickFieldLocation(enum PickMask mask);
s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);
void PlaySfx(enum Sound id);
void QueueActionParams(enum Action action, u16 a, u16 b);

/* asks for the monster with the Equip Card 4888 that an attack is turned to; the other GBA gets the location as it
   counts the players */
s32 AskForMagicArmShieldTarget(void) {
    char text[256];

    if (DUEL_FIELD->select.action_step == 0) {
        ReplaceStringInTemplate2(text, str_select_monster_equipped_with_5_s_7_to_re,
                                 GetCardNameFromOrdId(CardIdToNumber(CARD_ORD_4888)));
        AskQuestion(text);
        DUEL_FIELD->select.action_step++;
    } else if (PickFieldLocation(PICK_FACE_UP_MONSTER)) {
        u32 location = DUEL_FIELD->select.picked_location;
        if (CountLinkedCardsNamed(location, CARD_ORD_4888, 1, MASK_BIT(CARD_LINK_EQUIP))) {
            PlaySfx(SOUND_CONFIRM);
            QueueActionParams(PLAYER_ACTION(DUEL_FIELD->select.request_player, ACTION_REFRESH_SELECTED_CARD),
                              location, 1);
            DUEL_FIELD->select.answers[0] = location;
            if (DUEL_FIELD->select.linked && !DUEL_FIELD->select.request_player)
                DUEL_FIELD->select.answers[0] =
                    LOCATION_WITH_PLAYER(location, LOCATION_U8_PLAYER(location) ^ 1);
            return 1;
        }
    }
    return 0;
}
