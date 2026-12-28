#include "global.h"
#include "structs/SysState.h"
#include "structs/DuelField.h"

u16 FadeInDuelDisplay(void);
void ClearDuel(void);
void InitDuelState(void);
void SetUpCharacterDuel(u16 duel);
void SetUpStoryDuelDeck(u16 duel);
void TurnOffAnimationOptions(void);
void ForgetCurrentMusic(void);
void PlayDuelMusic(void);

/* a step of a DuelRunner */
u16 SetUpStoryDuel(void) {
    if (SysState.duel_substep == 0) {
        ClearDuel();
        InitDuelState();
        SetUpCharacterDuel(SysState.duel);
        SetUpStoryDuelDeck(SysState.duel);
        TurnOffAnimationOptions();
        DUEL_FIELD->select.duel_music_enabled = 1;
        ForgetCurrentMusic();
        PlayDuelMusic();
        SysState.duel_substep++;
        return 0;
    }
    return FadeInDuelDisplay();
}
