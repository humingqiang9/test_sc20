# Julia function to solve quadratic equations
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    discriminant = b^2 - 4*a*c
    if discriminant > 0
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        root = -b / (2*a)
        return (root, root)
    else
        real_part = -b / (2*a)
        imaginary_part = sqrt(abs(discriminant)) / (2*a)
        return (complex(real_part, imaginary_part), complex(real_part, -imaginary_part))
    end
end
