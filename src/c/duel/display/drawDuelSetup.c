#include "global.h"
#include "structs/DuelSettings.h"
#include "structs/DuelState.h"

void DrawCoinCall(void);
void DrawTurnOrderChoice(void);
void DrawOpponentCoinCall(void);
void DrawLinkCoinCall(void);
void DrawLinkTurnOrderChoice(void);
void DrawOpponentTurnOrderChoice(void);
void DrawDuelTypeChoice(void);
void DrawTimeLimitChoice(void);
void DrawSettingsConfirmation(void);
void DrawTransmitting(void);

void DrawDuelSetup(void) {
    switch (DuelState.setup_prompt) {
        case SETUP_COIN_CALL:
            if (DuelSettings.step != 3) DrawCoinCall();
            break;
        case SETUP_TURN_ORDER:
        case SETUP_OPPONENT_TURN_ORDER:
            DrawTurnOrderChoice();
            break;
        case SETUP_LINK_OPPONENT_COIN_CALL:
            if (DuelSettings.step != 3) DrawOpponentCoinCall();
            break;
        case SETUP_LINK_COIN_CALL:
            DrawLinkCoinCall();
            break;
        case SETUP_LINK_TURN_ORDER:
            DrawLinkTurnOrderChoice();
            break;
        case SETUP_LINK_OPPONENT_TURN_ORDER:
            DrawOpponentTurnOrderChoice();
            break;
        case SETUP_DUEL_TYPE:
            DrawDuelTypeChoice();
            break;
        case SETUP_TIME_LIMIT:
            DrawTimeLimitChoice();
            break;
        case SETUP_CONFIRMATION:
            DrawSettingsConfirmation();
            break;
        case SETUP_TRANSMITTING:
        case SETUP_TRANSMITTING_ALL:
            DrawTransmitting();
            break;
    }
}
