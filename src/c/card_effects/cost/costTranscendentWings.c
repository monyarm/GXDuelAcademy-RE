#include "global.h"
#include "structs/Duelist.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

const char *GetCardNameFromOrdId(u16 card);
void MoveCardToGraveyard(u32 player, u32 location, u32 source);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void RequestDiscardExcept(u32 player, u32 count, u16 unused, u16 by_opponent, u32 except);

s32 CostTranscendentWings(struct CardEffectArgs *args) {
    char text[256];
    s32 i;

    switch (EffectContext.cost_step) {
        case 0: {
            u32 found = LOCATION_NONE; /* it is not to be discarded */

            for (i = 0; i < (u8)Duelist[args->player].hand_count; i++) {
                u32 location = Duelist[args->player].hand[i];

                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_WINGED_KURIBOH_LV10:
                        if (found == LOCATION_NONE) found = location;
                }
            }
            for (i = 0; i < Duelist[args->player].deck_count; i++) {
                u32 location = Duelist[args->player].deck[i];

                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_WINGED_KURIBOH_LV10:
                        found = location;
                }
            }
            RequestDiscardExcept(args->player, 2, 0, 0, found);
            EffectContext.cost_step++;
            return 0;
        }
        case 1:
            if (args->player == 1) {
                s32 k;

                for (k = 0; k < 5; k++) {
                    u32 location = DUEL_FIELD->select.field[1][k];

                    if (location != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)))
                        switch (card_number_to_id[LOCATION_CARD(location).card]) {
                            case CARD_WINGED_KURIBOH:
                                MoveCardToGraveyard(args->player, location, args->location);
                                return 1;
                        }
                }
                return 1;
            }
            ReplaceStringInTemplate2(text, str_select_5_s_7_to_send_to_the_graveyard,
                                     GetCardNameFromOrdId((u16)CardIdToNumber(CARD_WINGED_KURIBOH)));
            AskQuestion(text);
            EffectContext.cost_step++;
            return 0;
        case 2:
            if (PickFieldLocation(PICK_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;

                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_WINGED_KURIBOH:
                        MoveCardToGraveyard(args->player, location, args->location);
                        return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
    }
    return 0;
}
