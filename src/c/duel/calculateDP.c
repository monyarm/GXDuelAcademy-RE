#include "global.h"
#include "card_ids.h"
#include "duels.h"
#include "game/card.h"
#include "game/duel_results.h"
#include "strings/debug_strings.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

void IncrementDP(u32 points);
void StrCopy(char *out, const char *text);
void StrCat(char *out, const char *text);

static inline s32 LeftOf(s32 right, s32 width) {
    return right - (u8)width;
}

/* the DP in the line below the list */
#define DRAW_TOTAL(points)                                   \
    InitResultLinesCanvas();                                 \
    DrawText(2, 8, TEXT_OUTLINE | TEXT_BLUE, str_dp_earned); \
    DrawText(2, 8, TEXT_WHITE, str_dp_earned);               \
    DRAW_NUMBER_OUTLINED(192, 20, TEXT_BLUE, points);        \
    CopyResultTextToBg();                                    \
    IncrementDP(points)

/* the DP for something counted: "count = points" */
#define DRAW_STAT(text, count, points)               \
    DRAW_OUTLINED(10, y, TEXT_DARK_GRAY, text);      \
    y += 12;                                         \
    DRAW_NUMBER_OUTLINED(206, y, TEXT_BLUE, points); \
    x = LeftOf(198, GetNumberWidth(points, 10));     \
    DrawText(x, y, TEXT_WHITE, str_equals);          \
    x -= 24;                                         \
    DRAW_NUMBER_OUTLINED(x, y, TEXT_RED, count);     \
    y += 14

/* what the DP so far are multiplied with */
#define DRAW_FACTOR(factor, color)                                          \
    StrCopy(text, str_dp_earned);                                           \
    StrCat(text, factor);                                                   \
    DrawText(216 - GetTextWidth(text), y, TEXT_OUTLINE | TEXT_WHITE, text); \
    DrawText(216 - GetTextWidth(text), y, color, text)

/* works out the DP for a won duel, lists them and gives them to the player; returns the height of the list */
s32 CalculateDP(void) {
    char text[256];
    u32 points = 0;
    s32 y;
    u16 card = 0;
    s32 x;

    InitResultTextCanvas(0);
    if (SysState.duel == DUEL_FONTAINE_DROPOUT) {
        points = Duelist[0].life_points;
        DRAW_OUTLINED(10, 2, TEXT_DARK_GRAY, str_remaining_lp);
        DRAW_NUMBER_OUTLINED(206, 14, TEXT_BLUE, points);
        CopyResultCanvasToBg();
        DRAW_TOTAL(points);
        return 28;
    }
    DRAW_OUTLINED(10, 2, TEXT_DARK_GRAY, str_victory_conditions_2);
    y = 14;
    switch (SysState.win_reason) {
        case WIN_REASON_LIFE_POINTS:
            DrawText(30, y, TEXT_WHITE, str_your_opponent_has_0_lp);
            points += 100;
            break;
        case WIN_REASON_NO_CARD_TO_DRAW:
            DrawText(30, y, TEXT_WHITE, str_your_opponents_deck_is_empty);
            points += 500;
            break;
        case WIN_REASON_EXODIA:
            card = CardIdToNumber(CARD_EXODIA_THE_FORBIDDEN_ONE);
            points += 500;
            break;
        case WIN_REASON_DESTINY_BOARD:
            card = CardIdToNumber(CARD_DESTINY_BOARD);
            points += 3000;
            break;
        case WIN_REASON_FINAL_COUNTDOWN:
            card = CardIdToNumber(CARD_FINAL_COUNTDOWN);
            points += 1000;
            break;
    }
    if (card) DrawText(30, y, TEXT_WHITE, CardName(card));
    DRAW_NUMBER_OUTLINED(206, y, TEXT_BLUE, points);
    y += 14;
    if (Duelist[1].total_damage) {
        u32 bonus = Duelist[1].total_damage / 100u;

        points += bonus;
        DRAW_STAT(str_total_damage_dealt_to_opponent, Duelist[1].total_damage, bonus);
    }
    if (Duelist[1].battle_damage) {
        u32 bonus = Duelist[1].battle_damage / 100u;

        points += bonus;
        DRAW_STAT(str_total_damage_dealt_in_battle, Duelist[1].battle_damage, bonus);
    }
    if (Duelist[1].monsters_destroyed_in_battle) {
        s32 bonus = Duelist[1].monsters_destroyed_in_battle * 50;

        DRAW_STAT(str_of_monsters_destroyed_in_battle, Duelist[1].monsters_destroyed_in_battle, bonus);
        points += bonus;
    }
    if (DUEL_FIELD->select.turn < 6 || DUEL_FIELD->select.turn > 40) {
        DRAW_OUTLINED(10, y, TEXT_DARK_GRAY, str_of_turns);
        DrawSjisNumber(100, y, TEXT_OUTLINE | TEXT_WHITE,
                       DUEL_FIELD->select.turn + 1 > 999 ? 999 : DUEL_FIELD->select.turn + 1);
        DrawSjisNumber(100, y, TEXT_BLUE, DUEL_FIELD->select.turn + 1);
        y += 12;
        switch (DUEL_FIELD->select.turn) {
            case 0:
            case 1:
                points *= 10;
                DRAW_FACTOR(str_times_10, TEXT_BLUE);
                break;
            case 2:
            case 3:
                points *= 5;
                DRAW_FACTOR(str_times_5, TEXT_BLUE);
                break;
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
                points *= 2;
                DRAW_FACTOR(str_times_2, TEXT_BLUE);
                break;
            default:
                if (DUEL_FIELD->select.turn > 40) {
                    points /= 2;
                    DRAW_FACTOR(str_divided_by_2, TEXT_RED);
                }
                break;
        }
        y += 14;
    }
    CopyResultCanvasToBg();
    DRAW_TOTAL(points);
    return y;
}
