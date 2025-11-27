.data
name_msg:      .asciiz "Name: Your Name\n"
id_msg:        .asciiz "ID: Your ID\n"
course_msg:    .asciiz "Course: CSE321-Computer-Organization\n"

.text
main:

    # Print Name
    li $v0, 4          # syscall: print string
    la $a0, name_msg
    syscall

    # Print ID
    li $v0, 4
    la $a0, id_msg
    syscall

    # Print Course
    li $v0, 4
    la $a0, course_msg
    syscall

    # Exit program
    li $v0, 10
    syscall
