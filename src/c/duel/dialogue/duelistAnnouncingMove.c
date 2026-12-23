#include "global.h"
#include "structs/DuelState.h"
#include "structs/TextState.h"
#include "game/action.h"
u16 CardIdToNumber(u32 id);
const char *GetCardNameFromOrdId(u16 card);
void ReplaceMonsterOrSpellInTemplate(const char *template, const char *first, const char *second);
void QueueActionParams3(u32 action, u32 a, u32 b, u32 c);
extern u8 DuelState_unk_43B[] asm("DuelState+0x43B");

/* a duelist says a line about up to two cards (Konami ids, 0 for none) */
void DuelistAnnouncingMove(u16 player, u16 kind, const char *text, u16 card, u16 other) {
    const char *card_name = NULL;
    const char *other_name = NULL;

    if (card != 0) card_name = GetCardNameFromOrdId(CardIdToNumber(card));
    if (other != 0) other_name = GetCardNameFromOrdId(CardIdToNumber(other));
    ReplaceMonsterOrSpellInTemplate(text, card_name, other_name);
    QueueActionParams3(257, (u16)((u8)player | (u8)kind << 8), (u16)(u32)DuelState_unk_43B,
                       (u32)DuelState_unk_43B >> 16);
}
