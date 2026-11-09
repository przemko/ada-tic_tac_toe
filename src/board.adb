with Ada.Text_IO; use Ada.Text_IO;

with Global; use Global;

package body Board is

   procedure Check_State is

      procedure Computer_Win is
      begin
         Put_Line ("I WIN, TURKEY!!");
         raise End_Of_Game;
      end Computer_Win;

      procedure Player_Win is
      begin
         Put_Line ("YOU BEAT ME!! GOOD GAME");
         raise End_Of_Game;
      end Player_Win;

      procedure Draw is
      begin
         Put_Line ("IT'S A DRAW.");
         raise End_Of_Game;
      end Draw;

   begin
      for I of IND147  loop
         if S (I) = S (I + 1) and then S (I) = S (I + 2) then
            if S (I) = -1 then
               Computer_Win;
            elsif S (I) = 1 then
               Player_Win;
            end if;
         end if;
      end loop;
      for I in 1 .. 3 loop
         if S (I) = S (I + 3) and then S (I) = S (I + 6) then
            if S (I) = -1 then
               Computer_Win;
            elsif S (I) = 1 then
               Player_Win;
            end if;
         end if;
      end loop;
      if (for all I in 1 .. 9 => S (I) /= 0) then
         Draw;
      end if;
      if S (5) = G and then
         ((S (1) = G and then S (9) = G) or else
            (S (3) = G and then S (7) = G))
      then
         if G = -1 then
            Computer_Win;
         else
            Player_Win;
         end if;
      end if;
   end Check_State;

   procedure Print_Board is
   begin
      for I in 1 .. 9 loop
         Put (" ");
         if S (I) = -1 then
            Put (ASCII.ESC & "[31;1m" & Q & ASCII.ESC & "[39;49;0m ");
         elsif S (I) = 0 then
            Put (Character'Val (Character'Pos ('0') + I) & " ");
         else
            Put (ASCII.ESC & "[32;1m" & P & ASCII.ESC & "[39;49;0m ");
         end if;
         if I = 3 or else I = 6 then
            New_Line;
            Put_Line ("---+---+---");
         elsif I /= 9 then
            Put ("|");
         end if;
      end loop;
      New_Line (2);
      Check_State;
   end Print_Board;

end Board;
