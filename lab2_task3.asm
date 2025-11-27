.data
prompt:    .asciiz "Enter your choice (1-5): "
case1msg:  .asciiz "الحالة 1: اخترت الخيار رقم 1\n"
case2msg:  .asciiz "الحالة 2: اخترت الخيار رقم 2\n"
case3msg:  .asciiz "الحالة 3: اخترت الخيار رقم 3\n"
case4msg:  .asciiz "الحالة 4: اخترت الخيار رقم 4\n"
case5msg:  .asciiz "الحالة 5: اخترت الخيار رقم 5\n"
defaultmsg:.asciiz "خيار غير صالح\n"

.text
.globl main
main:
    # print prompt
    li $v0, 4
    la $a0, prompt
    syscall

    # read integer (choice)
    li $v0, 5
    syscall
    move $t0, $v0          # t0 = choice

    # prepare index = choice - 1
    addi $t1, $t0, -1      # t1 = index

    # range check: if index < 0 or index > 4 -> default
    blt $t1, $zero, do_default
    li $t2, 4
    bgt $t1, $t2, do_default

    # jump table dispatch
    la $t3, jumptable      # base of table
    sll $t4, $t1, 2        # offset = index * 4
    addu $t5, $t3, $t4
    lw $t6, 0($t5)         # load address
    jr $t6                 # jump to handler

# ---- handlers ----
case1:
    li $v0, 4
    la $a0, case1msg
    syscall
    j done

case2:
    li $v0, 4
    la $a0, case2msg
    syscall
    j done

case3:
    li $v0, 4
    la $a0, case3msg
    syscall
    j done

case4:
    li $v0, 4
    la $a0, case4msg
    syscall
    j done

case5:
    li $v0, 4
    la $a0, case5msg
    syscall
    j done

do_default:
    li $v0, 4
    la $a0, defaultmsg
    syscall

done:
    li $v0, 10
    syscall

# ---- jump table (addresses) ----
.align 2
jumptable:
    .word case1
    .word case2
    .word case3
    .word case4
    .word case5
