.data
ask:     .asciiz "Enter n: "
msg:     .asciiz "Fibonacci = "
newline: .asciiz "\n"

.text
.globl main
main:
    # ---- Prompt user ----
    li $v0, 4
    la $a0, ask
    syscall

    # ---- Read n ----
    li $v0, 5
    syscall
    move $a0, $v0     # pass n in $a0

    # ---- Call recursive fibonacci ----
    jal fibonacci
    move $t0, $v0     # save returned value in t0 for printing

    # ---- Print result ----
    li $v0, 4
    la $a0, msg
    syscall

    li $v0, 1
    move $a0, $t0
    syscall

    # newline
    li $v0, 4
    la $a0, newline
    syscall

    # exit
    li $v0, 10
    syscall


#######################################################
#  Recursive Function: fibonacci(n)
#  Input : $a0 = n
#  Output: $v0 = fib(n)
#  Proper prologue/epilogue saving:
#    save $ra (because we call jal inside), save $s0 (callee-saved),
#    and save original $a0 (we need original n for second recursive call)
#######################################################
fibonacci:
    # --- prologue: allocate stack and save registers ---
    addi $sp, $sp, -12    # make space: 3 words
    sw   $ra, 8($sp)      # save return address
    sw   $s0, 4($sp)      # save callee-saved register s0
    sw   $a0, 0($sp)      # save original argument n

    # base case: if n <= 1 return n
    ble  $a0, 1, fib_base

    # compute fib(n-1)
    addi $a0, $a0, -1
    jal  fibonacci
    move $s0, $v0        # save fib(n-1) in callee-saved $s0

    # compute fib(n-2)
    lw   $a0, 0($sp)     # restore original n into $a0
    addi $a0, $a0, -2
    jal  fibonacci
    # now $v0 = fib(n-2)

    # result = fib(n-1) + fib(n-2)
    add  $v0, $v0, $s0
    j    fib_end

fib_base:
    # return n (which is in $a0)
    move $v0, $a0

fib_end:
    # --- epilogue: restore saved registers and return ---
    lw   $a0, 0($sp)     # restore original $a0 (not strictly needed by caller, but tidy)
    lw   $s0, 4($sp)     # restore $s0
    lw   $ra, 8($sp)     # restore $ra
    addi $sp, $sp, 12
    jr   $ra
