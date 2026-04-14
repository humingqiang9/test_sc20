generic
   type Element_Type is private;
   type Index_Type is range <>;
   Default_Element : in Element_Type;
package Generic_List is

   type List is tagged private;

   procedure Append (L : in out List; E : in Element_Type);
   procedure Prepend (L : in out List; E : in Element_Type);
   function Get (L : in List; Index : in Index_Type) return Element_Type;
   procedure Set (L : in out List; Index : in Index_Type; E : in Element_Type);
   function Length (L : in List) return Natural;
   procedure Clear (L : in out List);
   function Is_Empty (L : in List) return Boolean;

private
   Max_Size : constant := 1000;
   subtype Valid_Index is Index_Type range Index_Type'First .. Index_Type'First + Max_Size - 1;
   
   type Array_Type is array (Valid_Index) of Element_Type;
   
   type List is tagged record
      Data    : Array_Type := (others => Default_Element);
      Count   : Natural := 0;
   end record;

end Generic_List;

package body Generic_List is

   procedure Append (L : in out List; E : in Element_Type) is
   begin
      if L.Count < Max_Size then
         declare
            Idx : Valid_Index := Index_Type'First + L.Count;
         begin
            L.Data (Idx) := E;
            L.Count := L.Count + 1;
         end;
      end if;
   end Append;

   procedure Prepend (L : in out List; E : in Element_Type) is
   begin
      if L.Count < Max_Size then
         for I in reverse 1 .. L.Count loop
            declare
               Src : Valid_Index := Index_Type'First + I - 1;
               Dst : Valid_Index := Index_Type'First + I;
            begin
               L.Data (Dst) := L.Data (Src);
            end;
         end loop;
         L.Data (Index_Type'First) := E;
         L.Count := L.Count + 1;
      end if;
   end Prepend;

   function Get (L : in List; Index : in Index_Type) return Element_Type is
      Pos : Valid_Index := Index_Type'First + (Index - Index_Type'First);
   begin
      if Index >= Index_Type'First and then Index < Index_Type'First + L.Count then
         return L.Data (Pos);
      else
         return Default_Element;
      end if;
   end Get;

   procedure Set (L : in out List; Index : in Index_Type; E : in Element_Type) is
      Pos : Valid_Index := Index_Type'First + (Index - Index_Type'First);
   begin
      if Index >= Index_Type'First and then Index < Index_Type'First + L.Count then
         L.Data (Pos) := E;
      end if;
   end Set;

   function Length (L : in List) return Natural is
   begin
      return L.Count;
   end Length;

   procedure Clear (L : in out List) is
   begin
      L.Count := 0;
   end Clear;

   function Is_Empty (L : in List) return Boolean is
   begin
      return L.Count = 0;
   end Is_Empty;

end Generic_List;
