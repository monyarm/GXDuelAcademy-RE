#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/duel_results.h"
#include "strings/debug_strings.h"
#include "strings/system_string.h"
#include "structs/DuelCard.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"

void StrCopy(char *out, const char *text);
void StrCat(char *out, const char *text);
const char *GetCardNameFromOrdId(u16 card);

/* the name of the card with this id in the language of the options */
#define CARD_NAME_OF(id)                                                 \
    (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES                            \
         ? card_names_jp + card_name_offsets_jp[(u16)CardIdToNumber(id)] \
         : card_names + card_name_offsets_lookup[(u16)CardIdToNumber(id)])

#define DRAW_EFFECT(active, id)                                                \
    if (active) {                                                              \
        DrawText(24, y, TEXT_WHITE, GetCardNameFromOrdId(CardIdToNumber(id))); \
        y += 14;                                                               \
    }

#define DRAW_STAT(text, value)                          \
    if (value) {                                        \
        DRAW_OUTLINED(10, y, TEXT_DARK_GRAY, text);     \
        y += 14;                                        \
        DRAW_NUMBER_OUTLINED(204, y, TEXT_BLUE, value); \
        y += 16;                                        \
    }

/* "Turns Passed" at the right edge, and the number's place to the left of it */
#define DRAW_TURNS_PASSED(passed)                                               \
    DrawText(214 - GetTextWidth(passed), y, TEXT_OUTLINE | TEXT_WHITE, passed); \
    DrawText(214 - GetTextWidth(passed), y, TEXT_DARK_GRAY, passed);            \
    x -= GetTextWidth(passed)

/* an effect that counts turns, with whose it is behind its name */
#define DRAW_TURNS(active, id, whose, turns, color) \
    if (active) {                                   \
        StrCopy(text, CARD_NAME_OF(id));            \
        StrCat(text, str_open_paren);               \
        StrCat(text, whose);                        \
        StrCat(text, str_close_paren);              \
        DRAW_OUTLINED(10, y, TEXT_DARK_GRAY, text); \
        y += 14;                                    \
        x = 202;                                    \
        if (turns <= 1) {                           \
            DRAW_TURNS_PASSED(str_turn_passed);     \
        } else {                                    \
            DRAW_TURNS_PASSED(str_turns_passed);    \
        }                                           \
        DRAW_NUMBER_OUTLINED(x, y, color, turns);   \
        y += 16;                                    \
    }

/* what goes on in the duel so far; returns the height of the list */
s32 DrawMidDuelProgress(void) {
    char text[256];
    s32 y = 2;
    s32 i, x;

    InitResultTextCanvas(1);
    if (Duelist[0].crush_card_virus_turns || Duelist[0].listed_location_count || Duelist[0].waboku_active ||
        Duelist[0].destruction_punch_active || Duelist[0].d_tribe_active ||
        Duelist[0].mokey_mokey_smackdown_active || Duelist[0].threatening_roar_active ||
        Duelist[0].deck_devastation_virus_turns || Duelist[0].winged_kuriboh_active ||
        Duelist[0].kaminote_blow_active) {
        DRAW_OUTLINED(10, y, TEXT_DARK_GRAY, str_effects_that_can_be_used_during_turn);
        y += 14;
        DRAW_EFFECT(Duelist[0].crush_card_virus_turns, CARD_ORD_4667)
        for (i = 0; i < Duelist[0].listed_location_count; i++) {
            DrawText(34, y, TEXT_WHITE,
                     GetCardNameFromOrdId(LOCATION_U8_CARD(Duelist[0].listed_locations[i]).card));
            y += 14;
        }
        DRAW_EFFECT(Duelist[0].waboku_active, CARD_WABOKU)
        DRAW_EFFECT(Duelist[0].destruction_punch_active, CARD_ORD_5267)
        DRAW_EFFECT(Duelist[0].d_tribe_active, CARD_ORD_5550)
        DRAW_EFFECT(Duelist[0].blue_eyes_attacked, CARD_BURST_STREAM_OF_DESTRUCTION)
        DRAW_EFFECT(Duelist[0].mokey_mokey_smackdown_active, CARD_MOKEY_MOKEY_SMACKDOWN)
        DRAW_EFFECT(Duelist[0].threatening_roar_active, CARD_THREATENING_ROAR)
        DRAW_EFFECT(Duelist[0].deck_devastation_virus_turns, CARD_ORD_6284)
        DRAW_EFFECT(Duelist[0].winged_kuriboh_active, CARD_WINGED_KURIBOH)
        DRAW_EFFECT(Duelist[0].kaminote_blow_active, CARD_KAMINOTE_BLOW)
        y += 4;
    }
    DRAW_STAT(str_total_damage_dealt_to_opponent, Duelist[1].total_damage)
    DRAW_STAT(str_total_damage_dealt_in_battle, Duelist[1].battle_damage)
    DRAW_STAT(str_of_opponents_monsters_destroyed, Duelist[1].monsters_destroyed)
    DRAW_STAT(str_of_monsters_destroyed_in_battle, Duelist[1].monsters_destroyed_in_battle)
    DRAW_TURNS(Duelist[0].countdown_active, CARD_FINAL_COUNTDOWN, ui_you, Duelist[0].countdown_turns,
               TEXT_BLUE)
    DRAW_TURNS(Duelist[1].countdown_active, CARD_FINAL_COUNTDOWN, ui_opponent, Duelist[1].countdown_turns,
               TEXT_RED)
    DRAW_TURNS(Duelist[0].crush_card_virus_turns, CARD_ORD_4667, ui_you, Duelist[0].crush_card_virus_turns,
               TEXT_BLUE)
    DRAW_TURNS(Duelist[1].crush_card_virus_turns, CARD_ORD_4667, ui_opponent,
               Duelist[1].crush_card_virus_turns, TEXT_RED)
    CopyResultCanvasToBg();
    return y;
}
