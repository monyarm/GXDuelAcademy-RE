#include "global.h"
#include "game/steps.h"

u16 InitPda(void);
u16 F_080C51C4(void);
u16 RunPdaFrame(void);
u16 F_080C520C(void);
u16 RunPdaDuelRecordPage(void);
u16 RunPdaTrunkPage(void);
u16 F_080C564C(void);
u16 F_080C56EC(void);
u16 F_080C57E4(void);
u16 RunPdaMailPage(void);
u16 RunPdaRecordPage(void);
u16 RunPdaLinkPage(void);
u16 F_080C7FD4(void);
u16 RunTradeCardPage(void);
u16 F_080C8120(void);
u16 F_080C84A0(void);
u16 F_080C86AC(void);
u16 F_080C8B08(void);
u16 TimedDuelSelectionSm(void);
u16 F_080C93C8(void);
u16 F_080C93F0(void);
u16 StartPartOfDay(void);
u16 SetUpPartOfDay(void);
u16 StartDayMusic(void);
u16 InitDateDisplay(void);
u16 RunDateDisplay(void);
u16 GoToNextScreen(void);
u16 F_080D177C(void);
u16 F_080D17EC(void);
u16 F_080D1958(void);
u16 InitOpenedCardList(void);
u16 F_080D18EC(void);
u16 ClosePackOpening(void);

/* F_080C50C8 goes up and down through them */
const u16 pda_cursor_colors[] = {
    RGB(0, 12, 4), RGB(0, 16, 5),  RGB(0, 20, 6),  RGB(0, 25, 8),
    RGB(2, 26, 9), RGB(4, 28, 11), RGB(6, 30, 13), RGB(8, 31, 15),
};

/* RunPda */
const StepFunc pda_steps[] = {
    InitPda, F_080C51C4, RunPdaFrame, F_080C520C, NULL,
};

/* RunPdaPage */
const StepFunc pda_pages[] = {
    RunPdaDuelRecordPage, RunPdaTrunkPage,  F_080C564C,     F_080C56EC, F_080C57E4,
    RunPdaMailPage,       RunPdaRecordPage, RunPdaLinkPage, NULL,
};

/* frames SlidePda waits, by text speed */
const u16 pda_slide_delays[] = {2, 1, 0, 0};

/* RunCardTrade */
const StepFunc card_trade_steps[] = {
    F_080C7FD4, RunTradeCardPage, F_080C8120, F_080C84A0, F_080C86AC, NULL,
};

/* RunTimedDuelSelect */
const StepFunc timed_duel_select_steps[] = {
    F_080C8B08, TimedDuelSelectionSm, F_080C93C8, F_080C93F0, NULL,
};

/* RunDay */
const StepFunc day_steps[] = {
    StartPartOfDay, SetUpPartOfDay, StartDayMusic, InitDateDisplay, RunDateDisplay, GoToNextScreen, NULL,
};

/* RunPackOpening */
const StepFunc pack_opening_steps[] = {
    F_080D177C, F_080D17EC,       F_080D1958, InitOpenedCardList, F_080D177C, F_080D18EC,
    F_080D1958, ClosePackOpening, NULL,
};
