with Ada.Text_IO; use Ada.Text_IO;
with Ada.Characters.Handling; use Ada.Characters.Handling;

with Global; use Global;
with Dialog; use Dialog;
with Full_Search; use Full_Search;
--  with Engine; use Engine;
with Board; use Board;

procedure Tic_Tac_Toe is
   C : Character;
begin
   New_Line (2);
   Put (ASCII.ESC & "[7m");
   Put_Line ("                    TIC-TAC-TOE                     ");
   Put_Line ("           (C) PRZEMYSLAW KOBYLANSKI 2024           ");
   Put (ASCII.ESC & "[27m");
   New_Line;
   Put_Line ("YOU WILL " & ASCII.ESC & "[31mNEVER" & ASCII.ESC &
            "[0m WIN AGAINST ME... BUT YOU CAN " & ASCII.ESC &
            "[32mTRY" & ASCII.ESC & "[0m!");
   New_Line;
   Put_Line ("X PLAYS FIRST.");
   New_Line (2);
   loop
      Put ("DO YOU WANT 'X' OR 'O'? ");
      Get (C);
      New_Line;
      C := To_Upper (C);
      exit when C = 'X' or else C = 'O';
   end loop;
   P := (if C = 'O' then 'O' else 'X');
   Q := (if C = 'O' then 'X' else 'O');
   begin
      if C = 'X' then
         Print_Board;
         Player_Move;
      end if;
      loop
         Computer_Move;
         Player_Move;
      end loop;
   exception
      when End_Of_Game =>
         Put_Line ("THANKS FOR THE GAME!");
   end;
end Tic_Tac_Toe;
