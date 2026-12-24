#ifndef UPPER_H
#define UPPER_H

/* The name as the enums spell it: UPPER(Bastion) is BASTION, UPPER(QuickPlay) QUICK_PLAY. The preprocessor cannot
   change case, so characters.h and card_types.h list their names (UPPER_Bastion, ...); one they do not list stays
   UPPER_<Name>, which no enum has, and the compiler reports it. */
#define UPPER(Name) UPPER_##Name

/* ENUM_NAME(EVENT_, Bastion, _DUEL) is EVENT_BASTION_DUEL, ENUM_NAME(CHARACTER_, Bastion) CHARACTER_BASTION. ## joins its operands before they are expanded, so
   UPPER(Name) has to pass through JOIN_NAME to become BASTION first. */
#define ENUM_NAME(prefix, Name, ...)     JOIN_NAME(prefix, UPPER(Name), __VA_ARGS__)
#define JOIN_NAME(prefix, NAME, suffix)  JOIN_NAME_(prefix, NAME, suffix)
#define JOIN_NAME_(prefix, NAME, suffix) prefix##NAME##suffix

#endif
