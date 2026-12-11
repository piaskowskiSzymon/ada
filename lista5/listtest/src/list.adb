with Ada.Text_IO;         use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;

package body List is

   function IsEmpty (l : ListT) return Boolean is
   begin
      return l.first = null;
   end IsEmpty;

   function Length (l : ListT) return Integer is
   begin
      return l.length;
   end Length;

   function Pop (l : in out ListT) return Integer is
      n : NodePtr := l.first;
      e : Integer := n.elem;
   begin
      l.first := n.next;
      if l.first = null then
         l.last := null;
      end if;
      Free (n);
      l.length := l.length - 1;
      return e;
   end Pop;

   procedure Push (l : in out ListT; e : Integer) is
      n : NodePtr := new Node'(elem => e, next => l.first);
   begin
      l.first := n;
      if l.last = null then
         l.last := n;
      end if;
      l.length := l.length + 1;
   end Push;

   procedure Append (l : in out ListT; e : Integer) is
      n : NodePtr := new Node'(elem => e, next => null);
   begin
      if l.last = null then
         l.first := n;
      else
         l.last.next := n;
      end if;
      l.last := n;
      l.length := l.length + 1;
   end Append;

   function Node_At (l : ListT; i : Integer) return NodePtr is
      n : NodePtr := l.first;
   begin
      for j in 2 .. i loop
         n := n.next;
      end loop;
      return n;
   end Node_At;

   function Get (l : ListT; i : Integer) return Integer is
   begin
      return Node_At (l, i).elem;
   end Get;
   procedure Put (l : in out ListT; i : Integer; e : Integer) is
   begin
      Node_At (l, i).elem := e;
   end Put;
   procedure Insert (l : in out ListT; i : Integer; e : Integer) is
      prev : NodePtr;
   begin
      if i = 1 then
         Push (l, e);
      elsif i = l.length + 1 then
         Append (l, e);
      else
         prev := Node_At (l, i - 1);
         prev.next := new Node'(elem => e, next => prev.next);
         l.length := l.length + 1;
      end if;
   end Insert;
   procedure Delete (l : in out ListT; i : Integer) is
      prev  : NodePtr;
      n     : NodePtr;
      dummy : Integer;
   begin
      if i = 1 then
         dummy := Pop (l);
      else
         prev := Node_At (l, i - 1);
         n := prev.next;
         prev.next := n.next;
         if n = l.last then
            l.last := prev;
         end if;
         Free (n);
         l.length := l.length - 1;
      end if;
   end Delete;
   procedure Print (l : ListT) is
      n : NodePtr := l.first;
   begin
      while n /= null loop
         Ada.Integer_Text_IO.Put (n.elem, Width => 0);
         Ada.Text_IO.Put (" ");
         n := n.next;
      end loop;
      Ada.Text_IO.Put ("( ");
      Ada.Integer_Text_IO.Put (l.length, Width => 0);
      Ada.Text_IO.Put_Line (" )");
   end Print;
   procedure Clean (l : in out ListT) is
      n : NodePtr;
   begin
      while l.first /= null loop
         n := l.first;
         l.first := n.next;
         Free (n);
      end loop;
      l.last := null;
      l.length := 0;
   end Clean;

end List;
