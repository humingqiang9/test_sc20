program main
    implicit none
    real :: numero, resultado
    
    print *, 'Digite um número para calcular a raiz quadrada:'
    read *, numero
    
    if (numero < 0.0) then
        print *, 'Erro: não é possível calcular a raiz quadrada de um número negativo.'
    else
        resultado = sqrt(numero)
        print *, 'A raiz quadrada de', numero, 'é:', resultado
    end if
    
end program main
