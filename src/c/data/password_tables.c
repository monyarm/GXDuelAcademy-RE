#include "global.h"
#include "game/steps.h"
#include "strings/system_string.h"

u16 StartShop(void);
u16 FadeInShop(void);
u16 RunShopCounter(void);
u16 FadeOutShop(void);
u16 LeaveShopPart(void);
u16 RunShopPackOpening(void);
u16 RunShopPasswordMachine(void);

/* by the message to show; 0: none */
const char *const password_messages[] = {
    NULL,
    str_the_card_password_is_incorrect_or_cannot,
    str_you_cannot_acquire_this_card_from_the_pa,
    str_you_have_already_used_this_password,
    str_yes,
    str_no,
    str_card_details,
};

const u16 password_color_ramp[] = {
    RGB(24, 22, 1), RGB(26, 24, 1), RGB(27, 26, 1), RGB(29, 28, 1),
    RGB(30, 30, 2), RGB(31, 31, 3), RGB(31, 31, 7), RGB(31, 31, 15),
};

/* pairs of colors (PulseTwoColors) */
const u16 D_097F3818[][2] = {
    {RGB(15, 31, 31), RGB(2, 31, 31)}, {RGB(10, 31, 31), RGB(0, 30, 30)}, {RGB(6, 31, 31), RGB(0, 26, 26)},
    {RGB(2, 31, 31), RGB(0, 23, 23)},  {RGB(0, 30, 30), RGB(0, 19, 19)},  {RGB(0, 26, 26), RGB(0, 15, 15)},
    {RGB(0, 23, 23), RGB(0, 11, 11)},  {RGB(0, 19, 19), RGB(0, 7, 7)},
};

/* tiles of 7 OBJs side by side, less 128 (DrawPasswordError) */
const u16 password_error_tiles[] = {68, 64, 66, 66, 0, 66, 68, 0};

/* PulseChosenPalette */
const u16 D_097F3848[] = {
    RGB(0, 0, 0),  RGB(6, 0, 0),  RGB(12, 0, 0), RGB(19, 0, 0),
    RGB(25, 0, 0), RGB(31, 0, 0), RGB(31, 5, 5), RGB(31, 10, 10),
};

/* RunShop; the shop also jumps to the steps behind the end of the list */
const StepFunc shop_steps[] = {
    StartShop,          FadeInShop, RunShopCounter,         FadeOutShop, LeaveShopPart, NULL,
    RunShopPackOpening, NULL,       RunShopPasswordMachine,
};
