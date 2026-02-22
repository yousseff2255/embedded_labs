#line 1 "E:/University/Spring 26/CIE 349/Labs/Lab 2/Project/APP/main.c"
#line 1 "e:/university/spring 26/cie 349/labs/lab 2/project/app/../hal/led/led_interface.h"
#line 1 "e:/university/spring 26/cie 349/labs/lab 2/project/app/../hal/led/../../services/std_types.h"




typedef unsigned char u8;
typedef unsigned short int u16;
typedef unsigned long int u32;

typedef signed char s8;
typedef signed short int s16;
typedef signed long int s32;

typedef float f32;
typedef double f64;


typedef unsigned char boolean;
#line 10 "e:/university/spring 26/cie 349/labs/lab 2/project/app/../hal/led/led_interface.h"
void LED_Init(u8 Port, u8 Pin);
void LED_On(u8 Port, u8 Pin);
void LED_Off(u8 Port, u8 Pin);
void LED_Toggle(u8 Port, u8 Pin);
#line 1 "e:/university/spring 26/cie 349/labs/lab 2/project/app/../hal/switch/switch_interface.h"
#line 1 "e:/university/spring 26/cie 349/labs/lab 2/project/app/../hal/switch/../../services/std_types.h"
#line 7 "e:/university/spring 26/cie 349/labs/lab 2/project/app/../hal/switch/switch_interface.h"
void SWITCH_Init(u8 Port, u8 Pin);
u8 GetSwitchState(u8 Port, u8 Pin);
void SwitchPressed(u8 Port, u8 Pin);
void SwitchReleased(u8 Port, u8 Pin);
#line 1 "e:/university/spring 26/cie 349/labs/lab 2/project/app/../mcal/gpio/gpio_interface.h"
#line 1 "e:/university/spring 26/cie 349/labs/lab 2/project/app/../mcal/gpio/../../services/std_types.h"
#line 36 "e:/university/spring 26/cie 349/labs/lab 2/project/app/../mcal/gpio/gpio_interface.h"
void GPIO_SetPinDirection(u8 port, u8 pin , u8 Direction);
void GPIO_SetPinValue(u8 port, u8 pin , u8 Value);
u8 GPIO_GetPinValue(u8 port,u8 pin);
void GPIO_Init(void);
#line 7 "E:/University/Spring 26/CIE 349/Labs/Lab 2/Project/APP/main.c"
void delay(void)
{
 volatile unsigned int i;
 for(i = 0; i < 50000; i++);
}
#line 30 "E:/University/Spring 26/CIE 349/Labs/Lab 2/Project/APP/main.c"
void ShortSeq(){
 LED_On( 1 ,  0 );
 LED_On( 1 ,  1 );
 delay();
 LED_Off( 1 ,  0 );
 LED_Off( 1 ,  1 );
 delay();
}

void LongSeq(){
 LED_On( 1 ,  0 );
 LED_On( 1 ,  1 );
 delay();
 delay();
 LED_Off( 1 ,  0 );
 LED_Off( 1 ,  1 );
 delay();
 delay();
}

void main(){
 LED_Init( 1 ,  0 );
 LED_Init( 1 ,  1 );

 SWITCH_Init( 1 ,  2 );
 SWITCH_Init( 1 ,  3 );

 while(1){
 if (GetSwitchState( 1 ,  2 ))
 ShortSeq();
 else if (GetSwitchState( 1 ,  3 ))
 LongSeq();
 else{
 LED_Off( 1 ,  0 );
 LED_Off( 1 ,  1 );
 }


 }


}
