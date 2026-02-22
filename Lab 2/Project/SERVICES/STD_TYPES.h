#ifndef STD_TYPES_H
#define STD_TYPES_H

/* Standard Data Types */
typedef unsigned char        u8;
typedef unsigned short int   u16;
typedef unsigned long int    u32;

typedef signed char          s8;
typedef signed short int     s16;
typedef signed long int      s32;

typedef float                f32;
typedef double               f64;

/* Boolean Type */
typedef unsigned char        boolean;


// We used If here to avoid a potential multiple definitions error
#ifndef TRUE
#define TRUE                 (boolean)1
#endif

#ifndef FALSE
#define FALSE                (boolean)0
#endif

#endif