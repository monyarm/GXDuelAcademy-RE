#ifndef GAME_FIELD_COMMANDS_H
#define GAME_FIELD_COMMANDS_H

#include "structs/CardListParams.h"
/* What the two functions share that move the cursor on the field and open the command menu of what is under it:
   RunFieldCommands and RunResponseCommands. They return 0 while it goes on, 1 when the player leaves with B, 2 when
   DuelState.command is chosen. */

#include "audio_ids.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/SysState.h"

u32 RunCommandMenu(void);
void ShowCardDetailsAt(u32 location);
void StartEffectCardList(enum EffectListSource source, u32 player);
void ShowCardPile(u32 source, u32 player);
void ShowActivationSettingsAt(u32 location);
u16 PickFieldPlace(void);
void StartCommandMenu(void);

#define SHOW_PILE(source, player)        \
    StartEffectCardList(source, player); \
    ShowCardPile(source, player)

/* the menu is open: the commands that only show something are carried out here, for the others the caller returns 2 */
#define RUN_OPEN_COMMAND_MENU()                                                       \
    if (RunCommandMenu() == 2) {                                                      \
        switch (DuelState.command) {                                                  \
            case COMMAND_DETAILS:                                                     \
                switch (DuelState.command_zone) {                                     \
                    case ZONE_MONSTER:                                                \
                    case ZONE_SPELL_TRAP:                                             \
                    case ZONE_FIELD:                                                  \
                    case ZONE_HAND:                                                   \
                        if (DuelState.command_location != LOCATION_NONE)              \
                            ShowCardDetailsAt(DuelState.command_location);            \
                        break;                                                        \
                    case ZONE_FUSION_DECK:                                            \
                        SHOW_PILE(EFFECT_LIST_FUSION_DECK, DuelState.command_player); \
                        break;                                                        \
                    case ZONE_DECK:                                                   \
                        SHOW_PILE(EFFECT_LIST_DECK, DuelState.command_player);        \
                        break;                                                        \
                }                                                                     \
                break;                                                                \
            case COMMAND_ACTIVATION_SETTING:                                          \
                ShowActivationSettingsAt(DuelState.command_location);                 \
                break;                                                                \
            default:                                                                  \
                return 2;                                                             \
        }                                                                             \
    }

/* opens the menu of a pile, unless it has no commands */
#define OPEN_PILE_MENU(pile_commands, player, zone, index) \
    DuelState.commands = pile_commands;                    \
    if (DuelState.commands) {                              \
        DuelState.command_location = 0;                    \
        DuelState.command_player = player;                 \
        DuelState.command_zone = zone;                     \
        DuelState.command_index = index;                   \
        StartCommandMenu();                                \
    } else {                                               \
        PlaySfx(SOUND_ERROR);                              \
    }

/* opens the menu of the card at `location`, unless it has no commands */
#define OPEN_CARD_MENU(card_commands, location)                                                  \
    DuelState.commands = card_commands;                                                          \
    if (DuelState.commands) {                                                                    \
        DuelState.command_location = location;                                                   \
        DuelState.command_player = (LOCATION_U8_CARD(location).zone & LOCATION_PLAYER_BIT) != 0; \
        DuelState.command_zone = LOCATION_SLOT(LOCATION_U8_CARD(location).zone);                 \
        DuelState.command_index = ZONE_INDEX(LOCATION_U8_CARD(location));                        \
        PlaySfx(SOUND_CONFIRM);                                                                  \
        StartCommandMenu();                                                                      \
    } else {                                                                                     \
        PlaySfx(SOUND_ERROR);                                                                    \
    }

/* the player leaves the field with B: not while its layout changes, nor with R held */
#define LEAVES_FIELD_WITH_B()                                                           \
    (SysState.keys_pressed & KEY_B && DuelFieldState.activity == FIELD_ACTIVITY_NONE && \
     !(SysState.keys_pressed & KEY_R))

#endif
