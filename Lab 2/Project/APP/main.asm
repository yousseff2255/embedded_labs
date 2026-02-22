
_delay:

;main.c,7 :: 		void delay(void)
;main.c,10 :: 		for(i = 0; i < 50000; i++);
	CLRF       R2+0
	CLRF       R2+1
L_delay0:
	MOVLW      195
	SUBWF      R2+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__delay10
	MOVLW      80
	SUBWF      R2+0, 0
L__delay10:
	BTFSC      STATUS+0, 0
	GOTO       L_delay1
	MOVF       R2+0, 0
	ADDLW      1
	MOVWF      R0+0
	MOVLW      0
	BTFSC      STATUS+0, 0
	ADDLW      1
	ADDWF      R2+1, 0
	MOVWF      R0+1
	MOVF       R0+0, 0
	MOVWF      R2+0
	MOVF       R0+1, 0
	MOVWF      R2+1
	GOTO       L_delay0
L_delay1:
;main.c,11 :: 		}
L_end_delay:
	RETURN
; end of _delay

_ShortSeq:

;main.c,30 :: 		void ShortSeq(){
;main.c,31 :: 		LED_On(GPIO_PORTB, GPIO_PIN0);
	MOVLW      1
	MOVWF      FARG_LED_On_Port+0
	CLRF       FARG_LED_On_Pin+0
	CALL       _LED_On+0
;main.c,32 :: 		LED_On(GPIO_PORTB, GPIO_PIN1);
	MOVLW      1
	MOVWF      FARG_LED_On_Port+0
	MOVLW      1
	MOVWF      FARG_LED_On_Pin+0
	CALL       _LED_On+0
;main.c,33 :: 		delay();
	CALL       _delay+0
;main.c,34 :: 		LED_Off(GPIO_PORTB, GPIO_PIN0);
	MOVLW      1
	MOVWF      FARG_LED_Off_Port+0
	CLRF       FARG_LED_Off_Pin+0
	CALL       _LED_Off+0
;main.c,35 :: 		LED_Off(GPIO_PORTB, GPIO_PIN1);
	MOVLW      1
	MOVWF      FARG_LED_Off_Port+0
	MOVLW      1
	MOVWF      FARG_LED_Off_Pin+0
	CALL       _LED_Off+0
;main.c,36 :: 		delay();
	CALL       _delay+0
;main.c,37 :: 		}
L_end_ShortSeq:
	RETURN
; end of _ShortSeq

_LongSeq:

;main.c,39 :: 		void LongSeq(){
;main.c,40 :: 		LED_On(GPIO_PORTB, GPIO_PIN0);
	MOVLW      1
	MOVWF      FARG_LED_On_Port+0
	CLRF       FARG_LED_On_Pin+0
	CALL       _LED_On+0
;main.c,41 :: 		LED_On(GPIO_PORTB, GPIO_PIN1);
	MOVLW      1
	MOVWF      FARG_LED_On_Port+0
	MOVLW      1
	MOVWF      FARG_LED_On_Pin+0
	CALL       _LED_On+0
;main.c,42 :: 		delay();
	CALL       _delay+0
;main.c,43 :: 		delay();
	CALL       _delay+0
;main.c,44 :: 		LED_Off(GPIO_PORTB, GPIO_PIN0);
	MOVLW      1
	MOVWF      FARG_LED_Off_Port+0
	CLRF       FARG_LED_Off_Pin+0
	CALL       _LED_Off+0
;main.c,45 :: 		LED_Off(GPIO_PORTB, GPIO_PIN1);
	MOVLW      1
	MOVWF      FARG_LED_Off_Port+0
	MOVLW      1
	MOVWF      FARG_LED_Off_Pin+0
	CALL       _LED_Off+0
;main.c,46 :: 		delay();
	CALL       _delay+0
;main.c,47 :: 		delay();
	CALL       _delay+0
;main.c,48 :: 		}
L_end_LongSeq:
	RETURN
; end of _LongSeq

_main:

;main.c,50 :: 		void main(){
;main.c,51 :: 		LED_Init(GPIO_PORTB, GPIO_PIN0);
	MOVLW      1
	MOVWF      FARG_LED_Init_Port+0
	CLRF       FARG_LED_Init_Pin+0
	CALL       _LED_Init+0
;main.c,52 :: 		LED_Init(GPIO_PORTB, GPIO_PIN1);
	MOVLW      1
	MOVWF      FARG_LED_Init_Port+0
	MOVLW      1
	MOVWF      FARG_LED_Init_Pin+0
	CALL       _LED_Init+0
;main.c,54 :: 		SWITCH_Init(GPIO_PORTB, GPIO_PIN2);
	MOVLW      1
	MOVWF      FARG_SWITCH_Init_Port+0
	MOVLW      2
	MOVWF      FARG_SWITCH_Init_Pin+0
	CALL       _SWITCH_Init+0
;main.c,55 :: 		SWITCH_Init(GPIO_PORTB, GPIO_PIN3);
	MOVLW      1
	MOVWF      FARG_SWITCH_Init_Port+0
	MOVLW      3
	MOVWF      FARG_SWITCH_Init_Pin+0
	CALL       _SWITCH_Init+0
;main.c,57 :: 		while(1){
L_main3:
;main.c,58 :: 		if (GetSwitchState(GPIO_PORTB, GPIO_PIN2))
	MOVLW      1
	MOVWF      FARG_GetSwitchState_Port+0
	MOVLW      2
	MOVWF      FARG_GetSwitchState_Pin+0
	CALL       _GetSwitchState+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main5
;main.c,59 :: 		ShortSeq();
	CALL       _ShortSeq+0
	GOTO       L_main6
L_main5:
;main.c,60 :: 		else if (GetSwitchState(GPIO_PORTB, GPIO_PIN3))
	MOVLW      1
	MOVWF      FARG_GetSwitchState_Port+0
	MOVLW      3
	MOVWF      FARG_GetSwitchState_Pin+0
	CALL       _GetSwitchState+0
	MOVF       R0+0, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main7
;main.c,61 :: 		LongSeq();
	CALL       _LongSeq+0
	GOTO       L_main8
L_main7:
;main.c,63 :: 		LED_Off(GPIO_PORTB, GPIO_PIN0);
	MOVLW      1
	MOVWF      FARG_LED_Off_Port+0
	CLRF       FARG_LED_Off_Pin+0
	CALL       _LED_Off+0
;main.c,64 :: 		LED_Off(GPIO_PORTB, GPIO_PIN1);
	MOVLW      1
	MOVWF      FARG_LED_Off_Port+0
	MOVLW      1
	MOVWF      FARG_LED_Off_Pin+0
	CALL       _LED_Off+0
;main.c,65 :: 		}
L_main8:
L_main6:
;main.c,68 :: 		}
	GOTO       L_main3
;main.c,71 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
