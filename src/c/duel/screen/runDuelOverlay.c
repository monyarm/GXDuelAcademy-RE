#include "global.h"
#include "structs/Duelist.h"
#include "structs/ScreenWork.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/screen.h"
#include "structs/CardDetailScreen.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

s32 IsDuelTimed(void);
void UpdateDuelDisplay(void);
s32 FadeOutDuelDisplay(void);
s32 FadeInDuelDisplay(void);
s32 ReloadDuelField(void);
void OpenCardDetailScreen(u16 card, u16 a, void *b, void *text_canvas);
u16 RunCardDetailScreen(void);
void BgResetOffsets(void);
void LoadDuelCardList(void);
s32 FadeInListInDuel(void);
s32 RunListInDuel(void);
s32 CloseListInDuel(void);
s32 LookAtField(void);
void InitCardListScreen(u32, u32, u32, u32);
s32 FadeInChainLines(void);
s32 WaitForChainLines(void);
s32 FadeOutChainLines(void);
void OpenActivationSettings(u32 card, u32 flags, u32 in_duel);
s32 FadeInActivationSettingsInDuel(void);
s32 RunActivationSettingsInDuel(void);
s32 CloseActivationSettingsInDuel(u32 save);
void OpenSettingsInDuel(void);
s32 FadeInSettingsInDuel(void);
s32 RunSettingsInDuel(void);
s32 CloseSettingsInDuel(void);
void StartDuelSetup(void);
s32 ShowDuelSettingPrompt(void);
s32 ChooseDuelSettings(void);
s32 RevealDuelFieldStep(void);
s32 FadeOutDuelSetup(void);
void OpenResultsInDuel(void);
s32 FadeInResultsInDuel(void);
s32 RunResultsInDuel(void);
s32 CloseResultsInDuel(void);
void LeaveLinkDuel(void);
s32 LoadLinkErrorStep(void);
s32 FadeInLinkError(void);
s32 WaitOnLinkError(void);
s32 FadeOutLinkError(void);
s32 FadeOut(u32 speed);
void SetUpPuzzleField(void);
s32 ShowAfterAFewTurns(void);

void RunDuelOverlay(void) {
    s32 time_is_up = 0;

    if (IsDuelTimed() && Duelist[0].timer == 0) time_is_up = 1;
    switch (DuelState.overlay) {
        case OVERLAY_NONE:
            UpdateDuelDisplay();
            break;
        case OVERLAY_CARD_DETAILS:
            switch (DuelState.details_step) {
                case 0:
                    UpdateDuelDisplay();
                    if (FadeOutDuelDisplay()) {
                        OpenCardDetailScreen(LOCATION_CARD(DuelState.details_location).card, 0, &ScreenWork,
                                             &SpecialWinScreen);
                        if (IS_TOKEN_SLOT(LOCATION_SLOT(DuelState.details_location)))
                            CardDetailScreen.is_token = 1;
                        CardDetailScreen.timer_shown = 1;
                        DuelState.details_step++;
                    }
                    break;
                case 1:
                    if (RunCardDetailScreen()) {
                        BgResetOffsets();
                        DuelState.details_step++;
                    }
                    break;
                case 2:
                    if (ReloadDuelField()) DuelState.details_step++;
                    break;
                default:
                    UpdateDuelDisplay();
                    if (FadeInDuelDisplay()) DuelState.overlay = OVERLAY_NONE;
                    break;
            }
            break;
        case OVERLAY_CARD_LIST:
            switch (DuelState.list_step) {
                case 0:
                    UpdateDuelDisplay();
                    if (FadeOutDuelDisplay()) {
                        LoadDuelCardList();
                        DuelState.list_step++;
                    }
                    break;
                case 1:
                    if (FadeInListInDuel()) DuelState.list_step++;
                    break;
                case 2:
                    if (RunListInDuel() || time_is_up) DuelState.list_step++;
                    break;
                case 3:
                    if (CloseListInDuel()) {
                        BgResetOffsets();
                        DuelState.list_step++;
                    }
                    break;
                case 4:
                    if (ReloadDuelField()) DuelState.list_step++;
                    break;
                case 5:
                    UpdateDuelDisplay();
                    if (FadeInDuelDisplay()) {
                        if (DuelState.looking_at_field) DuelState.list_step++;
                        else DuelState.overlay = OVERLAY_NONE;
                    }
                    break;
                case 6:
                    if (LookAtField() || time_is_up) {
                        DuelState.looking_at_field = 0;
                        InitCardListScreen(1, 0, 0, LIST_SHOWN);
                        DuelState.list_step = 0;
                    }
                    break;
            }
            break;
        case OVERLAY_CHAIN:
            switch (DuelState.chain_step) {
                case 0:
                    REG_BLDY = DuelFieldState.frames++;
                    if (DuelFieldState.frames > 8) {
                        DuelFieldState.frames = 0;
                        DuelState.chain_step++;
                    }
                    break;
                case 1:
                    if (FadeInChainLines()) DuelState.chain_step++;
                    break;
                case 2:
                    if (WaitForChainLines()) DuelState.chain_step++;
                    break;
                case 3:
                    if (FadeOutChainLines()) DuelState.chain_step++;
                    break;
                case 4:
                    REG_BLDY = 8 - DuelFieldState.frames++;
                    if (DuelFieldState.frames > 8) {
                        DuelFieldState.frames = 0;
                        UpdateDuelDisplay();
                        DuelState.overlay = OVERLAY_NONE;
                    }
                    break;
            }
            break;
        case OVERLAY_ACTIVATION_SETTINGS:
            switch (DuelState.settings_step) {
                case 0:
                    UpdateDuelDisplay();
                    if (FadeOutDuelDisplay()) {
                        OpenActivationSettings(DuelState.settings_card, DuelState.settings_flags, 1);
                        DuelState.settings_step++;
                    }
                    break;
                case 1:
                    if (FadeInActivationSettingsInDuel()) DuelState.settings_step++;
                    break;
                case 2:
                    if (RunActivationSettingsInDuel() || time_is_up) DuelState.settings_step++;
                    break;
                case 3:
                    if (CloseActivationSettingsInDuel(1)) {
                        BgResetOffsets();
                        DuelState.settings_step++;
                    }
                    break;
                case 4:
                    if (ReloadDuelField()) DuelState.settings_step++;
                    break;
                default:
                    UpdateDuelDisplay();
                    if (FadeInDuelDisplay()) DuelState.overlay = OVERLAY_NONE;
                    break;
            }
            break;
        case OVERLAY_OPTIONS:
            switch (DuelState.options_step) {
                case 0:
                    UpdateDuelDisplay();
                    if (FadeOutDuelDisplay()) {
                        OpenSettingsInDuel();
                        DuelState.options_step++;
                    }
                    break;
                case 1:
                    if (FadeInSettingsInDuel()) DuelState.options_step++;
                    break;
                case 2:
                    if (RunSettingsInDuel() || time_is_up) DuelState.options_step++;
                    break;
                case 3:
                    if (CloseSettingsInDuel()) DuelState.options_step++;
                    break;
                case 4:
                    if (ReloadDuelField()) DuelState.options_step++;
                    break;
                default:
                    UpdateDuelDisplay();
                    if (FadeInDuelDisplay()) DuelState.overlay = OVERLAY_NONE;
                    break;
            }
            break;
        case OVERLAY_SETUP:
            switch (DuelState.setup_step) {
                case 0:
                    StartDuelSetup();
                    DuelState.setup_step++;
                    return;
                case 1:
                    if (ShowDuelSettingPrompt()) DuelState.setup_step++;
                    return;
                case 2:
                    if (ChooseDuelSettings()) {
                        if (DuelState.setup_prompt == SETUP_DUEL_TYPE) DuelState.setup_step++;
                        DuelState.setup_step++;
                    }
                    return;
                case 3:
                    if (RevealDuelFieldStep()) {
                        UpdateDuelDisplay();
                        DuelState.overlay = OVERLAY_NONE;
                    }
                    return;
                case 4:
                    if (FadeOutDuelSetup()) DUEL_FIELD->select.setup_done = 1;
                    return;
            }
            /* no break, but the step is never above 4 */
        case OVERLAY_RESULTS:
            switch (DuelState.results_step) {
                case 0:
                    UpdateDuelDisplay();
                    if (FadeOutDuelDisplay()) {
                        OpenResultsInDuel();
                        DuelState.results_step++;
                    }
                    break;
                case 1:
                    if (FadeInResultsInDuel()) DuelState.results_step++;
                    break;
                case 2:
                    if (RunResultsInDuel() || time_is_up) DuelState.results_step++;
                    break;
                case 3:
                    if (CloseResultsInDuel()) DuelState.results_step++;
                    break;
                case 4:
                    if (ReloadDuelField()) DuelState.results_step++;
                    break;
                default:
                    UpdateDuelDisplay();
                    if (FadeInDuelDisplay()) DuelState.overlay = OVERLAY_NONE;
                    break;
            }
            break;
        case OVERLAY_LINK_ERROR:
            switch (DuelState.link_error_step) {
                case 0:
                    if (FadeOutDuelDisplay()) {
                        SysState.vblank_callback = 0;
                        REG_IME = 0;
                        REG_IE &= ~IE_HBLANK;
                        REG_IME = 1;
                        REG_IME = 0;
                        REG_IE &= ~IE_HBLANK;
                        IrqHandlerTable[IRQ_HBLANK] = 0;
                        REG_IME = 1;
                        BgResetOffsets();
                        LeaveLinkDuel();
                        DuelState.link_error_step++;
                    }
                    break;
                case 1:
                    if (LoadLinkErrorStep()) DuelState.link_error_step++;
                    break;
                case 2:
                    if (FadeInLinkError()) DuelState.link_error_step++;
                    break;
                case 3:
                    if (WaitOnLinkError()) DuelState.link_error_step++;
                    break;
                case 4:
                    if (FadeOutLinkError()) DuelState.link_error_step++;
                    break;
            }
            break;
        case OVERLAY_LATER:
            switch (DuelState.list_step) {
                case 0:
                    UpdateDuelDisplay();
                    DuelState.later_step = 0;
                    DuelState.list_step++;
                    break;
                case 1:
                    UpdateDuelDisplay();
                    DuelState.later_step++;
                    if (DuelState.later_step > 29) DuelState.list_step++;
                    break;
                case 2:
                    UpdateDuelDisplay();
                    if (FadeOut(1)) {
                        DuelFieldState.shown = 0;
                        SysState.vblank_callback = 0;
                        SetUpPuzzleField();
                        DuelState.list_step++;
                    }
                    break;
                case 3:
                    if (ShowAfterAFewTurns()) DuelState.list_step++;
                    break;
                case 4:
                    if (ReloadDuelField()) DuelState.list_step++;
                    break;
                default:
                    UpdateDuelDisplay();
                    if (FadeInDuelDisplay()) DuelState.overlay = OVERLAY_NONE;
                    break;
            }
            break;
    }
}
