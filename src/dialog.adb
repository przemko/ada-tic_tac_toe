with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO; use Ada.Integer_Text_IO;
with Global; use Global;
with Board; use Board;

package body Dialog is

   procedure Player_Move is
      M : Integer;
   begin
      New_Line;
      loop
         Put ("WHERE DO YOU MOVE: ");
         Get (M);
         New_Line;
         if M = 0 then
            raise End_Of_Game;
         elsif M < 1 or else M > 9 then
            Put_Line ("ILLEGAL MOVE!");
         elsif S (M) /= 0 then
            Put_Line ("SQUARE OCCUPIED!");
         else
            exit;
         end if;
      end loop;
      S (M) := 1;
      G := 1;
      Print_Board;
      Counter := Counter + 1;
   end Player_Move;

end Dialog;