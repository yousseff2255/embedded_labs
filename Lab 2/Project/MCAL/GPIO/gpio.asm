
_GPIO_SetPinDirection:

;gpio.c,8 :: 		void GPIO_SetPinDirection(u8 Port, u8 Pin, u8 Direction)
;gpio.c,10 :: 		switch(Port)
	GOTO       L_GPIO_SetPinDirection0
;gpio.c,12 :: 		case GPIO_PORTA:
L_GPIO_SetPinDirection2:
;gpio.c,13 :: 		if(Direction == GPIO_OUTPUT)
	MOVF       FARG_GPIO_SetPinDirection_Direction+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection3
;gpio.c,14 :: 		CLR_BIT(TRISA, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection45:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection46
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection45
L__GPIO_SetPinDirection46:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      133, 1
	GOTO       L_GPIO_SetPinDirection4
L_GPIO_SetPinDirection3:
;gpio.c,16 :: 		SET_BIT(TRISA, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection47:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection48
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection47
L__GPIO_SetPinDirection48:
	MOVF       R0+0, 0
	IORWF      133, 1
L_GPIO_SetPinDirection4:
;gpio.c,17 :: 		break;
	GOTO       L_GPIO_SetPinDirection1
;gpio.c,19 :: 		case GPIO_PORTB:
L_GPIO_SetPinDirection5:
;gpio.c,20 :: 		if(Direction == GPIO_OUTPUT)
	MOVF       FARG_GPIO_SetPinDirection_Direction+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection6
;gpio.c,21 :: 		CLR_BIT(TRISB, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection49:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection50
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection49
L__GPIO_SetPinDirection50:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      134, 1
	GOTO       L_GPIO_SetPinDirection7
L_GPIO_SetPinDirection6:
;gpio.c,23 :: 		SET_BIT(TRISB, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection51:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection52
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection51
L__GPIO_SetPinDirection52:
	MOVF       R0+0, 0
	IORWF      134, 1
L_GPIO_SetPinDirection7:
;gpio.c,24 :: 		break;
	GOTO       L_GPIO_SetPinDirection1
;gpio.c,26 :: 		case GPIO_PORTC:
L_GPIO_SetPinDirection8:
;gpio.c,27 :: 		if(Direction == GPIO_OUTPUT)
	MOVF       FARG_GPIO_SetPinDirection_Direction+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection9
;gpio.c,28 :: 		CLR_BIT(TRISC, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection53:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection54
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection53
L__GPIO_SetPinDirection54:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      135, 1
	GOTO       L_GPIO_SetPinDirection10
L_GPIO_SetPinDirection9:
;gpio.c,30 :: 		SET_BIT(TRISC, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection55:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection56
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection55
L__GPIO_SetPinDirection56:
	MOVF       R0+0, 0
	IORWF      135, 1
L_GPIO_SetPinDirection10:
;gpio.c,31 :: 		break;
	GOTO       L_GPIO_SetPinDirection1
;gpio.c,33 :: 		case GPIO_PORTD:
L_GPIO_SetPinDirection11:
;gpio.c,34 :: 		if(Direction == GPIO_OUTPUT)
	MOVF       FARG_GPIO_SetPinDirection_Direction+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection12
;gpio.c,35 :: 		CLR_BIT(TRISD, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection57:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection58
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection57
L__GPIO_SetPinDirection58:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      136, 1
	GOTO       L_GPIO_SetPinDirection13
L_GPIO_SetPinDirection12:
;gpio.c,37 :: 		SET_BIT(TRISD, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection59:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection60
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection59
L__GPIO_SetPinDirection60:
	MOVF       R0+0, 0
	IORWF      136, 1
L_GPIO_SetPinDirection13:
;gpio.c,38 :: 		break;
	GOTO       L_GPIO_SetPinDirection1
;gpio.c,40 :: 		case GPIO_PORTE:
L_GPIO_SetPinDirection14:
;gpio.c,41 :: 		if(Direction == GPIO_OUTPUT)
	MOVF       FARG_GPIO_SetPinDirection_Direction+0, 0
	XORLW      0
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection15
;gpio.c,42 :: 		CLR_BIT(TRISE, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection61:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection62
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection61
L__GPIO_SetPinDirection62:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      137, 1
	GOTO       L_GPIO_SetPinDirection16
L_GPIO_SetPinDirection15:
;gpio.c,44 :: 		SET_BIT(TRISE, Pin);
	MOVF       FARG_GPIO_SetPinDirection_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinDirection63:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinDirection64
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinDirection63
L__GPIO_SetPinDirection64:
	MOVF       R0+0, 0
	IORWF      137, 1
L_GPIO_SetPinDirection16:
;gpio.c,45 :: 		break;
	GOTO       L_GPIO_SetPinDirection1
;gpio.c,47 :: 		default:
L_GPIO_SetPinDirection17:
;gpio.c,48 :: 		break;
	GOTO       L_GPIO_SetPinDirection1
;gpio.c,49 :: 		}
L_GPIO_SetPinDirection0:
	MOVF       FARG_GPIO_SetPinDirection_Port+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection2
	MOVF       FARG_GPIO_SetPinDirection_Port+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection5
	MOVF       FARG_GPIO_SetPinDirection_Port+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection8
	MOVF       FARG_GPIO_SetPinDirection_Port+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection11
	MOVF       FARG_GPIO_SetPinDirection_Port+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinDirection14
	GOTO       L_GPIO_SetPinDirection17
L_GPIO_SetPinDirection1:
;gpio.c,50 :: 		}
L_end_GPIO_SetPinDirection:
	RETURN
; end of _GPIO_SetPinDirection

_GPIO_SetPinValue:

;gpio.c,53 :: 		void GPIO_SetPinValue(u8 Port, u8 Pin, u8 Value)
;gpio.c,55 :: 		switch(Port)
	GOTO       L_GPIO_SetPinValue18
;gpio.c,57 :: 		case GPIO_PORTA:
L_GPIO_SetPinValue20:
;gpio.c,58 :: 		if(Value == GPIO_HIGH)
	MOVF       FARG_GPIO_SetPinValue_Value+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue21
;gpio.c,59 :: 		SET_BIT(PORTA, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue66:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue67
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue66
L__GPIO_SetPinValue67:
	MOVF       R0+0, 0
	IORWF      5, 1
	GOTO       L_GPIO_SetPinValue22
L_GPIO_SetPinValue21:
;gpio.c,61 :: 		CLR_BIT(PORTA, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue68:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue69
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue68
L__GPIO_SetPinValue69:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      5, 1
L_GPIO_SetPinValue22:
;gpio.c,62 :: 		break;
	GOTO       L_GPIO_SetPinValue19
;gpio.c,64 :: 		case GPIO_PORTB:
L_GPIO_SetPinValue23:
;gpio.c,65 :: 		if(Value == GPIO_HIGH)
	MOVF       FARG_GPIO_SetPinValue_Value+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue24
;gpio.c,66 :: 		SET_BIT(PORTB, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue70:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue71
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue70
L__GPIO_SetPinValue71:
	MOVF       R0+0, 0
	IORWF      6, 1
	GOTO       L_GPIO_SetPinValue25
L_GPIO_SetPinValue24:
;gpio.c,68 :: 		CLR_BIT(PORTB, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue72:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue73
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue72
L__GPIO_SetPinValue73:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      6, 1
L_GPIO_SetPinValue25:
;gpio.c,69 :: 		break;
	GOTO       L_GPIO_SetPinValue19
;gpio.c,71 :: 		case GPIO_PORTC:
L_GPIO_SetPinValue26:
;gpio.c,72 :: 		if(Value == GPIO_HIGH)
	MOVF       FARG_GPIO_SetPinValue_Value+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue27
;gpio.c,73 :: 		SET_BIT(PORTC, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue74:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue75
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue74
L__GPIO_SetPinValue75:
	MOVF       R0+0, 0
	IORWF      7, 1
	GOTO       L_GPIO_SetPinValue28
L_GPIO_SetPinValue27:
;gpio.c,75 :: 		CLR_BIT(PORTC, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue76:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue77
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue76
L__GPIO_SetPinValue77:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      7, 1
L_GPIO_SetPinValue28:
;gpio.c,76 :: 		break;
	GOTO       L_GPIO_SetPinValue19
;gpio.c,78 :: 		case GPIO_PORTD:
L_GPIO_SetPinValue29:
;gpio.c,79 :: 		if(Value == GPIO_HIGH)
	MOVF       FARG_GPIO_SetPinValue_Value+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue30
;gpio.c,80 :: 		SET_BIT(PORTD, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue78:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue79
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue78
L__GPIO_SetPinValue79:
	MOVF       R0+0, 0
	IORWF      8, 1
	GOTO       L_GPIO_SetPinValue31
L_GPIO_SetPinValue30:
;gpio.c,82 :: 		CLR_BIT(PORTD, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue80:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue81
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue80
L__GPIO_SetPinValue81:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      8, 1
L_GPIO_SetPinValue31:
;gpio.c,83 :: 		break;
	GOTO       L_GPIO_SetPinValue19
;gpio.c,85 :: 		case GPIO_PORTE:
L_GPIO_SetPinValue32:
;gpio.c,86 :: 		if(Value == GPIO_HIGH)
	MOVF       FARG_GPIO_SetPinValue_Value+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue33
;gpio.c,87 :: 		SET_BIT(PORTE, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue82:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue83
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue82
L__GPIO_SetPinValue83:
	MOVF       R0+0, 0
	IORWF      9, 1
	GOTO       L_GPIO_SetPinValue34
L_GPIO_SetPinValue33:
;gpio.c,89 :: 		CLR_BIT(PORTE, Pin);
	MOVF       FARG_GPIO_SetPinValue_Pin+0, 0
	MOVWF      R1+0
	MOVLW      1
	MOVWF      R0+0
	MOVF       R1+0, 0
L__GPIO_SetPinValue84:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_SetPinValue85
	RLF        R0+0, 1
	BCF        R0+0, 0
	ADDLW      255
	GOTO       L__GPIO_SetPinValue84
L__GPIO_SetPinValue85:
	COMF       R0+0, 1
	MOVF       R0+0, 0
	ANDWF      9, 1
L_GPIO_SetPinValue34:
;gpio.c,90 :: 		break;
	GOTO       L_GPIO_SetPinValue19
;gpio.c,92 :: 		default:
L_GPIO_SetPinValue35:
;gpio.c,93 :: 		break;
	GOTO       L_GPIO_SetPinValue19
;gpio.c,94 :: 		}
L_GPIO_SetPinValue18:
	MOVF       FARG_GPIO_SetPinValue_Port+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue20
	MOVF       FARG_GPIO_SetPinValue_Port+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue23
	MOVF       FARG_GPIO_SetPinValue_Port+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue26
	MOVF       FARG_GPIO_SetPinValue_Port+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue29
	MOVF       FARG_GPIO_SetPinValue_Port+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_SetPinValue32
	GOTO       L_GPIO_SetPinValue35
L_GPIO_SetPinValue19:
;gpio.c,95 :: 		}
L_end_GPIO_SetPinValue:
	RETURN
; end of _GPIO_SetPinValue

_GPIO_GetPinValue:

;gpio.c,98 :: 		u8 GPIO_GetPinValue(u8 Port, u8 Pin)
;gpio.c,100 :: 		u8 Local_Value = 0;
	CLRF       GPIO_GetPinValue_Local_Value_L0+0
;gpio.c,102 :: 		switch(Port)
	GOTO       L_GPIO_GetPinValue36
;gpio.c,104 :: 		case GPIO_PORTA:
L_GPIO_GetPinValue38:
;gpio.c,105 :: 		Local_Value = GET_BIT(PORTA, Pin);
	MOVF       FARG_GPIO_GetPinValue_Pin+0, 0
	MOVWF      R0+0
	MOVF       5, 0
	MOVWF      GPIO_GetPinValue_Local_Value_L0+0
	MOVF       R0+0, 0
L__GPIO_GetPinValue87:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_GetPinValue88
	RRF        GPIO_GetPinValue_Local_Value_L0+0, 1
	BCF        GPIO_GetPinValue_Local_Value_L0+0, 7
	ADDLW      255
	GOTO       L__GPIO_GetPinValue87
L__GPIO_GetPinValue88:
	MOVLW      1
	ANDWF      GPIO_GetPinValue_Local_Value_L0+0, 1
;gpio.c,106 :: 		break;
	GOTO       L_GPIO_GetPinValue37
;gpio.c,108 :: 		case GPIO_PORTB:
L_GPIO_GetPinValue39:
;gpio.c,109 :: 		Local_Value = GET_BIT(PORTB, Pin);
	MOVF       FARG_GPIO_GetPinValue_Pin+0, 0
	MOVWF      R0+0
	MOVF       6, 0
	MOVWF      GPIO_GetPinValue_Local_Value_L0+0
	MOVF       R0+0, 0
L__GPIO_GetPinValue89:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_GetPinValue90
	RRF        GPIO_GetPinValue_Local_Value_L0+0, 1
	BCF        GPIO_GetPinValue_Local_Value_L0+0, 7
	ADDLW      255
	GOTO       L__GPIO_GetPinValue89
L__GPIO_GetPinValue90:
	MOVLW      1
	ANDWF      GPIO_GetPinValue_Local_Value_L0+0, 1
;gpio.c,110 :: 		break;
	GOTO       L_GPIO_GetPinValue37
;gpio.c,112 :: 		case GPIO_PORTC:
L_GPIO_GetPinValue40:
;gpio.c,113 :: 		Local_Value = GET_BIT(PORTC, Pin);
	MOVF       FARG_GPIO_GetPinValue_Pin+0, 0
	MOVWF      R0+0
	MOVF       7, 0
	MOVWF      GPIO_GetPinValue_Local_Value_L0+0
	MOVF       R0+0, 0
L__GPIO_GetPinValue91:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_GetPinValue92
	RRF        GPIO_GetPinValue_Local_Value_L0+0, 1
	BCF        GPIO_GetPinValue_Local_Value_L0+0, 7
	ADDLW      255
	GOTO       L__GPIO_GetPinValue91
L__GPIO_GetPinValue92:
	MOVLW      1
	ANDWF      GPIO_GetPinValue_Local_Value_L0+0, 1
;gpio.c,114 :: 		break;
	GOTO       L_GPIO_GetPinValue37
;gpio.c,116 :: 		case GPIO_PORTD:
L_GPIO_GetPinValue41:
;gpio.c,117 :: 		Local_Value = GET_BIT(PORTD, Pin);
	MOVF       FARG_GPIO_GetPinValue_Pin+0, 0
	MOVWF      R0+0
	MOVF       8, 0
	MOVWF      GPIO_GetPinValue_Local_Value_L0+0
	MOVF       R0+0, 0
L__GPIO_GetPinValue93:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_GetPinValue94
	RRF        GPIO_GetPinValue_Local_Value_L0+0, 1
	BCF        GPIO_GetPinValue_Local_Value_L0+0, 7
	ADDLW      255
	GOTO       L__GPIO_GetPinValue93
L__GPIO_GetPinValue94:
	MOVLW      1
	ANDWF      GPIO_GetPinValue_Local_Value_L0+0, 1
;gpio.c,118 :: 		break;
	GOTO       L_GPIO_GetPinValue37
;gpio.c,120 :: 		case GPIO_PORTE:
L_GPIO_GetPinValue42:
;gpio.c,121 :: 		Local_Value = GET_BIT(PORTE, Pin);
	MOVF       FARG_GPIO_GetPinValue_Pin+0, 0
	MOVWF      R0+0
	MOVF       9, 0
	MOVWF      GPIO_GetPinValue_Local_Value_L0+0
	MOVF       R0+0, 0
L__GPIO_GetPinValue95:
	BTFSC      STATUS+0, 2
	GOTO       L__GPIO_GetPinValue96
	RRF        GPIO_GetPinValue_Local_Value_L0+0, 1
	BCF        GPIO_GetPinValue_Local_Value_L0+0, 7
	ADDLW      255
	GOTO       L__GPIO_GetPinValue95
L__GPIO_GetPinValue96:
	MOVLW      1
	ANDWF      GPIO_GetPinValue_Local_Value_L0+0, 1
;gpio.c,122 :: 		break;
	GOTO       L_GPIO_GetPinValue37
;gpio.c,124 :: 		default:
L_GPIO_GetPinValue43:
;gpio.c,125 :: 		break;
	GOTO       L_GPIO_GetPinValue37
;gpio.c,126 :: 		}
L_GPIO_GetPinValue36:
	MOVF       FARG_GPIO_GetPinValue_Port+0, 0
	XORLW      0
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_GetPinValue38
	MOVF       FARG_GPIO_GetPinValue_Port+0, 0
	XORLW      1
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_GetPinValue39
	MOVF       FARG_GPIO_GetPinValue_Port+0, 0
	XORLW      2
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_GetPinValue40
	MOVF       FARG_GPIO_GetPinValue_Port+0, 0
	XORLW      3
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_GetPinValue41
	MOVF       FARG_GPIO_GetPinValue_Port+0, 0
	XORLW      4
	BTFSC      STATUS+0, 2
	GOTO       L_GPIO_GetPinValue42
	GOTO       L_GPIO_GetPinValue43
L_GPIO_GetPinValue37:
;gpio.c,128 :: 		return Local_Value;
	MOVF       GPIO_GetPinValue_Local_Value_L0+0, 0
	MOVWF      R0+0
;gpio.c,129 :: 		}
L_end_GPIO_GetPinValue:
	RETURN
; end of _GPIO_GetPinValue

_GPIO_Init:

;gpio.c,131 :: 		void GPIO_Init(void)
;gpio.c,133 :: 		TRISA = GPIO_PORTA_DIR;
	CLRF       133
;gpio.c,134 :: 		TRISB = GPIO_PORTB_DIR;
	CLRF       134
;gpio.c,136 :: 		PORTA = GPIO_PORTA_INIT_VAL;
	CLRF       5
;gpio.c,137 :: 		PORTB = GPIO_PORTB_INIT_VAL;
	CLRF       6
;gpio.c,138 :: 		}
L_end_GPIO_Init:
	RETURN
; end of _GPIO_Init
