; BlocAsm - ASM para CPU Cariri clássica do livro; endereçamento absoluto
; Comentários descrevem blocos, rotinas e layout da pilha.
.code

; BLOCO 001 - WHILE: opcao!=5
; Teste antes do corpo do WHILE
while_condicao_1: LDA opcao
    SUB constante_5_1
    JZ while_fim_1

; BLOCO 002 - IMPRIMIR_TEXTO: "Digite a opção desejada:"; 0
while_corpo_1: LDA endereco_texto_compartilhado_1
    STA io_compartilhado_ponteiro_1
    ADD constante_25_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_1
    JMP pilha_io_disponivel_1
erro_pilha_io_1: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_1: CALL rotina_imprimir_texto_1

; BLOCO 003 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_1
    NAND expr_mascara_char_1
    INT constante_21_1

; BLOCO 004 - IMPRIMIR_TEXTO: "1. Somar"; 0
    LDA endereco_texto_compartilhado_2
    STA io_compartilhado_ponteiro_1
    ADD constante_9_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_2
    JMP pilha_io_disponivel_2
erro_pilha_io_2: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_2: CALL rotina_imprimir_texto_1

; BLOCO 005 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_2
    NAND expr_mascara_char_2
    INT constante_21_1

; BLOCO 006 - IMPRIMIR_TEXTO: "2. Subtrair"; 0
    LDA endereco_texto_compartilhado_3
    STA io_compartilhado_ponteiro_1
    ADD constante_12_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_3
    JMP pilha_io_disponivel_3
erro_pilha_io_3: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_3: CALL rotina_imprimir_texto_1

; BLOCO 007 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_3
    NAND expr_mascara_char_3
    INT constante_21_1

; BLOCO 008 - IMPRIMIR_TEXTO: "3. Multiplicar"; 0
    LDA endereco_texto_compartilhado_4
    STA io_compartilhado_ponteiro_1
    ADD constante_15_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_4
    JMP pilha_io_disponivel_4
erro_pilha_io_4: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_4: CALL rotina_imprimir_texto_1

; BLOCO 009 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_4
    NAND expr_mascara_char_4
    INT constante_21_1

; BLOCO 010 - IMPRIMIR_TEXTO: "4. Dividir"; 0
    LDA endereco_texto_compartilhado_5
    STA io_compartilhado_ponteiro_1
    ADD constante_11_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_5
    JMP pilha_io_disponivel_5
erro_pilha_io_5: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_5: CALL rotina_imprimir_texto_1

; BLOCO 011 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_5
    NAND expr_mascara_char_5
    INT constante_21_1

; BLOCO 012 - IMPRIMIR_TEXTO: "5. Encerrar"; 0
    LDA endereco_texto_compartilhado_6
    STA io_compartilhado_ponteiro_1
    ADD constante_12_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_6
    JMP pilha_io_disponivel_6
erro_pilha_io_6: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_6: CALL rotina_imprimir_texto_1

; BLOCO 013 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_6
    NAND expr_mascara_char_6
    INT constante_21_1

; BLOCO 014 - LER_INT: opcao; 1
    LDA constante_256_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_7
    JMP pilha_io_disponivel_7
erro_pilha_io_7: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_7: CALL rotina_ler_inteiro_1
    STA opcao

; BLOCO 015 - IMPRIMIR_INT: opcao; 0
    LDA opcao
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_8
    JMP pilha_io_disponivel_8
erro_pilha_io_8: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_8: CALL rotina_imprimir_inteiro_1

; BLOCO 016 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_7
    NAND expr_mascara_char_7
    INT constante_21_1

; BLOCO 017 - IF: opcao==1
    LDA opcao
    SUB constante_1_1
    JZ if_verdadeiro_1
    JMP if_alternativa_1

; BLOCO 018 - IMPRIMIR_TEXTO: "Digite o 1º valor:"; 0
if_verdadeiro_1: LDA endereco_texto_compartilhado_7
    STA io_compartilhado_ponteiro_1
    ADD constante_19_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_9
    JMP pilha_io_disponivel_9
erro_pilha_io_9: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_9: CALL rotina_imprimir_texto_1

; BLOCO 019 - LER_INT: a; 1
    LDA constante_256_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_10
    JMP pilha_io_disponivel_10
erro_pilha_io_10: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_10: CALL rotina_ler_inteiro_1
    STA a

; BLOCO 020 - IMPRIMIR_INT: a; 0
    LDA a
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_11
    JMP pilha_io_disponivel_11
erro_pilha_io_11: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_11: CALL rotina_imprimir_inteiro_1

; BLOCO 021 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_8
    NAND expr_mascara_char_8
    INT constante_21_1

; BLOCO 022 - IMPRIMIR_TEXTO: "Digite o 2º valor:"; 0
    LDA endereco_texto_compartilhado_8
    STA io_compartilhado_ponteiro_1
    ADD constante_19_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_12
    JMP pilha_io_disponivel_12
erro_pilha_io_12: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_12: CALL rotina_imprimir_texto_1

; BLOCO 023 - LER_INT: b; 1
    LDA constante_256_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_13
    JMP pilha_io_disponivel_13
erro_pilha_io_13: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_13: CALL rotina_ler_inteiro_1
    STA b

; BLOCO 024 - IMPRIMIR_INT: b; 0
    LDA b
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_14
    JMP pilha_io_disponivel_14
erro_pilha_io_14: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_14: CALL rotina_imprimir_inteiro_1

; BLOCO 025 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_9
    NAND expr_mascara_char_9
    INT constante_21_1

; BLOCO 026 - ATRIBUIR: total=a+b
    LDA a
    ADD b
    STA total

; BLOCO 027 - IMPRIMIR_TEXTO: "O resultado é: "; 0
    LDA endereco_texto_compartilhado_9
    STA io_compartilhado_ponteiro_1
    ADD constante_16_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_15
    JMP pilha_io_disponivel_15
erro_pilha_io_15: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_15: CALL rotina_imprimir_texto_1

; BLOCO 028 - IMPRIMIR_INT: total; 0
    LDA total
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_16
    JMP pilha_io_disponivel_16
erro_pilha_io_16: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_16: CALL rotina_imprimir_inteiro_1

; BLOCO 029 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_10
    NAND expr_mascara_char_10
    INT constante_21_1

; BLOCO 030 - END: 
; BLOCO 031 - IF: opcao==2
if_alternativa_1: LDA opcao
    SUB constante_2_1
    JZ if_verdadeiro_2
    JMP if_alternativa_2

; BLOCO 032 - IMPRIMIR_TEXTO: "Digite o 1º valor:"; 0
if_verdadeiro_2: LDA endereco_texto_compartilhado_7
    STA io_compartilhado_ponteiro_1
    ADD constante_19_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_17
    JMP pilha_io_disponivel_17
erro_pilha_io_17: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_17: CALL rotina_imprimir_texto_1

; BLOCO 033 - LER_INT: a; 1
    LDA constante_256_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_18
    JMP pilha_io_disponivel_18
erro_pilha_io_18: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_18: CALL rotina_ler_inteiro_1
    STA a

; BLOCO 034 - IMPRIMIR_INT: a; 0
    LDA a
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_19
    JMP pilha_io_disponivel_19
erro_pilha_io_19: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_19: CALL rotina_imprimir_inteiro_1

; BLOCO 035 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_11
    NAND expr_mascara_char_11
    INT constante_21_1

; BLOCO 036 - IMPRIMIR_TEXTO: "Digite o 2º valor:"; 0
    LDA endereco_texto_compartilhado_8
    STA io_compartilhado_ponteiro_1
    ADD constante_19_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_20
    JMP pilha_io_disponivel_20
erro_pilha_io_20: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_20: CALL rotina_imprimir_texto_1

; BLOCO 037 - LER_INT: b; 1
    LDA constante_256_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_21
    JMP pilha_io_disponivel_21
erro_pilha_io_21: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_21: CALL rotina_ler_inteiro_1
    STA b

; BLOCO 038 - IMPRIMIR_INT: b; 0
    LDA b
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_22
    JMP pilha_io_disponivel_22
erro_pilha_io_22: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_22: CALL rotina_imprimir_inteiro_1

; BLOCO 039 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_12
    NAND expr_mascara_char_12
    INT constante_21_1

; BLOCO 040 - ATRIBUIR: total=a-b
    LDA a
    SUB b
    STA total

; BLOCO 041 - IMPRIMIR_TEXTO: "O resultado é: "; 0
    LDA endereco_texto_compartilhado_9
    STA io_compartilhado_ponteiro_1
    ADD constante_16_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_23
    JMP pilha_io_disponivel_23
erro_pilha_io_23: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_23: CALL rotina_imprimir_texto_1

; BLOCO 042 - IMPRIMIR_INT: total; 0
    LDA total
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_24
    JMP pilha_io_disponivel_24
erro_pilha_io_24: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_24: CALL rotina_imprimir_inteiro_1

; BLOCO 043 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_13
    NAND expr_mascara_char_13
    INT constante_21_1

; BLOCO 044 - END: 
; BLOCO 045 - IF: opcao==3
if_alternativa_2: LDA opcao
    SUB constante_3_1
    JZ if_verdadeiro_3
    JMP if_alternativa_3

; BLOCO 046 - IMPRIMIR_TEXTO: "Digite o 1º valor:"; 0
if_verdadeiro_3: LDA endereco_texto_compartilhado_7
    STA io_compartilhado_ponteiro_1
    ADD constante_19_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_25
    JMP pilha_io_disponivel_25
erro_pilha_io_25: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_25: CALL rotina_imprimir_texto_1

; BLOCO 047 - LER_INT: a; 1
    LDA constante_256_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_26
    JMP pilha_io_disponivel_26
erro_pilha_io_26: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_26: CALL rotina_ler_inteiro_1
    STA a

; BLOCO 048 - IMPRIMIR_INT: a; 0
    LDA a
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_27
    JMP pilha_io_disponivel_27
erro_pilha_io_27: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_27: CALL rotina_imprimir_inteiro_1

; BLOCO 049 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_14
    NAND expr_mascara_char_14
    INT constante_21_1

; BLOCO 050 - IMPRIMIR_TEXTO: "Digite o 2º valor:"; 0
    LDA endereco_texto_compartilhado_8
    STA io_compartilhado_ponteiro_1
    ADD constante_19_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_28
    JMP pilha_io_disponivel_28
erro_pilha_io_28: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_28: CALL rotina_imprimir_texto_1

; BLOCO 051 - LER_INT: b; 1
    LDA constante_256_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_29
    JMP pilha_io_disponivel_29
erro_pilha_io_29: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_29: CALL rotina_ler_inteiro_1
    STA b

; BLOCO 052 - IMPRIMIR_INT: b; 0
    LDA b
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_30
    JMP pilha_io_disponivel_30
erro_pilha_io_30: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_30: CALL rotina_imprimir_inteiro_1

; BLOCO 053 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_15
    NAND expr_mascara_char_15
    INT constante_21_1

; BLOCO 054 - ATRIBUIR: total=a*b
    LDA a
    STA expr_esquerda_1
    LDA b
    STA expr_direita_1
    LDA constante_0_1
    STA expr_produto_1
    LDA constante_16_1
    STA expr_bits_produto_1
multiplicacao_loop_1: LDA expr_direita_1
    NAND constante_1_1
    STA expr_nand_1
    NAND expr_nand_1
    SUB constante_0_1
    JZ multiplicacao_proximo_bit_1
    LDA expr_produto_1
    ADD expr_esquerda_1
    STA expr_produto_1
multiplicacao_proximo_bit_1: LDA expr_esquerda_1
    SHIFT constante_1_1
    STA expr_esquerda_1
    LDA expr_direita_1
    SHIFT constante_0_1
    STA expr_direita_1
    LDA expr_bits_produto_1
    SUB constante_1_1
    STA expr_bits_produto_1
    JZ multiplicacao_fim_1
    JMP multiplicacao_loop_1
multiplicacao_fim_1: LDA expr_produto_1
    STA total

; BLOCO 055 - IMPRIMIR_TEXTO: "O resultado é:"; 0
    LDA endereco_texto_compartilhado_10
    STA io_compartilhado_ponteiro_1
    ADD constante_15_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_31
    JMP pilha_io_disponivel_31
erro_pilha_io_31: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_31: CALL rotina_imprimir_texto_1

; BLOCO 056 - IMPRIMIR_INT: total; 0
    LDA total
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_32
    JMP pilha_io_disponivel_32
erro_pilha_io_32: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_32: CALL rotina_imprimir_inteiro_1

; BLOCO 057 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_16
    NAND expr_mascara_char_16
    INT constante_21_1

; BLOCO 058 - END: 
; BLOCO 059 - IF: opcao==4
if_alternativa_3: LDA opcao
    SUB constante_4_1
    JZ if_verdadeiro_4
    JMP if_fim_5

; BLOCO 060 - IMPRIMIR_TEXTO: "Digite o 1º valor:"; 0
if_verdadeiro_4: LDA endereco_texto_compartilhado_7
    STA io_compartilhado_ponteiro_1
    ADD constante_19_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_33
    JMP pilha_io_disponivel_33
erro_pilha_io_33: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_33: CALL rotina_imprimir_texto_1

; BLOCO 061 - LER_INT: a; 1
    LDA constante_256_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_34
    JMP pilha_io_disponivel_34
erro_pilha_io_34: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_34: CALL rotina_ler_inteiro_1
    STA a

; BLOCO 062 - IMPRIMIR_INT: a; 0
    LDA a
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_35
    JMP pilha_io_disponivel_35
erro_pilha_io_35: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_35: CALL rotina_imprimir_inteiro_1

; BLOCO 063 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_17
    NAND expr_mascara_char_17
    INT constante_21_1

; BLOCO 064 - IMPRIMIR_TEXTO: "Digite o 2º valor:"; 0
    LDA endereco_texto_compartilhado_8
    STA io_compartilhado_ponteiro_1
    ADD constante_19_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_36
    JMP pilha_io_disponivel_36
erro_pilha_io_36: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_36: CALL rotina_imprimir_texto_1

; BLOCO 065 - LER_INT: b; 1
    LDA constante_256_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_37
    JMP pilha_io_disponivel_37
erro_pilha_io_37: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_37: CALL rotina_ler_inteiro_1
    STA b

; BLOCO 066 - IMPRIMIR_INT: b; 0
    LDA b
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_38
    JMP pilha_io_disponivel_38
erro_pilha_io_38: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_38: CALL rotina_imprimir_inteiro_1

; BLOCO 067 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_18
    NAND expr_mascara_char_18
    INT constante_21_1

; BLOCO 068 - IF: b!=0
    LDA b
    SUB constante_0_1
    JZ if_alternativa_5

; BLOCO 069 - ATRIBUIR: total=a/b
if_verdadeiro_5: LDA a
    STA expr_esquerda_2
    LDA b
    STA expr_direita_2
    LDA constante_0_1
    STA expr_quociente_1
    STA expr_resto_1
    STA expr_sinal_quociente_1
    STA expr_sinal_resto_1
    LDA expr_direita_2
    SUB constante_0_1
    JZ erro_divisao_por_zero_1
    JMP divisao_por_zero_valido_1
erro_divisao_por_zero_1: LDA constante_2_1
    INT constante_25_1
divisao_por_zero_valido_1: LDA expr_esquerda_2
    SUB constante_0_1
    JN divisao_operando_negativo_1
    JMP divisao_operando_positivo_1
divisao_operando_negativo_1: LDA constante_0_1
    SUB expr_esquerda_2
    STA expr_esquerda_2
    LDA constante_1_1
    SUB expr_sinal_quociente_1
    STA expr_sinal_quociente_1
    LDA constante_1_1
    STA expr_sinal_resto_1
divisao_operando_positivo_1: LDA expr_direita_2
    SUB constante_0_1
    JN divisao_operando_negativo_2
    JMP divisao_operando_positivo_2
divisao_operando_negativo_2: LDA constante_0_1
    SUB expr_direita_2
    STA expr_direita_2
    LDA constante_1_1
    SUB expr_sinal_quociente_1
    STA expr_sinal_quociente_1
divisao_operando_positivo_2: LDA constante_16_1
    STA expr_bits_divisao_1
divisao_loop_1: LDA expr_resto_1
    SHIFT constante_1_1
    STA expr_resto_1
    LDA expr_esquerda_2
    SUB constante_0_1
    JN divisao_bit_um_1
    JMP divisao_bit_fim_1
divisao_bit_um_1: LDA expr_resto_1
    ADD constante_1_1
    STA expr_resto_1
divisao_bit_fim_1: LDA expr_esquerda_2
    SHIFT constante_1_1
    STA expr_esquerda_2
    LDA expr_quociente_1
    SHIFT constante_1_1
    STA expr_quociente_1
    LDA expr_resto_1
    SUB constante_0_1
    JN divisao_resto_bit_alto_1
    LDA expr_direita_2
    SUB constante_0_1
    JN divisao_proximo_bit_1
    JMP divisao_comparar_magnitudes_1
divisao_resto_bit_alto_1: LDA expr_direita_2
    SUB constante_0_1
    JN divisao_comparar_magnitudes_1
    JMP divisao_subtrair_1
divisao_comparar_magnitudes_1: LDA expr_resto_1
    SUB expr_direita_2
    JN divisao_proximo_bit_1
divisao_subtrair_1: LDA expr_resto_1
    SUB expr_direita_2
    STA expr_resto_1
    LDA expr_quociente_1
    ADD constante_1_1
    STA expr_quociente_1
divisao_proximo_bit_1: LDA expr_bits_divisao_1
    SUB constante_1_1
    STA expr_bits_divisao_1
    JZ divisao_fim_1
    JMP divisao_loop_1
divisao_fim_1: LDA expr_sinal_quociente_1
    SUB constante_0_1
    JZ divisao_resultado_positivo_1
    LDA constante_0_1
    SUB expr_quociente_1
    STA expr_quociente_1
divisao_resultado_positivo_1: LDA expr_quociente_1
    STA total

; BLOCO 070 - IMPRIMIR_TEXTO: "O resultado é:"; 0
    LDA endereco_texto_compartilhado_10
    STA io_compartilhado_ponteiro_1
    ADD constante_15_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_39
    JMP pilha_io_disponivel_39
erro_pilha_io_39: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_39: CALL rotina_imprimir_texto_1

; BLOCO 071 - IMPRIMIR_INT: total; 0
    LDA total
    STA io_compartilhado_valor_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_40
    JMP pilha_io_disponivel_40
erro_pilha_io_40: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_40: CALL rotina_imprimir_inteiro_1

; BLOCO 072 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_19
    NAND expr_mascara_char_19
    INT constante_21_1

; BLOCO 073 - ELSE: 
    JMP if_fim_5

; BLOCO 074 - IMPRIMIR_TEXTO: "Não é possível realizar divisão por zero!"; 0
if_alternativa_5: LDA endereco_texto_compartilhado_11
    STA io_compartilhado_ponteiro_1
    ADD constante_42_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_41
    JMP pilha_io_disponivel_41
erro_pilha_io_41: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_41: CALL rotina_imprimir_texto_1

; BLOCO 075 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_20
    NAND expr_mascara_char_20
    INT constante_21_1

; BLOCO 076 - END: 
; BLOCO 078 - IF: opcao>5
if_fim_5: LDA constante_5_1
    SUB constante_0_1
    JN comparacao_esquerda_negativa_1
    LDA opcao
    SUB constante_0_1
    JN if_alternativa_6
    JMP comparacao_mesmo_sinal_1
comparacao_esquerda_negativa_1: LDA opcao
    SUB constante_0_1
    JN comparacao_mesmo_sinal_1
    JMP if_verdadeiro_6
comparacao_mesmo_sinal_1: LDA constante_5_1
    SUB opcao
    JN if_verdadeiro_6
    JMP if_alternativa_6

; BLOCO 079 - IMPRIMIR_TEXTO: "Opção Inválida!"; 0
if_verdadeiro_6: LDA endereco_texto_compartilhado_12
    STA io_compartilhado_ponteiro_1
    ADD constante_16_1
    STA io_compartilhado_limite_1
    LDA constante_0_1
    STA io_compartilhado_porta_1
    MOV $SS
    STA io_compartilhado_base_pilha_1
    MOV $SP
    SUB constante_1_1
    SUB io_compartilhado_base_pilha_1
    JN erro_pilha_io_42
    JMP pilha_io_disponivel_42
erro_pilha_io_42: MOV 0x0005
    INT constante_25_1

; I/O compartilhado: uma cópia desta rotina atende todos os blocos e dispositivos. CALL usa uma palavra de pilha; RET a libera.
pilha_io_disponivel_42: CALL rotina_imprimir_texto_1

; BLOCO 080 - NOVA_LINHA: 0
    LDA constante_10_1
    NAND constante_255_1
    STA expr_mascara_char_21
    NAND expr_mascara_char_21
    INT constante_21_1

; BLOCO 081 - END: 
; BLOCO 082 - END: 
if_alternativa_6: JMP while_condicao_1

; GERADOR - FIM_DO_CODIGO: Barreira: não executar corpos de rotinas por queda de fluxo.
while_fim_1: INT constante_25_1

; GERADOR - ROTINA_COMPARTILHADA: IMPRIMIR_TEXTO
; Rotina interna sem callbacks nem chamadas aninhadas: workspace próprio reutilizado; não altera o FP do usuário.
rotina_imprimir_texto_1: LDA io_compartilhado_limite_1
    SUB constante_0_1
    JZ imprimir_texto_dentro_limite_1
    LDA io_compartilhado_ponteiro_1
    SUB io_compartilhado_limite_1
    JN imprimir_texto_dentro_limite_1
    JMP erro_io_texto_sem_nul_1
imprimir_texto_dentro_limite_1: LDA io_compartilhado_ponteiro_1
    SUB constante_0_1
    JN erro_endereco_ponteiro_1
    LDA io_compartilhado_ponteiro_1
    SUB constante_4096_1
    JN endereco_ponteiro_valido_1
erro_endereco_ponteiro_1: LDA constante_4_1
    INT constante_25_1
endereco_ponteiro_valido_1: LDI io_compartilhado_ponteiro_1
    NAND constante_255_1
    STA expr_mascara_char_22
    NAND expr_mascara_char_22
    SUB constante_0_1
    JZ imprimir_texto_fim_1
    NAND constante_255_1
    STA expr_mascara_char_23
    NAND expr_mascara_char_23
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA io_compartilhado_ponteiro_1
    ADD constante_1_1
    STA io_compartilhado_ponteiro_1
    JMP rotina_imprimir_texto_1
erro_io_texto_sem_nul_1: LDA constante_7_1
    INT constante_25_1
imprimir_texto_fim_1: RET

; GERADOR - ROTINA_COMPARTILHADA: LER_INT
; Rotina interna sem callbacks nem chamadas aninhadas: workspace próprio reutilizado; não altera o FP do usuário.
rotina_ler_inteiro_1: LDA constante_0_1
    STA expr_io_lido_1
    LDA constante_0_1
    STA expr_io_negativo_1
    LDA constante_0_1
    STA expr_io_digitos_lidos_1
ler_int_espacos_1: LDA io_compartilhado_porta_1
    INT constante_20_1
    NAND constante_255_1
    STA expr_mascara_char_24
    NAND expr_mascara_char_24
    STA expr_io_caractere_1
    SUB constante_0_1
    JZ ler_int_espacos_1
    LDA expr_io_caractere_1
    SUB constante_9_1
    JZ ler_int_espacos_1
    LDA expr_io_caractere_1
    SUB constante_10_1
    JZ ler_int_espacos_1
    LDA expr_io_caractere_1
    SUB constante_13_1
    JZ ler_int_espacos_1
    LDA expr_io_caractere_1
    SUB constante_32_1
    JZ ler_int_espacos_1
    LDA expr_io_caractere_1
    SUB constante_45_1
    JZ ler_int_menos_1
    LDA expr_io_caractere_1
    SUB constante_43_1
    JZ ler_int_sinal_1
    JMP ler_int_digitos_1
ler_int_menos_1: LDA constante_1_1
    STA expr_io_negativo_1
ler_int_sinal_1: LDA io_compartilhado_porta_1
    INT constante_20_1
    NAND constante_255_1
    STA expr_mascara_char_25
    NAND expr_mascara_char_25
    STA expr_io_caractere_1
    SUB constante_0_1
    JZ ler_int_sinal_1
ler_int_digitos_1: LDA expr_io_caractere_1
    SUB constante_48_1
    JN ler_int_delimitador_1
    STA expr_io_digito_lido_1
    SUB constante_10_1
    JN ler_int_digito_valido_1
    JMP ler_int_delimitador_1
ler_int_digito_valido_1: LDA expr_io_lido_1
    SUB constante_menos_3276_1
    JN erro_io_inteiro_invalido_1
    JZ ler_int_ultimo_limite_1
    JMP ler_int_acumular_1
ler_int_ultimo_limite_1: LDA expr_io_negativo_1
    SUB constante_0_1
    JZ ler_int_limite_positivo_1
    LDA expr_io_digito_lido_1
    SUB constante_9_1
    JN ler_int_acumular_1
    JMP erro_io_inteiro_invalido_1
ler_int_limite_positivo_1: LDA expr_io_digito_lido_1
    SUB constante_8_1
    JN ler_int_acumular_1
    JMP erro_io_inteiro_invalido_1
ler_int_acumular_1: LDA expr_io_lido_1
    SHIFT constante_1_1
    STA expr_io_numero_vezes_dois_1
    SHIFT constante_1_1
    SHIFT constante_1_1
    ADD expr_io_numero_vezes_dois_1
    SUB expr_io_digito_lido_1
    STA expr_io_lido_1
    LDA constante_1_1
    STA expr_io_digitos_lidos_1
ler_int_proximo_1: LDA io_compartilhado_porta_1
    INT constante_20_1
    NAND constante_255_1
    STA expr_mascara_char_26
    NAND expr_mascara_char_26
    STA expr_io_caractere_1
    SUB constante_0_1
    JZ ler_int_proximo_1
    JMP ler_int_digitos_1
ler_int_delimitador_1: LDA expr_io_digitos_lidos_1
    SUB constante_0_1
    JZ erro_io_inteiro_invalido_1
    LDA expr_io_caractere_1
    SUB constante_9_1
    JZ ler_int_terminar_1
    LDA expr_io_caractere_1
    SUB constante_10_1
    JZ ler_int_terminar_1
    LDA expr_io_caractere_1
    SUB constante_13_1
    JZ ler_int_terminar_1
    LDA expr_io_caractere_1
    SUB constante_32_1
    JZ ler_int_terminar_1
    JMP erro_io_inteiro_invalido_1
ler_int_terminar_1: LDA expr_io_negativo_1
    SUB constante_0_1
    JZ ler_int_retornar_positivo_1
    LDA expr_io_lido_1
    JMP ler_int_fim_1
ler_int_retornar_positivo_1: LDA constante_0_1
    SUB expr_io_lido_1
    JMP ler_int_fim_1
erro_io_inteiro_invalido_1: LDA constante_6_1
    INT constante_25_1
ler_int_fim_1: RET

; GERADOR - ROTINA_COMPARTILHADA: IMPRIMIR_INT
; Rotina interna sem callbacks nem chamadas aninhadas: workspace próprio reutilizado; não altera o FP do usuário.
rotina_imprimir_inteiro_1: LDA io_compartilhado_valor_1
    STA expr_io_numero_1
    SUB constante_0_1
    JN imprimir_int_negativo_1
    JMP imprimir_int_magnitude_1

; Conversão de int16 em caracteres decimais
imprimir_int_negativo_1: LDA constante_45_1
    NAND constante_255_1
    STA expr_mascara_char_27
    NAND expr_mascara_char_27
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA expr_io_numero_1
    SUB constante_menos_32768_1
    JZ imprimir_int_minimo_1
    LDA constante_0_1
    SUB expr_io_numero_1
    STA expr_io_numero_1
imprimir_int_magnitude_1: LDA constante_0_1
    STA expr_io_primeiro_digito_1
    LDA constante_0_1
    STA expr_io_digito_1
decimal_extrair_1: LDA expr_io_numero_1
    SUB constante_10000_1
    JN decimal_extraido_1
    STA expr_io_numero_1
    LDA expr_io_digito_1
    ADD constante_1_1
    STA expr_io_digito_1
    JMP decimal_extrair_1
decimal_extraido_1: LDA expr_io_primeiro_digito_1
    SUB constante_0_1
    JZ decimal_testar_primeiro_1
    JMP decimal_emitir_1
decimal_testar_primeiro_1: LDA expr_io_digito_1
    SUB constante_0_1
    JZ decimal_proxima_casa_1
decimal_emitir_1: LDA expr_io_digito_1
    ADD constante_48_1
    NAND constante_255_1
    STA expr_mascara_char_28
    NAND expr_mascara_char_28
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA constante_1_1
    STA expr_io_primeiro_digito_1
decimal_proxima_casa_1: LDA constante_0_1
    STA expr_io_digito_1
decimal_extrair_2: LDA expr_io_numero_1
    SUB constante_1000_1
    JN decimal_extraido_2
    STA expr_io_numero_1
    LDA expr_io_digito_1
    ADD constante_1_1
    STA expr_io_digito_1
    JMP decimal_extrair_2
decimal_extraido_2: LDA expr_io_primeiro_digito_1
    SUB constante_0_1
    JZ decimal_testar_primeiro_2
    JMP decimal_emitir_2
decimal_testar_primeiro_2: LDA expr_io_digito_1
    SUB constante_0_1
    JZ decimal_proxima_casa_2
decimal_emitir_2: LDA expr_io_digito_1
    ADD constante_48_1
    NAND constante_255_1
    STA expr_mascara_char_29
    NAND expr_mascara_char_29
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA constante_1_1
    STA expr_io_primeiro_digito_1
decimal_proxima_casa_2: LDA constante_0_1
    STA expr_io_digito_1
decimal_extrair_3: LDA expr_io_numero_1
    SUB constante_100_1
    JN decimal_extraido_3
    STA expr_io_numero_1
    LDA expr_io_digito_1
    ADD constante_1_1
    STA expr_io_digito_1
    JMP decimal_extrair_3
decimal_extraido_3: LDA expr_io_primeiro_digito_1
    SUB constante_0_1
    JZ decimal_testar_primeiro_3
    JMP decimal_emitir_3
decimal_testar_primeiro_3: LDA expr_io_digito_1
    SUB constante_0_1
    JZ decimal_proxima_casa_3
decimal_emitir_3: LDA expr_io_digito_1
    ADD constante_48_1
    NAND constante_255_1
    STA expr_mascara_char_30
    NAND expr_mascara_char_30
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA constante_1_1
    STA expr_io_primeiro_digito_1
decimal_proxima_casa_3: LDA constante_0_1
    STA expr_io_digito_1
decimal_extrair_4: LDA expr_io_numero_1
    SUB constante_10_1
    JN decimal_extraido_4
    STA expr_io_numero_1
    LDA expr_io_digito_1
    ADD constante_1_1
    STA expr_io_digito_1
    JMP decimal_extrair_4
decimal_extraido_4: LDA expr_io_primeiro_digito_1
    SUB constante_0_1
    JZ decimal_testar_primeiro_4
    JMP decimal_emitir_4
decimal_testar_primeiro_4: LDA expr_io_digito_1
    SUB constante_0_1
    JZ decimal_proxima_casa_4
decimal_emitir_4: LDA expr_io_digito_1
    ADD constante_48_1
    NAND constante_255_1
    STA expr_mascara_char_31
    NAND expr_mascara_char_31
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA constante_1_1
    STA expr_io_primeiro_digito_1
decimal_proxima_casa_4: LDA constante_0_1
    STA expr_io_digito_1
decimal_extrair_5: LDA expr_io_numero_1
    SUB constante_1_1
    JN decimal_extraido_5
    STA expr_io_numero_1
    LDA expr_io_digito_1
    ADD constante_1_1
    STA expr_io_digito_1
    JMP decimal_extrair_5
decimal_extraido_5: LDA expr_io_digito_1
    ADD constante_48_1
    NAND constante_255_1
    STA expr_mascara_char_32
    NAND expr_mascara_char_32
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA constante_1_1
    STA expr_io_primeiro_digito_1
decimal_proxima_casa_5: JMP imprimir_int_fim_1
imprimir_int_minimo_1: LDA constante_51_1
    NAND constante_255_1
    STA expr_mascara_char_33
    NAND expr_mascara_char_33
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA constante_50_1
    NAND constante_255_1
    STA expr_mascara_char_34
    NAND expr_mascara_char_34
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA constante_55_1
    NAND constante_255_1
    STA expr_mascara_char_35
    NAND expr_mascara_char_35
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA constante_54_1
    NAND constante_255_1
    STA expr_mascara_char_36
    NAND expr_mascara_char_36
    ADD io_compartilhado_porta_1
    INT constante_21_1
    LDA constante_56_1
    NAND constante_255_1
    STA expr_mascara_char_37
    NAND expr_mascara_char_37
    ADD io_compartilhado_porta_1
    INT constante_21_1
imprimir_int_fim_1: RET

; GERADOR - SENTINELA_FIM_CODIGO: Proteção do limite de código; não alcançada no fluxo normal das rotinas.
    INT constante_25_1

.data
; Globais, constantes e workspace auxiliar; locais das funções usam a pilha.
opcao: DD 0x0000
a: DD 0x0000
b: DD 0x0000
total: DD 0x0000
io_compartilhado_valor_1: DD 0x0000
io_compartilhado_ponteiro_1: DD 0x0000
io_compartilhado_limite_1: DD 0x0000
io_compartilhado_porta_1: DD 0x0000
io_compartilhado_base_pilha_1: DD 0x0000
constante_5_1: DD 0x0005
texto_literal_compartilhado_1: DD 0x0044
texto_literal_compartilhado_1_elemento_1: DD 0x0069
texto_literal_compartilhado_1_elemento_2: DD 0x0067
texto_literal_compartilhado_1_elemento_3: DD 0x0069
texto_literal_compartilhado_1_elemento_4: DD 0x0074
texto_literal_compartilhado_1_elemento_5: DD 0x0065
texto_literal_compartilhado_1_elemento_6: DD 0x0020
texto_literal_compartilhado_1_elemento_7: DD 0x0061
texto_literal_compartilhado_1_elemento_8: DD 0x0020
texto_literal_compartilhado_1_elemento_9: DD 0x006f
texto_literal_compartilhado_1_elemento_10: DD 0x0070
texto_literal_compartilhado_1_elemento_11: DD 0x00e7
texto_literal_compartilhado_1_elemento_12: DD 0x00e3
texto_literal_compartilhado_1_elemento_13: DD 0x006f
texto_literal_compartilhado_1_elemento_14: DD 0x0020
texto_literal_compartilhado_1_elemento_15: DD 0x0064
texto_literal_compartilhado_1_elemento_16: DD 0x0065
texto_literal_compartilhado_1_elemento_17: DD 0x0073
texto_literal_compartilhado_1_elemento_18: DD 0x0065
texto_literal_compartilhado_1_elemento_19: DD 0x006a
texto_literal_compartilhado_1_elemento_20: DD 0x0061
texto_literal_compartilhado_1_elemento_21: DD 0x0064
texto_literal_compartilhado_1_elemento_22: DD 0x0061
texto_literal_compartilhado_1_elemento_23: DD 0x003a
texto_literal_compartilhado_1_elemento_24: DD 0x0000
endereco_texto_compartilhado_1: DD texto_literal_compartilhado_1
constante_25_1: DD 0x0019
constante_0_1: DD 0x0000
constante_1_1: DD 0x0001
constante_10_1: DD 0x000a
constante_255_1: DD 0x00ff
expr_mascara_char_1: DD 0x0000
constante_21_1: DD 0x0015
texto_literal_compartilhado_2: DD 0x0031
texto_literal_compartilhado_2_elemento_1: DD 0x002e
texto_literal_compartilhado_2_elemento_2: DD 0x0020
texto_literal_compartilhado_2_elemento_3: DD 0x0053
texto_literal_compartilhado_2_elemento_4: DD 0x006f
texto_literal_compartilhado_2_elemento_5: DD 0x006d
texto_literal_compartilhado_2_elemento_6: DD 0x0061
texto_literal_compartilhado_2_elemento_7: DD 0x0072
texto_literal_compartilhado_2_elemento_8: DD 0x0000
endereco_texto_compartilhado_2: DD texto_literal_compartilhado_2
constante_9_1: DD 0x0009
expr_mascara_char_2: DD 0x0000
texto_literal_compartilhado_3: DD 0x0032
texto_literal_compartilhado_3_elemento_1: DD 0x002e
texto_literal_compartilhado_3_elemento_2: DD 0x0020
texto_literal_compartilhado_3_elemento_3: DD 0x0053
texto_literal_compartilhado_3_elemento_4: DD 0x0075
texto_literal_compartilhado_3_elemento_5: DD 0x0062
texto_literal_compartilhado_3_elemento_6: DD 0x0074
texto_literal_compartilhado_3_elemento_7: DD 0x0072
texto_literal_compartilhado_3_elemento_8: DD 0x0061
texto_literal_compartilhado_3_elemento_9: DD 0x0069
texto_literal_compartilhado_3_elemento_10: DD 0x0072
texto_literal_compartilhado_3_elemento_11: DD 0x0000
endereco_texto_compartilhado_3: DD texto_literal_compartilhado_3
constante_12_1: DD 0x000c
expr_mascara_char_3: DD 0x0000
texto_literal_compartilhado_4: DD 0x0033
texto_literal_compartilhado_4_elemento_1: DD 0x002e
texto_literal_compartilhado_4_elemento_2: DD 0x0020
texto_literal_compartilhado_4_elemento_3: DD 0x004d
texto_literal_compartilhado_4_elemento_4: DD 0x0075
texto_literal_compartilhado_4_elemento_5: DD 0x006c
texto_literal_compartilhado_4_elemento_6: DD 0x0074
texto_literal_compartilhado_4_elemento_7: DD 0x0069
texto_literal_compartilhado_4_elemento_8: DD 0x0070
texto_literal_compartilhado_4_elemento_9: DD 0x006c
texto_literal_compartilhado_4_elemento_10: DD 0x0069
texto_literal_compartilhado_4_elemento_11: DD 0x0063
texto_literal_compartilhado_4_elemento_12: DD 0x0061
texto_literal_compartilhado_4_elemento_13: DD 0x0072
texto_literal_compartilhado_4_elemento_14: DD 0x0000
endereco_texto_compartilhado_4: DD texto_literal_compartilhado_4
constante_15_1: DD 0x000f
expr_mascara_char_4: DD 0x0000
texto_literal_compartilhado_5: DD 0x0034
texto_literal_compartilhado_5_elemento_1: DD 0x002e
texto_literal_compartilhado_5_elemento_2: DD 0x0020
texto_literal_compartilhado_5_elemento_3: DD 0x0044
texto_literal_compartilhado_5_elemento_4: DD 0x0069
texto_literal_compartilhado_5_elemento_5: DD 0x0076
texto_literal_compartilhado_5_elemento_6: DD 0x0069
texto_literal_compartilhado_5_elemento_7: DD 0x0064
texto_literal_compartilhado_5_elemento_8: DD 0x0069
texto_literal_compartilhado_5_elemento_9: DD 0x0072
texto_literal_compartilhado_5_elemento_10: DD 0x0000
endereco_texto_compartilhado_5: DD texto_literal_compartilhado_5
constante_11_1: DD 0x000b
expr_mascara_char_5: DD 0x0000
texto_literal_compartilhado_6: DD 0x0035
texto_literal_compartilhado_6_elemento_1: DD 0x002e
texto_literal_compartilhado_6_elemento_2: DD 0x0020
texto_literal_compartilhado_6_elemento_3: DD 0x0045
texto_literal_compartilhado_6_elemento_4: DD 0x006e
texto_literal_compartilhado_6_elemento_5: DD 0x0063
texto_literal_compartilhado_6_elemento_6: DD 0x0065
texto_literal_compartilhado_6_elemento_7: DD 0x0072
texto_literal_compartilhado_6_elemento_8: DD 0x0072
texto_literal_compartilhado_6_elemento_9: DD 0x0061
texto_literal_compartilhado_6_elemento_10: DD 0x0072
texto_literal_compartilhado_6_elemento_11: DD 0x0000
endereco_texto_compartilhado_6: DD texto_literal_compartilhado_6
expr_mascara_char_6: DD 0x0000
constante_256_1: DD 0x0100
expr_mascara_char_7: DD 0x0000
texto_literal_compartilhado_7: DD 0x0044
texto_literal_compartilhado_7_elemento_1: DD 0x0069
texto_literal_compartilhado_7_elemento_2: DD 0x0067
texto_literal_compartilhado_7_elemento_3: DD 0x0069
texto_literal_compartilhado_7_elemento_4: DD 0x0074
texto_literal_compartilhado_7_elemento_5: DD 0x0065
texto_literal_compartilhado_7_elemento_6: DD 0x0020
texto_literal_compartilhado_7_elemento_7: DD 0x006f
texto_literal_compartilhado_7_elemento_8: DD 0x0020
texto_literal_compartilhado_7_elemento_9: DD 0x0031
texto_literal_compartilhado_7_elemento_10: DD 0x00ba
texto_literal_compartilhado_7_elemento_11: DD 0x0020
texto_literal_compartilhado_7_elemento_12: DD 0x0076
texto_literal_compartilhado_7_elemento_13: DD 0x0061
texto_literal_compartilhado_7_elemento_14: DD 0x006c
texto_literal_compartilhado_7_elemento_15: DD 0x006f
texto_literal_compartilhado_7_elemento_16: DD 0x0072
texto_literal_compartilhado_7_elemento_17: DD 0x003a
texto_literal_compartilhado_7_elemento_18: DD 0x0000
endereco_texto_compartilhado_7: DD texto_literal_compartilhado_7
constante_19_1: DD 0x0013
expr_mascara_char_8: DD 0x0000
texto_literal_compartilhado_8: DD 0x0044
texto_literal_compartilhado_8_elemento_1: DD 0x0069
texto_literal_compartilhado_8_elemento_2: DD 0x0067
texto_literal_compartilhado_8_elemento_3: DD 0x0069
texto_literal_compartilhado_8_elemento_4: DD 0x0074
texto_literal_compartilhado_8_elemento_5: DD 0x0065
texto_literal_compartilhado_8_elemento_6: DD 0x0020
texto_literal_compartilhado_8_elemento_7: DD 0x006f
texto_literal_compartilhado_8_elemento_8: DD 0x0020
texto_literal_compartilhado_8_elemento_9: DD 0x0032
texto_literal_compartilhado_8_elemento_10: DD 0x00ba
texto_literal_compartilhado_8_elemento_11: DD 0x0020
texto_literal_compartilhado_8_elemento_12: DD 0x0076
texto_literal_compartilhado_8_elemento_13: DD 0x0061
texto_literal_compartilhado_8_elemento_14: DD 0x006c
texto_literal_compartilhado_8_elemento_15: DD 0x006f
texto_literal_compartilhado_8_elemento_16: DD 0x0072
texto_literal_compartilhado_8_elemento_17: DD 0x003a
texto_literal_compartilhado_8_elemento_18: DD 0x0000
endereco_texto_compartilhado_8: DD texto_literal_compartilhado_8
expr_mascara_char_9: DD 0x0000
texto_literal_compartilhado_9: DD 0x004f
texto_literal_compartilhado_9_elemento_1: DD 0x0020
texto_literal_compartilhado_9_elemento_2: DD 0x0072
texto_literal_compartilhado_9_elemento_3: DD 0x0065
texto_literal_compartilhado_9_elemento_4: DD 0x0073
texto_literal_compartilhado_9_elemento_5: DD 0x0075
texto_literal_compartilhado_9_elemento_6: DD 0x006c
texto_literal_compartilhado_9_elemento_7: DD 0x0074
texto_literal_compartilhado_9_elemento_8: DD 0x0061
texto_literal_compartilhado_9_elemento_9: DD 0x0064
texto_literal_compartilhado_9_elemento_10: DD 0x006f
texto_literal_compartilhado_9_elemento_11: DD 0x0020
texto_literal_compartilhado_9_elemento_12: DD 0x00e9
texto_literal_compartilhado_9_elemento_13: DD 0x003a
texto_literal_compartilhado_9_elemento_14: DD 0x0020
texto_literal_compartilhado_9_elemento_15: DD 0x0000
endereco_texto_compartilhado_9: DD texto_literal_compartilhado_9
constante_16_1: DD 0x0010
expr_mascara_char_10: DD 0x0000
constante_2_1: DD 0x0002
expr_mascara_char_11: DD 0x0000
expr_mascara_char_12: DD 0x0000
expr_mascara_char_13: DD 0x0000
constante_3_1: DD 0x0003
expr_mascara_char_14: DD 0x0000
expr_mascara_char_15: DD 0x0000
expr_esquerda_1: DD 0x0000
expr_direita_1: DD 0x0000
expr_produto_1: DD 0x0000
expr_bits_produto_1: DD 0x0000
expr_nand_1: DD 0x0000
texto_literal_compartilhado_10: DD 0x004f
texto_literal_compartilhado_10_elemento_1: DD 0x0020
texto_literal_compartilhado_10_elemento_2: DD 0x0072
texto_literal_compartilhado_10_elemento_3: DD 0x0065
texto_literal_compartilhado_10_elemento_4: DD 0x0073
texto_literal_compartilhado_10_elemento_5: DD 0x0075
texto_literal_compartilhado_10_elemento_6: DD 0x006c
texto_literal_compartilhado_10_elemento_7: DD 0x0074
texto_literal_compartilhado_10_elemento_8: DD 0x0061
texto_literal_compartilhado_10_elemento_9: DD 0x0064
texto_literal_compartilhado_10_elemento_10: DD 0x006f
texto_literal_compartilhado_10_elemento_11: DD 0x0020
texto_literal_compartilhado_10_elemento_12: DD 0x00e9
texto_literal_compartilhado_10_elemento_13: DD 0x003a
texto_literal_compartilhado_10_elemento_14: DD 0x0000
endereco_texto_compartilhado_10: DD texto_literal_compartilhado_10
expr_mascara_char_16: DD 0x0000
constante_4_1: DD 0x0004
expr_mascara_char_17: DD 0x0000
expr_mascara_char_18: DD 0x0000
expr_esquerda_2: DD 0x0000
expr_direita_2: DD 0x0000
expr_quociente_1: DD 0x0000
expr_resto_1: DD 0x0000
expr_sinal_quociente_1: DD 0x0000
expr_sinal_resto_1: DD 0x0000
expr_bits_divisao_1: DD 0x0000
expr_mascara_char_19: DD 0x0000
texto_literal_compartilhado_11: DD 0x004e
texto_literal_compartilhado_11_elemento_1: DD 0x00e3
texto_literal_compartilhado_11_elemento_2: DD 0x006f
texto_literal_compartilhado_11_elemento_3: DD 0x0020
texto_literal_compartilhado_11_elemento_4: DD 0x00e9
texto_literal_compartilhado_11_elemento_5: DD 0x0020
texto_literal_compartilhado_11_elemento_6: DD 0x0070
texto_literal_compartilhado_11_elemento_7: DD 0x006f
texto_literal_compartilhado_11_elemento_8: DD 0x0073
texto_literal_compartilhado_11_elemento_9: DD 0x0073
texto_literal_compartilhado_11_elemento_10: DD 0x00ed
texto_literal_compartilhado_11_elemento_11: DD 0x0076
texto_literal_compartilhado_11_elemento_12: DD 0x0065
texto_literal_compartilhado_11_elemento_13: DD 0x006c
texto_literal_compartilhado_11_elemento_14: DD 0x0020
texto_literal_compartilhado_11_elemento_15: DD 0x0072
texto_literal_compartilhado_11_elemento_16: DD 0x0065
texto_literal_compartilhado_11_elemento_17: DD 0x0061
texto_literal_compartilhado_11_elemento_18: DD 0x006c
texto_literal_compartilhado_11_elemento_19: DD 0x0069
texto_literal_compartilhado_11_elemento_20: DD 0x007a
texto_literal_compartilhado_11_elemento_21: DD 0x0061
texto_literal_compartilhado_11_elemento_22: DD 0x0072
texto_literal_compartilhado_11_elemento_23: DD 0x0020
texto_literal_compartilhado_11_elemento_24: DD 0x0064
texto_literal_compartilhado_11_elemento_25: DD 0x0069
texto_literal_compartilhado_11_elemento_26: DD 0x0076
texto_literal_compartilhado_11_elemento_27: DD 0x0069
texto_literal_compartilhado_11_elemento_28: DD 0x0073
texto_literal_compartilhado_11_elemento_29: DD 0x00e3
texto_literal_compartilhado_11_elemento_30: DD 0x006f
texto_literal_compartilhado_11_elemento_31: DD 0x0020
texto_literal_compartilhado_11_elemento_32: DD 0x0070
texto_literal_compartilhado_11_elemento_33: DD 0x006f
texto_literal_compartilhado_11_elemento_34: DD 0x0072
texto_literal_compartilhado_11_elemento_35: DD 0x0020
texto_literal_compartilhado_11_elemento_36: DD 0x007a
texto_literal_compartilhado_11_elemento_37: DD 0x0065
texto_literal_compartilhado_11_elemento_38: DD 0x0072
texto_literal_compartilhado_11_elemento_39: DD 0x006f
texto_literal_compartilhado_11_elemento_40: DD 0x0021
texto_literal_compartilhado_11_elemento_41: DD 0x0000
endereco_texto_compartilhado_11: DD texto_literal_compartilhado_11
constante_42_1: DD 0x002a
expr_mascara_char_20: DD 0x0000
texto_literal_compartilhado_12: DD 0x004f
texto_literal_compartilhado_12_elemento_1: DD 0x0070
texto_literal_compartilhado_12_elemento_2: DD 0x00e7
texto_literal_compartilhado_12_elemento_3: DD 0x00e3
texto_literal_compartilhado_12_elemento_4: DD 0x006f
texto_literal_compartilhado_12_elemento_5: DD 0x0020
texto_literal_compartilhado_12_elemento_6: DD 0x0049
texto_literal_compartilhado_12_elemento_7: DD 0x006e
texto_literal_compartilhado_12_elemento_8: DD 0x0076
texto_literal_compartilhado_12_elemento_9: DD 0x00e1
texto_literal_compartilhado_12_elemento_10: DD 0x006c
texto_literal_compartilhado_12_elemento_11: DD 0x0069
texto_literal_compartilhado_12_elemento_12: DD 0x0064
texto_literal_compartilhado_12_elemento_13: DD 0x0061
texto_literal_compartilhado_12_elemento_14: DD 0x0021
texto_literal_compartilhado_12_elemento_15: DD 0x0000
endereco_texto_compartilhado_12: DD texto_literal_compartilhado_12
expr_mascara_char_21: DD 0x0000
constante_4096_1: DD 0x1000
expr_mascara_char_22: DD 0x0000
expr_mascara_char_23: DD 0x0000
constante_7_1: DD 0x0007
expr_io_lido_1: DD 0x0000
expr_io_caractere_1: DD 0x0000
expr_io_negativo_1: DD 0x0000
expr_io_digito_lido_1: DD 0x0000
expr_io_digitos_lidos_1: DD 0x0000
expr_io_numero_vezes_dois_1: DD 0x0000
constante_20_1: DD 0x0014
expr_mascara_char_24: DD 0x0000
constante_13_1: DD 0x000d
constante_32_1: DD 0x0020
constante_45_1: DD 0x002d
constante_43_1: DD 0x002b
expr_mascara_char_25: DD 0x0000
constante_48_1: DD 0x0030
constante_menos_3276_1: DD 0xf334
constante_8_1: DD 0x0008
expr_mascara_char_26: DD 0x0000
constante_6_1: DD 0x0006
expr_io_numero_1: DD 0x0000
expr_io_digito_1: DD 0x0000
expr_io_primeiro_digito_1: DD 0x0000
expr_mascara_char_27: DD 0x0000
constante_menos_32768_1: DD 0x8000
constante_10000_1: DD 0x2710
expr_mascara_char_28: DD 0x0000
constante_1000_1: DD 0x03e8
expr_mascara_char_29: DD 0x0000
constante_100_1: DD 0x0064
expr_mascara_char_30: DD 0x0000
expr_mascara_char_31: DD 0x0000
expr_mascara_char_32: DD 0x0000
constante_51_1: DD 0x0033
expr_mascara_char_33: DD 0x0000
constante_50_1: DD 0x0032
expr_mascara_char_34: DD 0x0000
constante_55_1: DD 0x0037
expr_mascara_char_35: DD 0x0000
constante_54_1: DD 0x0036
expr_mascara_char_36: DD 0x0000
constante_56_1: DD 0x0038
expr_mascara_char_37: DD 0x0000

; Pilha em palavras; cresce para endereços menores.

.stack 64
