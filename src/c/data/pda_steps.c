#include "global.h"
#include "game/steps.h"

u16 InitPda(void);
u16 FadeInPda(void);
u16 RunPdaFrame(void);
u16 FadeOutPda(void);
u16 RunPdaDuelRecordPage(void);
u16 RunPdaTrunkPage(void);
u16 RunPdaCalendarPage(void);
u16 RunPdaDeckList(void);
u16 RunPdaSavePage(void);
u16 RunPdaDuelistsPage(void);
u16 RunPdaSettingsPage(void);
u16 RunPdaLinkPage(void);
u16 OpenCardTrade(void);
u16 RunTradeCardPage(void);
u16 ExchangeTradeCards(void);
u16 RunTradeResult(void);
u16 FadeOutCardTrade(void);
u16 FadeInTimedDuelList(void);
u16 TimedDuelSelectionSm(void);
u16 FadeOutTimedDuelList(void);
u16 CloseTimedDuelList(void);
u16 StartPartOfDay(void);
u16 SetUpPartOfDay(void);
u16 StartDayMusic(void);
u16 InitDateDisplay(void);
u16 RunDateDisplay(void);
u16 GoToNextScreen(void);
u16 FadeInOpenedPack(void);
u16 RunOpenedPackPage(void);
u16 FadeOutOpenedPack(void);
u16 InitOpenedCardList(void);
u16 RunOpenedCardList(void);
u16 ClosePackOpening(void);

/* PulsePdaCursor goes up and down through them */
const u16 pda_cursor_colors[] = {
    RGB(0, 12, 4), RGB(0, 16, 5),  RGB(0, 20, 6),  RGB(0, 25, 8),
    RGB(2, 26, 9), RGB(4, 28, 11), RGB(6, 30, 13), RGB(8, 31, 15),
};

/* RunPda */
const StepFunc pda_steps[] = {
    InitPda, FadeInPda, RunPdaFrame, FadeOutPda, NULL,
};

/* RunPdaPage */
const StepFunc pda_pages[] = {
    RunPdaDuelRecordPage, RunPdaTrunkPage,    RunPdaCalendarPage, RunPdaDeckList, RunPdaSavePage,
    RunPdaDuelistsPage,   RunPdaSettingsPage, RunPdaLinkPage,     NULL,
};

/* frames SlidePda waits, by text speed */
const u16 pda_slide_delays[] = {2, 1, 0, 0};

/* RunCardTrade */
const StepFunc card_trade_steps[] = {
    OpenCardTrade, RunTradeCardPage, ExchangeTradeCards, RunTradeResult, FadeOutCardTrade, NULL,
};

/* RunTimedDuelSelect */
const StepFunc timed_duel_select_steps[] = {
    FadeInTimedDuelList, TimedDuelSelectionSm, FadeOutTimedDuelList, CloseTimedDuelList, NULL,
};

/* RunDay */
const StepFunc day_steps[] = {
    StartPartOfDay, SetUpPartOfDay, StartDayMusic, InitDateDisplay, RunDateDisplay, GoToNextScreen, NULL,
};

/* RunPackOpening */
const StepFunc pack_opening_steps[] = {
    FadeInOpenedPack, RunOpenedPackPage, FadeOutOpenedPack, InitOpenedCardList, FadeInOpenedPack, RunOpenedCardList,
    FadeOutOpenedPack,       ClosePackOpening,  NULL,
};
