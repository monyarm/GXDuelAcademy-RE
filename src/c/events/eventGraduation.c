#include "global.h"
#include "structs/EventWork.h"
#include "structs/OptionPicker.h"
#include "structs/RoomState.h"
#include "flags.h"
#include "game/event.h"
#include "rooms.h"
#include "strings/system_string.h"
#include "characters.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
#include "structs/TextBox.h"

extern struct TextBox RoomTextBox;
void SetFlag(enum Flag flag);
void ClearFlag(enum Flag flag);
u32 AdvanceTime(void);
void UpdateHeadChecksum(void);
void DrawTextInBox(const void *text, s32 size);
u16 RunTextBox(u16 close);
void InitOptionPicker(struct OptionPicker *picker, void *canvas, u32 tile, u32 palette, u32 width,
                      enum OptionPickerFlag flags);
void PickYesOrNo(u16 no, u32 x, u32 y);
u16 RunOptionPicker(void);
u16 IsHeadChecksumValid(void);
void WriteSaveData(void);
s32 GetSfxState(s32 sound);
void ClearScreenFade(void);
s32 FadeOutToWhite(u32 speed);
void StopSoundOutput(void);
void ResetAndRestart(u32 flags);

#define DMA_FINISH(n)                                                             \
    DmaWait(n);                                                                   \
    {                                                                             \
        vu16 *dma_ = (vu16 *)DMA_REGS(n);                                         \
        dma_[5] &= ~((DMACNT_AT_SPECIAL | DMACNT_GAMEPAK | DMACNT_REPEAT) >> 16); \
        dma_[5] &= ~HIGH_HALF(DMACNT_ENABLE);                                     \
        dma_[5];                                                                  \
    }                                                                             \
    DmaWait(n)

/* the ending, the new title and the question whether to save; then the game starts over */
s32 EventGraduation(void) {
    u16 args[8];
    u32 i;

    if (!RoomState.work_cleared) {
        CLEAR_COMMAND_WORK();
    }
    switch (CommandWork.step) {
        case 0:
            CommandWork.step++;
            break;
        case 1:
            args[0] = 0;
            if (RunSubCommand(COMMAND_ENDING, args) == 1) CommandWork.step++;
            break;
        case 2:
            ClearFlag(FLAG_KING_OF_GAMES_CEREMONY);
            SetFlag(FLAG_BECAME_KING_OF_GAMES);
            SaveData.rooms[ROOM_DUEL_ACADEMY_PRINCIPALS_OFFICE].open = 1;
            SaveData.characters[CHARACTER_SHEPPARD].present = 1;
            SaveData.characters[CHARACTER_SHEPPARD].met = 1;
            SetFlag(FLAG_DAY_OVER);
            AdvanceTime();
            SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY;
            ClearFlag(FLAG_DAY_OVER);
            ClearFlag(FLAG_HOME_FOR_THE_NIGHT);
            for (i = 0; i < ROOM_COUNT; i++) SaveData.rooms[i].closed = 0;
            UpdateHeadChecksum();
            CommandWork.step++;
            break;
        case 3:
            DrawTextInBox(str_save_game_data_ok, 12);
            RoomTextBox.flags |= TEXT_BOX_WAIT;
            *BG_COLOR(0) = RGB(31, 31, 31);
            REG_DISPCNT = DISPCNT_OBJ;
            REG_BLDCNT = BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP);
            REG_BLDY = 0;
            CommandWork.step++;
            break;
        case 4:
            RunTextBox(0);
            if (SysState.text_box->step != TEXT_BOX_SHOWN) {
                REG_DISPCNT &= ~DISPCNT_BG1;
            } else {
                REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
                REG_WINOUT = WINCNT_BUILD(WINCNT_ALL, WINCNT_ALL | WINCNT_BLD);
                REG_WIN0H = WINDOW_RANGE(0, 240);
                REG_WIN0V = WINDOW_RANGE(136, 152);
                REG_DISPCNT |= DISPCNT_WIN0;
                REG_BLDCNT = BLDCNT_BLACK | BLDCNT_TOP(BLDCNT_ALL & ~BLDCNT_OBJ | BLDCNT_BACKDROP) |
                             BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
                REG_BLDY = 8;
                REG_DISPCNT |= DISPCNT_BG1;
                CommandWork.step++;
            }
            break;
        case 5:
            InitOptionPicker(&EventWork.picker, &ScreenWork, 0x3C0, 15, 24, OPTION_PICKER_MOSAIC);
            PickYesOrNo(0, 120, 136);
            EventWork.result = 0;
            CommandWork.step++;
            break;
        case 6:
            EventWork.result = RunOptionPicker();
            switch (EventWork.result) {
                case 1:
                case 2:
                    CommandWork.step++;
                    break;
            }
            break;
        case 7:
            REG_DISPCNT &= ~DISPCNT_OBJ;
            REG_WININ = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
            REG_WINOUT = WINCNT_BUILD(WINCNT_ALL | WINCNT_BLD, WINCNT_ALL | WINCNT_BLD);
            REG_WIN0H = WINDOW_RANGE(0, 240);
            REG_WIN0V = WINDOW_RANGE(0, 160);
            REG_DISPCNT &= ~DISPCNT_WIN0;
            REG_BLDCNT = BLDCNT_TOP(BLDCNT_ALL | BLDCNT_BACKDROP) | BLDCNT_BOT(BLDCNT_ALL | BLDCNT_BACKDROP);
            REG_BLDY = 0;
            switch (EventWork.result) {
                case 1:
                    CommandWork.step = 8;
                    break;
                case 2:
                    CommandWork.step = 9;
                    break;
            }
            break;
        case 8:
            if (IsHeadChecksumValid()) WriteSaveData();
            CommandWork.step++;
            break;
        case 9:
            if (GetSfxState(1) == 0) {
                ClearScreenFade();
                CommandWork.step++;
            }
            break;
        case 10:
            if (FadeOutToWhite(1)) CommandWork.step++;
            break;
        case 11:
            StopSoundOutput();
            DMA_FINISH(0);
            DMA_FINISH(1);
            DMA_FINISH(2);
            DMA_FINISH(3);
            ResetAndRestart(0xFF);
            break;
    }
    return 0;
}
