.data
ask_n:      .asciiz "Enter number of integers (n): "
prompt:     .asciiz "Enter integer: "
no_input:   .asciiz "No numbers to average (n = 0).\n"
res_msg:    .asciiz "\nAverage (integer) = "

.text
.globl main
main:
    # --- ask for n ---
    li $v0, 4
    la $a0, ask_n
    syscall

    li $v0, 5        # read int
    syscall
    move $t1, $v0    # t1 = n

    # check n == 0
    beq $t1, $zero, n_is_zero

    # initialize
    li $t0, 0        # t0 = index = 0
    li $t3, 0        # t3 = sum

read_loop:
    # prompt
    li $v0, 4
    la $a0, prompt
    syscall

    # read integer
    li $v0, 5
    syscall
    add $t3, $t3, $v0    # sum += read value

    addi $t0, $t0, 1     # index++
    blt $t0, $t1, read_loop

    # compute average = sum / n
    move $a0, $t3        # / operator uses div rs, rt  -> rs/rt
    move $a1, $t1
    div $a0, $a1
    mflo $t2             # t2 = average (quotient)

    # print result message
    li $v0, 4
    la $a0, res_msg
    syscall

    # print integer average
    li $v0, 1
    move $a0, $t2
    syscall

    # newline for neatness
    li $v0, 4
    la $a0, no_input     # reuse a string that contains newline; (it has newline)
    syscall

    # exit
    li $v0, 10
    syscall

n_is_zero:
    # print message for n = 0 and exit
    li $v0, 4
    la $a0, no_input
    syscall

    li $v0, 10
    syscall
