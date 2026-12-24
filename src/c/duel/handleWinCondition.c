#include "global.h"
#include "structs/Duelist.h"
#include "structs/DuelField.h"
#include "structs/SysState.h"

u16 CheckExodiaPieces(s32 player);
u16 CheckBoardDestinyFiveCards(s32 player);
u16 IsDuelTimed(void);

/* ends the duel if a duelist has won or lost; 1 if so. In a link duel the GBA whose turn it is not decides nothing. */
s32 HandleWinCondition(void) {
    if (SysState.duel_linked && DUEL_FIELD->select.turn_player) return 0;
    DUEL_FIELD->select.duel_result = DUEL_DRAWN;
    SysState.win_reason = 0;
    if (Duelist[0].life_points == 0 || Duelist[1].life_points == 0) {
        if ((u32)Duelist[0].life_points > (u32)Duelist[1].life_points)
            DUEL_FIELD->select.duel_result = DUEL_WON;
        if ((u32)Duelist[0].life_points < (u32)Duelist[1].life_points)
            DUEL_FIELD->select.duel_result = DUEL_LOST;
        if (Duelist[0].life_points == 0 && Duelist[1].life_points == 0)
            DUEL_FIELD->select.duel_result = DUEL_DRAWN;
        DUEL_FIELD->select.duel_over = 1;
        SysState.win_reason = WIN_REASON_LIFE_POINTS;
        return 1;
    }
    if (Duelist[0].cannot_draw || Duelist[1].cannot_draw) {
        if (!Duelist[0].cannot_draw) DUEL_FIELD->select.duel_result = DUEL_WON;
        if (!Duelist[1].cannot_draw) DUEL_FIELD->select.duel_result = DUEL_LOST;
        DUEL_FIELD->select.duel_over = 1;
        SysState.win_reason = WIN_REASON_NO_CARD_TO_DRAW;
        return 1;
    }
    Duelist[0].has_exodia = CheckExodiaPieces(0);
    Duelist[1].has_exodia = CheckExodiaPieces(1);
    if (Duelist[0].has_exodia || Duelist[1].has_exodia) {
        if (!Duelist[1].has_exodia) DUEL_FIELD->select.duel_result = DUEL_WON;
        if (!Duelist[0].has_exodia) DUEL_FIELD->select.duel_result = DUEL_LOST;
        DUEL_FIELD->select.duel_over = 1;
        SysState.win_reason = WIN_REASON_EXODIA;
        return 1;
    }
    Duelist[0].has_destiny_board = CheckBoardDestinyFiveCards(0);
    Duelist[1].has_destiny_board = CheckBoardDestinyFiveCards(1);
    if (Duelist[0].has_destiny_board || Duelist[1].has_destiny_board) {
        if (!Duelist[1].has_destiny_board) DUEL_FIELD->select.duel_result = DUEL_WON;
        if (!Duelist[0].has_destiny_board) DUEL_FIELD->select.duel_result = DUEL_LOST;
        DUEL_FIELD->select.duel_over = 1;
        SysState.win_reason = WIN_REASON_DESTINY_BOARD;
        return 1;
    }
    if (Duelist[0].countdown_turns == 20 || Duelist[1].countdown_turns == 20) {
        if (Duelist[1].countdown_turns < 20u) DUEL_FIELD->select.duel_result = DUEL_WON;
        if (Duelist[0].countdown_turns < 20u) DUEL_FIELD->select.duel_result = DUEL_LOST;
        DUEL_FIELD->select.duel_over = 1;
        SysState.win_reason = WIN_REASON_FINAL_COUNTDOWN;
        return 1;
    }
    if (IsDuelTimed()) {
        if (Duelist[0].timer == 0) {
            DUEL_FIELD->select.duel_result = DUEL_LOST;
            DUEL_FIELD->select.duel_over = 1;
            SysState.win_reason = WIN_REASON_TIME_UP;
            return 1;
        }
        if (Duelist[1].timer == 0) {
            DUEL_FIELD->select.duel_result = DUEL_WON;
            DUEL_FIELD->select.duel_over = 1;
            SysState.win_reason = WIN_REASON_TIME_UP;
            return 1;
        }
    }
    return 0;
}
