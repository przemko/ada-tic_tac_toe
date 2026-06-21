package Global is

   End_Of_Game : exception;
   S : array (1 .. 9) of Integer := (others => 0);
   IND147 : constant array (1 .. 3) of Integer := (1, 4, 7);
   P, Q : Character;
   G : Integer := 1;
   Counter : Positive := 1;

end Global;