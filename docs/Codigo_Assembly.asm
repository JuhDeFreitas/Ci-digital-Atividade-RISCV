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