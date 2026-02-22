#include "../HAL/LED/LED_interface.h"
#include "../HAL/SWITCH/SWITCH_interface.h"

#include "../MCAL/GPIO/GPIO_interface.h"


void delay(void)
{
    volatile unsigned int i;
    for(i = 0; i < 50000; i++);
}


/*void main()
{
    GPIO_Init();
    LED_Init(GPIO_PORTB, GPIO_PIN0);

    while(1)
    {
        LED_On(GPIO_PORTB, GPIO_PIN0);
        delay();

        LED_Off(GPIO_PORTB, GPIO_PIN0);
        delay();
    }
}
*/

void ShortSeq(){
     LED_On(GPIO_PORTB, GPIO_PIN0);
     LED_On(GPIO_PORTB, GPIO_PIN1);
    delay();
    LED_Off(GPIO_PORTB, GPIO_PIN0);
    LED_Off(GPIO_PORTB, GPIO_PIN1);
        delay();
}

void LongSeq(){
     LED_On(GPIO_PORTB, GPIO_PIN0);
     LED_On(GPIO_PORTB, GPIO_PIN1);
     delay();
     delay();
     LED_Off(GPIO_PORTB, GPIO_PIN0);
     LED_Off(GPIO_PORTB, GPIO_PIN1);
         delay();
     delay();
}

void main(){
     LED_Init(GPIO_PORTB, GPIO_PIN0);
     LED_Init(GPIO_PORTB, GPIO_PIN1);
     
     SWITCH_Init(GPIO_PORTB, GPIO_PIN2);
     SWITCH_Init(GPIO_PORTB, GPIO_PIN3);
     
     while(1){
     if (GetSwitchState(GPIO_PORTB, GPIO_PIN2))
     ShortSeq();
     else if (GetSwitchState(GPIO_PORTB, GPIO_PIN3))
     LongSeq();
     else{
        LED_Off(GPIO_PORTB, GPIO_PIN0);
     LED_Off(GPIO_PORTB, GPIO_PIN1);
     }

     
     }


}
