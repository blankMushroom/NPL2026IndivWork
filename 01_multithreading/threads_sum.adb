with Ada.Text_IO; use Ada.Text_IO;

procedure Threads_Sum is
   protected Total is
      procedure Add (Amount : in Natural);
      function Get return Natural;
   private
      Value : Natural := 0;
   end Total;

   protected body Total is
      procedure Add (Amount : in Natural) is
      begin
         Value := Value + Amount;
      end Add;

      function Get return Natural is
      begin
         return Value;
      end Get;
   end Total;

   task type Worker (First, Last : Positive) is
      entry Wait;
   end Worker;

   task body Worker is
      Partial : Natural := 0;
   begin
      for I in First .. Last loop
         Partial := Partial + I;
      end loop;
      Total.Add (Partial);
      accept Wait;
   end Worker;

   W1 : Worker (1, 250);
   W2 : Worker (251, 500);
   W3 : Worker (501, 750);
   W4 : Worker (751, 1000);
begin
   W1.Wait;
   W2.Wait;
   W3.Wait;
   W4.Wait;
   Put_Line ("Sum from 1 to 1000 =" & Natural'Image (Total.Get));
end Threads_Sum;
