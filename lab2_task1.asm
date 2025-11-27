.data
msg1:   .asciiz "Enter number 1: "
msg2:   .asciiz "Enter number 2: "
msg3:   .asciiz "Enter number 3: "
msg4:   .asciiz "Enter number 4: "
result: .asciiz "\nThe average is: "

.text
main:

    #### Read number 1 ####
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    move $t0, $v0       # store num1

    #### Read number 2 ####
    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 5
    syscall
    move $t1, $v0       # store num2

    #### Read number 3 ####
    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 5
    syscall
    move $t2, $v0       # store num3

    #### Read number 4 ####
    li $v0, 4
    la $a0, msg4
    syscall

    li $v0, 5
    syscall
    move $t3, $v0       # store num4


    #### Calculate sum = t0 + t1 + t2 + t3 ####
    add $t4, $t0, $t1
    add $t4, $t4, $t2
    add $t4, $t4, $t3   # t4 = sum

    #### Calculate average = sum / 4 ####
    li $t5, 4
    div $t4, $t5
    mflo $t6            # t6 = average


    #### Print result message ####
    li $v0, 4
    la $a0, result
    syscall

    #### Print average ####
    li $v0, 1
    move $a0, $t6
    syscall

    #### Exit ####
    li $v0, 10
    syscall
