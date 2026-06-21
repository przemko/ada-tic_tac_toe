with Ada.Text_IO; use Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;
with Ada.Real_Time; use Ada.Real_Time;

with Global; use Global;
with Board; use Board;

package body Full_Search is

   subtype Coin is Integer range 0 .. 1;
   package Coin_Random is new Ada.Numerics.Discrete_Random (Coin);
   use Coin_Random;
   Gen : Generator;

   function HEADS_OR_TAILS return Boolean is
   begin
      return Random (Gen) = 0;
   end HEADS_OR_TAILS;
   procedure TAKE (N : Integer) is
   begin
      S (N) := -1;
      New_Line;
      Put_Line ("THE COMPUTER MOVES TO " & N'Image & ":");
      New_Line;
   end TAKE;

   procedure STATUS (F : out Boolean; E : out Integer) is
   begin
      if (S (1) = -1 and then S (2) = -1 and then S (3) = -1) or else
         (S (4) = -1 and then S (5) = -1 and then S (6) = -1) or else
         (S (7) = -1 and then S (8) = -1 and then S (9) = -1) or else
         (S (1) = -1 and then S (4) = -1 and then S (7) = -1) or else
         (S (2) = -1 and then S (5) = -1 and then S (8) = -1) or else
         (S (3) = -1 and then S (6) = -1 and then S (9) = -1) or else
         (S (1) = -1 and then S (5) = -1 and then S (9) = -1) or else
         (S (3) = -1 and then S (5) = -1 and then S (7) = -1)
      then
            E := +1;
            F := True;
      elsif (S (1) = 1 and then S (2) = 1 and then S (3) = 1) or else
         (S (4) = 1 and then S (5) = 1 and then S (6) = 1) or else
         (S (7) = 1 and then S (8) = 1 and then S (9) = 1) or else
         (S (1) = 1 and then S (4) = 1 and then S (7) = 1) or else
         (S (2) = 1 and then S (5) = 1 and then S (8) = 1) or else
         (S (3) = 1 and then S (6) = 1 and then S (9) = 1) or else
         (S (1) = 1 and then S (5) = 1 and then S (9) = 1) or else
         (S (3) = 1 and then S (5) = 1 and then S (7) = 1)
      then
            E := -1;
            F := True;
      elsif (for all I in 1 .. 9 => S (I) /= 0) then
         E := 0;
         F := True;
      else
         E := 0;
         F := False;
      end if;
   end STATUS;
   procedure Computer_Move is

      Nodes : Natural;

      procedure MAX_MIN (M : out Integer; E : out Integer);

      procedure MIN_MAX (M : out Integer; E : out Integer) is
         BEST : Integer;
         MIN : Integer := Integer'Last;
         J1, E1 : Integer;
         F : Boolean;
      begin
         Nodes := Nodes + 1;
         for I in 1 .. 9 loop
            if S (I) = 0 then
               S (I) := 1;
               STATUS (F, E1);
               if F then
                  if E1 < MIN then
                     MIN := E1;
                     BEST := I;
                  elsif E1 = MIN and then HEADS_OR_TAILS then
                     BEST := I;
                  end if;
               else
                  MAX_MIN (J1, E1);
                  if E1 < MIN then
                     MIN := E1;
                     BEST := I;
                  elsif E1 = MIN and then HEADS_OR_TAILS then
                     BEST := I;
                  end if;
               end if;
               S (I) := 0;
            end if;
         end loop;
         M := BEST;
         E := MIN;
      end MIN_MAX;

      procedure MAX_MIN (M : out Integer; E : out Integer) is
         BEST : Integer;
         MAX : Integer := Integer'First;
         J1, E1 : Integer;
         F : Boolean;
      begin
         Nodes := Nodes + 1;
         for I in 1 .. 9 loop
            if S (I) = 0 then
               S (I) := -1;
               STATUS (F, E1);
               if F then
                  if E1 > MAX then
                     MAX := E1;
                     BEST := I;
                  elsif E1 = MAX and then HEADS_OR_TAILS then
                     BEST := I;
                  end if;
               else
                  MIN_MAX (J1, E1);
                  if E1 > MAX then
                     MAX := E1;
                     BEST := I;
                  elsif E1 = MAX and then HEADS_OR_TAILS then
                     BEST := I;
                  end if;
               end if;
               S (I) := 0;
            end if;
         end loop;
         M := BEST;
         E := MAX;
      end MAX_MIN;

      M : Integer;
      E : Integer;
      Start_Time, Stop_Time : Time;
      Elapsed_Time          : Time_Span;
      ET, Speed                 : Float;

   begin
      Nodes := 0;
      Reset (Gen);
      Start_Time := Clock;
      MAX_MIN (M, E);
      Stop_Time := Clock;
      Elapsed_Time := Stop_Time - Start_Time;
      ET := Float (To_Duration (Elapsed_Time));
      Ada.Text_IO.Put ("MAX_MIN STRATEGY:" & Nodes'Image & " NODES");
      if ET > 0.0 then
         Speed := Float (Nodes) / ET;
         Ada.Text_IO.Put (",");
         Ada.Integer_Text_IO.Put (Integer (Speed));
         Ada.Text_IO.Put_Line (" NODES PER SECOND");
      else
         Ada.Text_IO.New_Line;
      end if;
      TAKE (M);
      G := -1;
      Print_Board;
      Counter := Counter + 1;
   end Computer_Move;

end Full_Search;