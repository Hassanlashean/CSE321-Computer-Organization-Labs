.data
ask:     .asciiz "Enter n: "
msg:     .asciiz "Fibonacci = "
newline: .asciiz "\n"

.text
.globl main
main:
    # ---- Ask for n ----
    li $v0, 4
    la $a0, ask
    syscall

    # ---- Read n ----
    li $v0, 5
    syscall
    move $a0, $v0     # pass n as argument

    # ---- Call recursive fibonacci ----
    jal fibonacci
    move $t0, $v0     # save returned value

    # ---- Print message ----
    li $v0, 4
    la $a0, msg
    syscall

    # ---- Print result ----
    li $v0, 1
    move $a0, $t0
    syscall

    # Newline
    li $v0, 4
    la $a0, newline
    syscall

    # Exit
    li $v0, 10
    syscall


#######################################################
#  Recursive Function: fibonacci(n)
#  Input : $a0 = n
#  Output: $v0 = fib(n)
#######################################################
fibonacci:
    # save ra and argument
    addi $sp, $sp, -8
    sw $ra, 4($sp)
    sw $a0, 0($sp)

    # base case: fib(0) = 0, fib(1) = 1
    ble $a0, 1, base

    # compute fib(n-1)
    addi $a0, $a0, -1
    jal fibonacci
    move $t1, $v0        # save fib(n-1)

    # compute fib(n-2)
    lw $a0, 0($sp)
    addi $a0, $a0, -2
    jal fibonacci

    # result = fib(n-1) + fib(n-2)
    add $v0, $v0, $t1
    j end_fib

base:
    move $v0, $a0

end_fib:
    lw $a0, 0($sp)
    lw $ra, 4($sp)
    addi $sp, $sp, 8
    jr $ra
