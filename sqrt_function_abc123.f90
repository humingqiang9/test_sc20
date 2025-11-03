! Fortran function to calculate the square root of a number
real function calculate_sqrt(x)
    implicit none
    real, intent(in) :: x
    
    ! Check if the input is negative
    if (x < 0.0) then
        print *, 'Error: Cannot calculate square root of negative number'
        calculate_sqrt = -1.0  ! Return an error value
        return
    end if
    
    ! Calculate the square root using intrinsic sqrt function
    calculate_sqrt = sqrt(x)
end function calculate_sqrt

! Example program to demonstrate the function
program test_sqrt
    implicit none
    real :: input_val, result
    
    ! Test the function
    input_val = 16.0
    result = calculate_sqrt(input_val)
    
    print *, 'Square root of', input_val, 'is', result
    
    ! Test with another value
    input_val = 25.0
    result = calculate_sqrt(input_val)
    
    print *, 'Square root of', input_val, 'is', result
end program test_sqrt