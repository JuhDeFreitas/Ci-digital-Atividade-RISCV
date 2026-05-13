# Atividade - Processador RISC-V RV32I Single Cycle

CI Digital - Turma 2 - 1.2026

Júlia de Freitas Carvalho

## Descrição

Este projeto implementa um processador RISC-V RV32I Single Cycle em Verilog HDL baseado na arquitetura monociclo. O sistema foi desenvolvido a partir de uma adaptação de uma arquitetura MIPS Single Cycle para a ISA RISC-V.

O projeto inclui:

* Unidade de controle
* Banco de registradores
* ALU
* Unidade de controle da ALU
* Gerador de imediato
* Memória de instruções
* Memória de dados
* Contador de programa (PC)
* Testbench funcional

---

# Estrutura do Projeto

```text
ATIVIDADE_06_05/
│
├── src/
│   ├── ALU.v
│   ├── ALU_Control_Unit.v
│   ├── Control_Unit.v
│   ├── Data_Memory.v
│   ├── immediate_generator.v
│   ├── Instr_Memory.v
│   ├── PC_Counter.v
│   ├── Reg_File.v
│   └── riscv_single_cycle_top.v
│
├── tb/
│   └── tb_riscv_single_cycle.v
│
├── mem/
│   └── program.mem
│
└── waves/
    └── rv32i_wave.vcd
```

---

# Arquitetura Implementada

A arquitetura implementada segue o modelo Single Cycle, onde cada instrução é executada em um único ciclo de clock.

---

### PC Counter

Responsável por:

* armazenar o endereço da instrução atual
* calcular PC + 4
* realizar desvios e saltos

---

### Instruction Memory

Responsável por:

* armazenar o programa
* fornecer a instrução correspondente ao PC

As instruções são carregadas utilizando:

```verilog
$readmemh("program.mem", memory);
```

---

### Control Unit

Gera os sinais de controle com base no opcode da instrução.

Sinais implementados:

* RegWrite
* MemRead
* MemWrite
* MemToReg
* ALUSrc
* Branch
* Jump
* ALUOp

---

### Register File

Banco de 32 registradores de 32 bits.

Operações:

* leitura de rs1
* leitura de rs2
* escrita em rd

---

### Immediate Generator

Responsável por gerar os imediatos dos formatos:

* I-Type
* S-Type
* B-Type
* J-Type
* U-Type

Seguindo a seguinte ditribuição:

<img width="695" height="168" alt="image" src="https://github.com/user-attachments/assets/7b887a4b-c07c-4e9e-a083-575d9b259b3c" />


---

### ALU

Executa operações:

* ADD
* SUB
* AND
* OR
* XOR
* SLT

---

### Data Memory

Responsável pelas instruções:

* LW
* SW

---

# Programa de Teste RV32I

### Valores utilizados:
* A = 33
* B = 31 
* C = 116
* MEM_ADDR = 116

--- 
### Código Assembly

```assembly
addi x1, x0, 33   # A
addi x2, x0, 31   # B

add  x3, x1, x2   # A + B 
sub  x4, x1, x2   # A - B

and  x5, x1, x2   # A and B   
or   x6, x1, x2   # A or B
xor  x7, x1, x2   # A xor B

slt  x8, x2, x1   # 1 se B < A

sw   x3, 116(x0)    # armazena x3 na memória 
lw   x9,116(x0)    # carrega valor salvo e x9 

beq  x9, x3, LABEL   # testa Branch
addi x10, x0, 0     # Indica erro caso obranch não ocorra

LABEL:
addi x10, x0, 1     # indica sucesso no Branch

jal  x11, END       # testa Jump
addi x12, x0, 99    # esta intrução deve ser pulada

END:
addi x13, x0, 116   # valor final individualizado
```

---

### Arquivo program.mem

```text
02100093
01F00113
002081B3
40208233
0020F2B3
0020E333
0020C3B3
00112433
06302A23
07402483
00348463
00000513
00100513
008005EF
06300613
07400693
```

---

# Resultados Esperados

| Registrador | Valor Esperado |
| ----------- | -------------- |
| x1          | 33             |
| x2          | 31             |
| x3          | 64             |
| x4          | 2              |
| x5          | 1              |
| x6          | 63             |
| x7          | 62             |
| x8          | 1              |
| x9          | 43             |
| x10         | 17             |
| x11         | 1              |
| x12         | 64             |
| x13         | 116            |

---


## Simulação 

### Intruções + calculo da ALU:

<img width="1336" height="288" alt="image" src="https://github.com/user-attachments/assets/54cf24c9-5402-4a7f-82c7-01c862c7519c" />


Na imagem é possivel ver o sinal RD contendo o a instrução, os valores de entrada da ALU (A e B) e a respost da ALU com o resultado de cada umas das intruções. Demosntrando que a intrução está sendo lida e executada devidamente , comresultador esperados como listados acima.

----
### Memória de Registradores no decorrer da simulação:

<img width="947" height="310" alt="image" src="https://github.com/user-attachments/assets/43b430f4-e98e-4231-8aaa-3186e0b7a024" />


Demonstra que os valores calculados estão sendo armazendos nos registrardores devidamente.

------

### Memória de Dados

<img width="779" height="159" alt="image" src="https://github.com/user-attachments/assets/c778c7bb-382a-4978-bdfa-8556f17b2757" />


Na imagem é possivel ver que a partir da conclusão da instrução 06302A23 (sw x3, 116(x0)), que seria uma operão de STORE, é posisvel ler na memória de dados o valor 64, que representa o valor armazenado por esta operação. 


---

# Conclusão

O projeto implementa um processador RV32I Single Cycle funcional em Verilog HDL. 

A arquitetura foi validada através de:

* execução de instruções aritméticas
* operações lógicas
* acesso à memória
* desvios condicionais
* instruções de salto
* análise por waveform
* verificação automática dos registradores

Os resultados obtidos a partir da análise dos sinais permitem comprovar que as estruturas de memória de registradores, memória de dados, operações da ALU, leitura e organização dos sinais para execução das instruções se mantiveram corretas e apresentaram comportamento conforme o esperado, confirmando o funcionamento adequado do datapath e da unidade de controle do processador.
