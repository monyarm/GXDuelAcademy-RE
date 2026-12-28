#include "global.h"
#include "structs/TextState.h"
#include "structs/CardDetailScreen.h"
void InitCardDetailDisplay(void);
s32 IsDuelTimed(void);
void LoadDuelTimer(void);
void F_08002E18(u32 card, u32 atk, u32 def);
void F_080030A8(void);
void F_0800360C(u32 card);
void DrawTokenPicture(void *map, u32 cell, u32 token, u32 tile, u32 color);
void FormatSpecialSummonDescription(u32 token, char *out);
void DrawCardDetailText(const void *text);

void DrawCardDetailScreen(void) {
    char text[256];

    InitCardDetailDisplay();
    if (CardDetailScreen.timer_shown && IsDuelTimed()) LoadDuelTimer();
    if (!CardDetailScreen.is_token) {
        F_08002E18(CardDetailScreen.card, (u16)CardDetailScreen.atk, (u16)CardDetailScreen.def);
        F_080030A8();
        F_0800360C(CardDetailScreen.card);
    } else {
        DrawTokenPicture((void *)&VRAM, 130, CardDetailScreen.card, 2, 16);
        F_080030A8();
        FormatSpecialSummonDescription(CardDetailScreen.card, text);
        DrawCardDetailText(text);
    }
}
