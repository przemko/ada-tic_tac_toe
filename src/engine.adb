with Ada.Text_IO; use Ada.Text_IO;
with Global; use Global;
with Board; use Board;

package body Engine is
   function FREE (N : Integer) return Boolean is
      (S (N) = 0);

   function OPP (N : Integer) return Boolean is
      (S (N) = 1);

   procedure TAKE (N : Integer) is
   begin
      S (N) := -1;
      New_Line;
      Put_Line ("THE COMPUTER MOVES TO " & N'Image & ":");
      New_Line;
   end TAKE;

   function DOUBLET (
         V : Integer;
         A, B, C : Integer;
         M : out Integer) return Boolean is
   begin
      if FREE (A) and then S (B) = V and then S (C) = V then
         M := A;
         return True;
      elsif S (A) = V and then FREE (B) and then S (C) = V then
         M := B;
         return True;
      elsif S (A) = V and then S (B) = V and then FREE (C) then
         M := C;
         return True;
      end if;
      return False;
   end DOUBLET;

   procedure MOVE_FROM_QUEUE is
      QUEUE : constant array (1 .. 9) of Integer :=
         (7, 9, 3, 1, 4, 8, 6, 2, 5);
      M : Integer;
   begin
      for M of QUEUE loop
         if FREE (M) then
            TAKE (M);
            exit;
         end if;
      end loop;
   end MOVE_FROM_QUEUE;

   procedure Computer_Move is
      M : Integer;
   begin
      if Counter = 1 then
         TAKE (1);
      elsif Counter = 2 then
         if OPP (1) or else OPP (3) or else OPP (7) or else OPP (9) then
            TAKE (5);
         elsif OPP (2) or else OPP (4) or else OPP (6) or else OPP (8) then
            TAKE (5);
         else
            TAKE (1);
         end if;
      elsif Counter = 3 then
         if FREE (5) then
            TAKE (5);
         else
            MOVE_FROM_QUEUE;
         end if;
      else
         --  czy moge wygrac w jednym ruchu?
         if DOUBLET (-1, 1, 2, 3, M) then
            TAKE (M);
         elsif DOUBLET (-1, 4, 5, 6, M) then
            TAKE (M);
         elsif DOUBLET (-1, 7, 8, 9, M) then
            TAKE (M);
         elsif DOUBLET (-1, 1, 4, 7, M) then
            TAKE (M);
         elsif DOUBLET (-1, 2, 5, 8, M) then
            TAKE (M);
         elsif DOUBLET (-1, 3, 6, 9, M) then
            TAKE (M);
         elsif DOUBLET (-1, 1, 5, 9, M) then
            TAKE (M);
         elsif DOUBLET (-1, 3, 5, 7, M) then
               TAKE (M);
         --  czy musze blokowac?
         elsif DOUBLET (1, 1, 2, 3, M) then
            TAKE (M);
         elsif DOUBLET (1, 4, 5, 6, M) then
            TAKE (M);
         elsif DOUBLET (1, 7, 8, 9, M) then
            TAKE (M);
         elsif DOUBLET (1, 1, 4, 7, M) then
            TAKE (M);
         elsif DOUBLET (1, 2, 5, 8, M) then
            TAKE (M);
         elsif DOUBLET (1, 3, 6, 9, M) then
            TAKE (M);
         elsif DOUBLET (1, 1, 5, 9, M) then
            TAKE (M);
         elsif DOUBLET (1, 3, 5, 7, M) then
            TAKE (M);
         else
            --  dowolny ruch z kolejki priorytetowej
            MOVE_FROM_QUEUE;
         end if;
      end if;
      G := -1;
      Print_Board;
      Counter := Counter + 1;
   end Computer_Move;

end Engine;