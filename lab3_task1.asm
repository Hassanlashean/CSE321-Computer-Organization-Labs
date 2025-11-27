.data
ask:     .asciiz "Enter n: "
result:  .asciiz "Fibonacci = "
newline: .asciiz "\n"

.text
.globl main
main:
    # ---- Prompt user ----
    li $v0, 4
    la $a0, ask
    syscall

    # ---- Read integer n ----
    li $v0, 5
    syscall
    move $a0, $v0      # pass n as argument

    # ---- Call fibonacci function ----
    jal fibonacci
    move $t0, $v0      # result returned in $v0

    # ---- Print message ----
    li $v0, 4
    la $a0, result
    syscall

    # ---- Print fibonacci result ----
    li $v0, 1
    move $a0, $t0
    syscall

    # New line
    li $v0, 4
    la $a0, newline
    syscall

    # ---- Exit ----
    li $v0, 10
    syscall


###############################################################
#  FUNCTION: fibonacci(n)
#  Input : $a0 = n
#  Return: $v0 = fib(n)
###############################################################
fibonacci:
    # Save return address & argument
    addi $sp, $sp, -8
    sw $ra, 4($sp)
    sw $a0, 0($sp)

    # Base cases: if n <= 1 -> return n
    ble $a0, 1, base_case

    # fib(n-1)
    addi $a0, $a0, -1
    jal fibonacci
    move $t1, $v0       # store fib(n-1)

    # fib(n-2)
    lw $a0, 0($sp)
    addi $a0, $a0, -2
    jal fibonacci

    # v0 = fib(n-1) + fib(n-2)
    add $v0, $v0, $t1
    j end_fib

base_case:
    move $v0, $a0       # return n

end_fib:
    # Restore stack
    lw $a0, 0($sp)
    lw $ra, 4($sp)
    addi $sp, $sp, 8
    jr $ra
