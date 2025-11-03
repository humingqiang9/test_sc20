package body Math_Pkg is
   
   function Add (A, B : Float) return Float is
   begin
      return A + B;
   end Add;
   
   function Subtract (A, B : Float) return Float is
   begin
      return A - B;
   end Subtract;
   
   function Multiply (A, B : Float) return Float is
   begin
      return A * B;
   end Multiply;
   
   function Divide (A, B : Float) return Float is
   begin
      if B = 0.0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power (Base, Exponent : Float) return Float is
   begin
      -- Using the natural exponent (integer part only) for Ada compatibility
      -- For a more complete implementation, we would use the math library
      if Exponent = Float(Integer(Exponent)) then
         return Base ** Integer(Exponent);
      else
         -- For non-integer exponents, we'll use a simple approximation
         -- A full implementation would use the math library
         if Base <= 0.0 then
            raise Constraint_Error with "Base must be positive for non-integer exponents";
         end if;
         -- This is a simplified implementation using logarithms (conceptually)
         -- In a real implementation, we'd use the math library
         declare
            Result : Float := 1.0;
            Abs_Exponent : Float := abs Exponent;
            Int_Part : Integer := Integer(Abs_Exponent);
            Frac_Part : Float := Abs_Exponent - Float(Int_Part);
            Sign : Float := 1.0;
         begin
            if Exponent < 0.0 then
               Sign := -1.0;
            end if;
            
            -- Calculate integer part
            for I in 1..Int_Part loop
               Result := Result * Base;
            end loop;
            
            -- For fractional part, use a simple approximation
            if Frac_Part > 0.0 then
               -- This is a simplified approximation
               Result := Result * (1.0 + Frac_Part * (Base - 1.0));
            end if;
            
            if Sign < 0.0 then
               Result := 1.0 / Result;
            end if;
            
            return Result;
         end;
      end if;
   end Power;
   
   function Square_Root (Value : Float) return Float is
   begin
      if Value < 0.0 then
         raise Constraint_Error with "Square root of negative number";
      end if;
      -- For square root, we can use the power function we defined
      return Power(Value, 0.5);
   end Square_Root;
   
   function Max (A, B : Float) return Float is
   begin
      if A > B then
         return A;
      else
         return B;
      end if;
   end Max;
   
   function Min (A, B : Float) return Float is
   begin
      if A < B then
         return A;
      else
         return B;
      end if;
   end Min;
   
   function Abs_Val (Value : Float) return Float is
   begin
      if Value < 0.0 then
         return -Value;
      else
         return Value;
      end if;
   end Abs_Val;

end Math_Pkg;