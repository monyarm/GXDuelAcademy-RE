#include "global.h"
#include "structs/CardDetailScreen.h"
#include "structs/Duelist.h"

void F_08003AD8(void);
s32 CheckDuelPhaseValid(void);
void DrawDuelTimer(u32 seconds);
void F_08003004(u32 card);
void F_080034FC(s32 y);
void F_080034C4(void);
u16 F_08003988(void);
u16 F_080039E8(void);
u16 F_080039B4(void);

/* a step of a card's page; returns 1 once it is closed */
u16 RunCardDetailScreen(void) {
    s32 time_up = 0;

    switch (CardDetailScreen.step) {
        case 0:
            CardDetailScreen.saved_dispcnt = REG_DISPCNT;
            F_08003AD8();
            CardDetailScreen.step++;
            return 0;
        case 1:
            if (CardDetailScreen.unk_0_2 && CheckDuelPhaseValid()) DrawDuelTimer(Duelist[0].timer);
            F_08003004(CardDetailScreen.card);
            F_080034FC(CardDetailScreen.text_scroll);
            F_080034C4();
            if (F_08003988()) CardDetailScreen.step++;
            return 0;
        case 2:
            if (CardDetailScreen.unk_0_2 && CheckDuelPhaseValid()) {
                DrawDuelTimer(Duelist[0].timer);
                if (Duelist[0].timer == 0) time_up = 1;
            }
            F_08003004(CardDetailScreen.card);
            F_080034FC(CardDetailScreen.text_scroll);
            F_080034C4();
            if (F_080039E8() || time_up) CardDetailScreen.step++;
            return 0;
        case 3:
            if (CardDetailScreen.unk_0_2 && CheckDuelPhaseValid()) DrawDuelTimer(Duelist[0].timer);
            F_08003004(CardDetailScreen.card);
            F_080034FC(CardDetailScreen.text_scroll);
            F_080034C4();
            if (F_080039B4()) CardDetailScreen.step++;
            return 0;
    }
    REG_DISPCNT = CardDetailScreen.saved_dispcnt;
    return 1;
}
