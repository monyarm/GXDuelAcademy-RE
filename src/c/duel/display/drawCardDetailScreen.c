#include "global.h"
#include "structs/TextState.h"
#include "structs/CardDetailScreen.h"
void InitCardDetailDisplay(void);
s32 IsDuelTimed(void);
void LoadDuelTimer(void);
void DrawCardDetailCard(u32 card, u32 atk, u32 def);
void DrawCardDetailName(void);
void DrawCardDetailDescription(u32 card);
void DrawTokenPicture(void *map, u32 cell, u32 token, u32 tile, u32 color);
void FormatSpecialSummonDescription(u32 token, char *out);
void DrawCardDetailText(const void *text);

void DrawCardDetailScreen(void) {
    char text[256];

    InitCardDetailDisplay();
    if (CardDetailScreen.timer_shown && IsDuelTimed()) LoadDuelTimer();
    if (!CardDetailScreen.is_token) {
        DrawCardDetailCard(CardDetailScreen.card, (u16)CardDetailScreen.atk, (u16)CardDetailScreen.def);
        DrawCardDetailName();
        DrawCardDetailDescription(CardDetailScreen.card);
    } else {
        DrawTokenPicture((void *)&VRAM, 130, CardDetailScreen.card, 2, 16);
        DrawCardDetailName();
        FormatSpecialSummonDescription(CardDetailScreen.card, text);
        DrawCardDetailText(text);
    }
}
