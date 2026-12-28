#include "global.h"
#include "structs/CardDetailScreen.h"
#include "structs/Duelist.h"

void DrawCardDetailScreen(void);
s32 IsDuelTimed(void);
void DrawDuelTimer(u32 seconds);
void DrawLevelOrSubtype(u32 card);
void DrawScrolledCardText(s32 y);
void ScrollCardDetailBackground(void);
u16 FadeInCardDetail(void);
u16 UpdateCardDetailScreen(void);
u16 FadeOutCardDetail(void);

/* 1 once it is closed */
u16 RunCardDetailScreen(void) {
    s32 time_up = 0;

    switch (CardDetailScreen.step) {
        case 0:
            CardDetailScreen.saved_dispcnt = REG_DISPCNT;
            DrawCardDetailScreen();
            CardDetailScreen.step++;
            return 0;
        case 1:
            if (CardDetailScreen.timer_shown && IsDuelTimed()) DrawDuelTimer(Duelist[0].timer);
            DrawLevelOrSubtype(CardDetailScreen.card);
            DrawScrolledCardText(CardDetailScreen.text_scroll);
            ScrollCardDetailBackground();
            if (FadeInCardDetail()) CardDetailScreen.step++;
            return 0;
        case 2:
            if (CardDetailScreen.timer_shown && IsDuelTimed()) {
                DrawDuelTimer(Duelist[0].timer);
                if (Duelist[0].timer == 0) time_up = 1;
            }
            DrawLevelOrSubtype(CardDetailScreen.card);
            DrawScrolledCardText(CardDetailScreen.text_scroll);
            ScrollCardDetailBackground();
            if (UpdateCardDetailScreen() || time_up) CardDetailScreen.step++;
            return 0;
        case 3:
            if (CardDetailScreen.timer_shown && IsDuelTimed()) DrawDuelTimer(Duelist[0].timer);
            DrawLevelOrSubtype(CardDetailScreen.card);
            DrawScrolledCardText(CardDetailScreen.text_scroll);
            ScrollCardDetailBackground();
            if (FadeOutCardDetail()) CardDetailScreen.step++;
            return 0;
    }
    REG_DISPCNT = CardDetailScreen.saved_dispcnt;
    return 1;
}
