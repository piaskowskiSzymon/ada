with Ada.Text_IO;                            use Ada.Text_IO;
with Ada.Long_Float_Text_IO;                 use Ada.Long_Float_Text_IO;
with Ada.Integer_Text_IO;                    use Ada.Integer_Text_IO;
with Ada.Numerics.Long_Elementary_Functions;
use Ada.Numerics.Long_Elementary_Functions;

procedure Zadanie2 is
   type FuncType is access function (X : Long_Float) return Long_Float;

   function FindZero
     (f : FuncType; a, b : Long_Float; Eps : Long_Float) return Long_Float
   is
      lo  : Long_Float := a;
      hi  : Long_Float := b;
      mid : Long_Float;
   begin
      while (hi - lo) > 2.0 * Eps loop
         mid := (lo + hi) / 2.0;
         exit when mid = lo or else mid = hi;
         if f (lo) * f (mid) <= 0.0 then
            hi := mid;
         else
            lo := mid;
         end if;
      end loop;
      return (lo + hi) / 2.0;
   end FindZero;

   function Square1 (x : Long_Float) return Long_Float is
   begin
      return (x - 1.0) * (x + 2.0);
   end Square1;
   function Cosinus (x : Long_Float) return Long_Float is
   begin
      return Cos (X / 2.0);
   end Cosinus;

   choice : Integer;
   f      : FuncType;
   a      : Long_Float;
   b      : Long_Float;
   Eps    : Long_Float;
   x      : Long_Float;
   k      : Integer;
begin
   Put_Line ("Choose function: ");
   Put_Line ("1 - (x-1)(x+2), 2 - cos(x/2)");
   Get (choice);
   if choice = 1 then
      f := Square1'Access;
   elsif choice = 2 then
      f := Cosinus'Access;
   else
      Put_Line ("Error - Bad function");
      return;
   end if;

   Put ("a =");
   Get (a);
   Put ("b =");
   Get (b);
   Put ("k =");
   Get (k);

   if a >= b then
      Put_Line ("Error - a must be less than b");
   elsif k < 1 then
      Put_Line ("Error - k must be positive");
   elsif f (a) * f (b) >= 0.0 then
      Put_Line ("Error - f(a) * f(b) must be negative");
   else
      Eps := 10.0 ** (-k);
      x := FindZero (f, a, b, Eps);
      Put_Line ("x = " & Long_Float'Image (x));
   end if;

end Zadanie2;
