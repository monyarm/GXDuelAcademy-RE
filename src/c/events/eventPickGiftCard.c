#include "global.h"
#include "card_types.h"
#include "game/event.h"
#include "game/save.h"
#include "game/text.h"
#include "strings/text_pool.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

extern char MessageText[];

/* the part of RoomState a command may use */
struct CommandWork
{
    u16 step;
    s16 wait_frames;
    s16 counters[8];
};
extern struct CommandWork CommandWork asm("NextScreen");

s32 OpenFilteredTrunkList(u16 kind, u16 categories, u16 stat, u16 op, u16 value);
s32 RunTrunkListSteps(void);
s32 GetPickedListCard(void);
void RemoveCardFromTrunk(s16 card, s32 count);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void StartMessage(const char *text, u32 size);
u32 RunMessage(void);
void ClearScreenFade(void);
s32 FadeOut(s32 speed);
s32 FadeIn(s32 speed);
void RoomCleanupForMenu(u32);
s32 RoomMenuTransitionUpdate(u32, u32);
void FadeScreenToBlack(void);
void UpdateHeadChecksum(void);

/* the player picks a Monster Card of Level 4 or more, which leaves the trunk */
s32 EventPickGiftCard(void) {
    s32 done = 0;
    char *text = MessageText;
    u16 count[8]; /* only the first is used */
    u32 i;

    if (!RoomState.unk_154_7) {
        CommandWork.step = 0;
        CommandWork.wait_frames = 0;
        for (i = 0; i < 8; i++) CommandWork.counters[i] = 0;
        RoomState.unk_154_7 = 1;
    }
    switch (CommandWork.step) {
        case 0:
            CommandWork.step++;
            break;
        case 1:
            count[0] = CountUnusedCards(0, 15, 4, 5, 4);
            if (count[0]) {
                ClearScreenFade();
                CommandWork.step++;
            } else CommandWork.step = 10;
            break;
        case 2:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) {
                RoomCleanupForMenu(0);
                CommandWork.step++;
            }
            break;
        case 3:
            if (OpenFilteredTrunkList(1, 15, 4, 5, 4) == 1) CommandWork.step++;
            break;
        case 4:
            if (RunTrunkListSteps() == 1) {
                CommandWork.counters[0] = GetPickedListCard();
                CommandWork.step++;
            }
            break;
        case 5:
            if (RoomMenuTransitionUpdate(0, 0) == 1) {
                FadeScreenToBlack();
                CommandWork.step++;
            }
            break;
        case 6:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1) == 1) {
                done = 0;
                CommandWork.step++;
            }
            break;
        case 7:
            RemoveCardFromTrunk(CommandWork.counters[0], 1);
            CommandWork.step++;
            break;
        case 8:
#ifdef REGION_JP
            if (SAVE_JAPANESE_NAMES)
#else
            if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES)
#endif
                ReplaceStringInTemplate2(text, str_gave_card_as_present,
                                         card_names_jp + card_name_offsets_jp[CommandWork.counters[0]]);
            else
                ReplaceStringInTemplate2(text, str_gave_card_as_present,
                                         card_names + card_name_offsets_lookup[CommandWork.counters[0]]);
            StartMessage(text, 12);
            CommandWork.step++;
            break;
        case 9:
            if (RunMessage() == 5) {
                REG_DISPCNT &= ~DISPCNT_BG1;
                CommandWork.step++;
            } else REG_DISPCNT |= DISPCNT_BG1;
            break;
        case 10:
            UpdateHeadChecksum();
            CommandWork.step++;
            break;
        default:
            done = 1;
            break;
    }
    return done;
}
