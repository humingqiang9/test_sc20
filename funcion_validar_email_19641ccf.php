<?php

/**
 * Valida un correo electrónico
 * 
 * @param string $email El correo a validar
 * @return bool True si el correo es válido, false en caso contrario
 */
function validarEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL) !== false;
}

// Ejemplos de uso
// echo validarEmail("test@example.com") ? "Válido" : "Inválido";

?>
