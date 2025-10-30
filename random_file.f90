program random_file_writer
    implicit none
    character(len=100) :: input_filename, output_filename
    character(len=1000) :: line
    integer :: input_unit, output_unit, iostat, seed_size
    integer, allocatable :: seed(:)
    real :: rand_num

    ! Solicitar el nombre del archivo de entrada
    write(*,*) 'Introduce el nombre del archivo de entrada:'
    read(*,'(A)') input_filename

    ! Abrir archivo de entrada
    open(newunit=input_unit, file=trim(input_filename), status='old', iostat=iostat)
    if (iostat /= 0) then
        write(*,*) 'Error: No se puede abrir el archivo de entrada.'
        stop
    end if

    ! Generar nombre aleatorio para el archivo de salida
    call random_seed(size=seed_size)
    allocate(seed(seed_size))
    call system_clock(count=seed)
    call random_seed(put=seed)
    
    call random_number(rand_num)
    write(output_filename, '(A,I0,A)') 'output_', int(rand_num*1000000), '.txt'

    ! Abrir archivo de salida
    open(newunit=output_unit, file=trim(output_filename), status='replace', iostat=iostat)
    if (iostat /= 0) then
        write(*,*) 'Error: No se puede crear el archivo de salida.'
        close(input_unit)
        stop
    end if

    ! Leer del archivo de entrada y escribir en el archivo de salida
    do
        read(input_unit, '(A)', iostat=iostat) line
        if (iostat /= 0) exit
        write(output_unit, '(A)') trim(line)
    end do

    ! Cerrar archivos
    close(input_unit)
    close(output_unit)

    ! Mostrar nombre del archivo generado
    write(*,*) 'Datos guardados en: ', trim(output_filename)

end program random_file_writer