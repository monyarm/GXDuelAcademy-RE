#include "global.h"
#include "structs/TextState.h"
#include "structs/CardDetailScreen.h"
void InitCardDetailDisplay(void);
s32 CheckDuelPhaseValid(void);
void LoadDuelTimer(void);
void F_08002E18(u32 card, u32 atk, u32 def);
void F_080030A8(void);
void F_0800360C(u32 card);
void DrawTokenPicture(void *dst, u32 tile, u32 token, u32 a3, u32 a4);
void FormatSpecialSummonDescription(u32 token, char *out);
void DrawCardDetailText(const void *text);

void DrawCardDetailScreen(void) {
    char text[256];

    InitCardDetailDisplay();
    if (CardDetailScreen.timer_shown && CheckDuelPhaseValid()) LoadDuelTimer();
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
