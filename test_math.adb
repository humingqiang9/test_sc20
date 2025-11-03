with Ada.Text_IO; use Ada.Text_IO;
with Math_Pkg; use Math_Pkg;

procedure Test_Math is
   Result : Float;
begin
   Put_Line("Testing Math_Pkg operations:");
   
   Result := Add(5.0, 3.0);
   Put_Line("5 + 3 = " & Float'Image(Result));
   
   Result := Subtract(10.0, 4.0);
   Put_Line("10 - 4 = " & Float'Image(Result));
   
   Result := Multiply(6.0, 7.0);
   Put_Line("6 * 7 = " & Float'Image(Result));
   
   Result := Divide(15.0, 3.0);
   Put_Line("15 / 3 = " & Float'Image(Result));
   
   Result := Power(2.0, 3.0);
   Put_Line("2 ^ 3 = " & Float'Image(Result));
   
   Result := Square_Root(16.0);
   Put_Line("sqrt(16) = " & Float'Image(Result));
   
   Result := Max(7.5, 3.2);
   Put_Line("max(7.5, 3.2) = " & Float'Image(Result));
   
   Result := Min(7.5, 3.2);
   Put_Line("min(7.5, 3.2) = " & Float'Image(Result));
   
   Result := Abs_Val(-8.5);
   Put_Line("abs(-8.5) = " & Float'Image(Result));
   
   Put_Line("All tests completed successfully!");
end Test_Math;