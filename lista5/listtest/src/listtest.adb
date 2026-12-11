with Ada.Text_IO; use Ada.Text_IO;
with Ada.Strings; use Ada.Strings;
with List;

procedure Listtest is
   L    : List.ListT;
   Buf  : String (1 .. 100);
   Leng : Natural;

   function Img (X : Integer) return String is
      S : Constant String := Integer'Image (X);
   begin
      if S (S'First) = ' ' then
         return S (S'First + 1 .. S'Last);
      else
         return S;
      end if;
   end Img;

   function Read_Integer (Prompt : String) return Integer is
   begin
      loop
         Put (Prompt);
         Ada.Text_IO.Get_Line (Buf, Leng);
         begin
            return Integer'Value (Buf (1 .. Leng));
         exception
            when Constraint_Error =>
               Put_Line ("Error - Not a number !");
         end;
      end loop;
   end Read_Integer;
   i, e : Integer;
begin
   loop
      Put ("Command: ");
      begin
         Get_Line (Buf, Leng);
      exception
         when End_Error =>
            exit;
      end;

      declare
         Cmd : constant String := Buf (1 .. Leng);
      begin
         if Cmd = "Exit" then
            exit;
         elsif Cmd = "Print" then
            Put ("Result: ");
            List.Print (L);
         elsif Cmd = "Push" then
            e := Read_Integer ("Value: ");
            List.Push (L, e);
            Put_Line ("Result: OK");
         elsif Cmd = "Append" then
            e := Read_Integer ("Value: ");
            List.Append (L, e);
            Put_Line ("Result: OK");
         elsif Cmd = "Pop" then
            if List.IsEmpty (L) then
               Put_Line ("Error - Stack is empty !");
            else
               Put_Line ("Result: " & Img (List.Pop (L)));
            end if;
         elsif Cmd = "Get" then
            i := Read_Integer ("Index: ");
            if i < 1 or i > List.Length (L) then
               Put_Line ("Error - Bad index !");
            else
               Put_Line ("Result: " & Img (List.Get (L, i)));
            end if;
         elsif Cmd = "Put" then
            i := Read_Integer ("Index: ");
            e := Read_Integer ("Value: ");
            if i < 1 or i > List.Length (L) then
               Put_Line ("Error - Bad index !");
            else
               List.Put (L, i, e);
               Put_Line ("Result: OK");
            end if;
         elsif Cmd = "Insert" then
            i := Read_Integer ("Index: ");
            e := Read_Integer ("Value: ");
            if i < 1 or i > List.Length (L) + 1 then
               Put_Line ("Error - Bad index !");
            else 
               List.Insert (L, i, e);
               Put_Line ("Result: OK");
            end if;
         elsif Cmd = "Delete" then
            i := Read_Integer ("Index: ");
            if i < 1 or i > List.Length (L) then
               Put_Line("Error - Bad index !");
            else
               List.Delete (L, i);
               Put_Line ("Result: OK");
            end if;
         elsif Cmd = "Clean" then
            List.Clean (L);
            Put_Line ("Result: OK");
         else
            Put_Line ("Error - Unknown command !");
         end if;
      end;
   end loop;

   List.Clean (L);
end Listtest;

-- gnatmake listtest.adb
-- ./listtest