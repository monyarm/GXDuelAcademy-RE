#ifndef DUEL_FIELD_STATE_H
#define DUEL_FIELD_STATE_H

#include "structs/ObjAnime.h"

/* what the player does while the duel field is shown, besides moving the cursor (RunFieldActivity) */
enum FieldActivity
{
    FIELD_ACTIVITY_NONE = 0,
    FIELD_ACTIVITY_R_PRESSED = 1, /* released soon it changes the layout, held it shows the card's text */
    FIELD_ACTIVITY_CARD_TEXT = 2,
    FIELD_ACTIVITY_CHANGE_LAYOUT = 3,
    FIELD_ACTIVITY_SCROLL = 4,
    FIELD_ACTIVITY_DUEL_MENU = 5,
    FIELD_ACTIVITY_PUZZLE_MENU = 6,
};
typedef enum FieldActivity FieldActivity16 __attribute__((mode(HI)));

/* DuelFieldState.flags */
enum DuelFieldFlag
{
    FIELD_CHANGING_LAYOUT = 0x1,
    /* the info at the bottom about the card or pile under the cursor */
    FIELD_INFO_LOADED = 0x2,
    FIELD_INFO_CLEARED = 0x4, /* it is loaded in the next frame */
    FIELD_INFO_STATS_DRAWN = 0x8,
    FIELD_INFO_FIXED = 0x10,   /* to the card info_card (FixCursorInfo) */
    FIELD_MARKS_HIDDEN = 0x20, /* neither the cursor nor the marks over the attackers are drawn */
    FIELD_COVERED = 0x40,      /* by a card's text, the cards of a battle or a chain's banner */
    FIELD_ATTACKER_MARK_LOADED = 0x80,
    FIELD_CURSOR_SHOWN = 0x100,
    FIELD_CURSOR_IN_MASK = 0x200, /* it moves only to cards one may pick */
    FIELD_TEXT_SLIDING = 0x400,   /* a text over the full screen or a cut-in is shown */
    FIELD_TIME_WARNING = 0x800,   /* the first player's time is running out (IsTimeWarningOn) */
    FIELD_TIME_WARNING_OPPONENT = 0x1000,
    FIELD_CARD_AT_BACK = 0x2000, /* the first sprite, a travelling card, goes behind the others */
    FIELD_INFO_HIDDEN = 0x8000,
};
typedef enum DuelFieldFlag DuelFieldFlag16 __attribute__((mode(HI)));

/* DuelFieldState.speaker: the duelist, whether the portrait is shown, and its picture */
#define SPEAKER_DUELIST        0x7F
#define SPEAKER_PORTRAIT_SHOWN 0x80
#define SPEAKER_PICTURE        0xF00
#define SET_SPEAKER_DUELIST(duelist)                                                                 \
    DuelFieldState.speaker = (DuelFieldState.speaker & (SPEAKER_PICTURE | SPEAKER_PORTRAIT_SHOWN)) | \
                             ((duelist) & SPEAKER_DUELIST)
#define SET_SPEAKER_PICTURE(picture) \
    DuelFieldState.speaker =         \
        (DuelFieldState.speaker & (SPEAKER_PORTRAIT_SHOWN | SPEAKER_DUELIST)) | ((picture) & 0xF) << 8
/* to load the portrait again */
#define FORGET_SPEAKER_PORTRAIT() DuelFieldState.speaker &= SPEAKER_DUELIST | SPEAKER_PICTURE
#define SET_SPEAKER_PORTRAIT_SHOWN() \
    DuelFieldState.speaker =         \
        (DuelFieldState.speaker & (SPEAKER_DUELIST | SPEAKER_PICTURE)) | SPEAKER_PORTRAIT_SHOWN

struct DuelFieldState
{
    u8 shown:1; /* the duel field is what the screen shows */
    FieldActivity16 activity:8 __attribute__((packed));
    u16 step:8 __attribute__((packed));
    u16 show_step:8; /* of what the screen shows, once `step` has loaded it (battles, cut-ins) */
    u8 layout:2;     /* of the duel field, 0..2 (duel_field_maps) */
    u32 unused_0_27:5;
    DuelFieldFlag16 flags;
    u16 frames;  /* of the transition being shown */
    u16 mat;     /* the field mat shown, or to change to (FIELD_MAT_CASES) */
    u16 scratch; /* what a screen needs besides its step: a step of its own, a count, a row */
    u16 scratch_2;
    u16 scratch_3;
    u16 time_warning_start[2]; /* the time left then, by player */
    u8 info_card;
    u8 unused_15[1];
    u16 info_width; /* of the text about a pile */
    u8 info_kept:1; /* the fixed card's info is loaded: it does not change with the cursor */
    u8 unused_18_1:7;
    u8 box_rows; /* middle rows of the question box, in tiles */
    u8 box_priority:4;
    u8 unused_1A_4:4;
    u8 prompt_line_x;     /* x of the wrapped prompt line */
    u16 speaker:12;       /* SPEAKER_* */
    u16 text_revealing:1; /* the text box window is still opening */
    u16 text_ended:1;     /* no more text after this page */
    u16 text_page_done:1; /* a page is done: wait, then continue */
    u16 text_break:1;     /* clear the box before the next page (#r or overlong text) */
    u16 text_end;         /* how far a text is shown: over the full screen in pixels, in the duel text box
                             the column, the line in the high byte */
    u16 text_revealed;    /* up to where, on the screen: x, y in the high byte */
    u8 text_color:4;      /* of the speaking duelist's text */
    u8 unused_22_4:4;
    u8 unused_23[1];
    const char *text_pos;  /* where formatting the speech continues (FormatSpeechText) */
    u8 cursor_column;      /* 0..8, in the hands the card */
    u8 cursor_row;         /* 0 (own hand) to 5 (opponent's) */
    u8 cursor_hand_card;   /* of those shown */
    u8 first_hand_card[2]; /* shown, by player: of a hand of more than 10 cards */
    u8 text_row;           /* the row of tiles its first line is in, of 14 */
    u16 text_location;     /* the card whose text ShowCardText shows */
    u8 text_top;           /* first line shown of a card's text (ShowCardText) */
    s8 text_scroll;
    u8 unused_32[2];
    s32 text_lines;
    struct ObjAnime objects[2]; /* of the current duel screen state: most have only the second */
    u16 text_step:8;            /* of the text that slides through a cut-in */
    u16 text_wait:8;
    u8 place_count;
    u8 unused_63[1];
    u16 places[22];     /* 11 places for each player, by RunHighlightScreen */
    u32 marked_places;  /* 11 bits for each player (RunHighlightScreen) */
    u8 jump_on_field:1; /* JumpFieldCursor alternates between the hand and the first card on the field */
    u8 unused_94_1:7;
    u8 battle_cards[2]; /* locations, by player */
    u8 unused_97[1];
};
ASSERT_SIZE(DuelFieldState, 0x98);

extern struct DuelFieldState DuelFieldState;

/* the cursor as PlaceToCursor gives it (CURSOR_ROW, CURSOR_COLUMN) */
#define FIELD_CURSOR() (DuelFieldState.cursor_column | DuelFieldState.cursor_row << 8)

#endif
