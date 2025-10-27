with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Float_Text_IO;
with Ada.Calendar;
with Ada.Delay;

procedure Parallel_Tasks is
   task type Worker_Task is
      entry Start(Id : in Integer);
   end Worker_Task;

   task body Worker_Task is
      My_Id : Integer;
      Start_Time : Ada.Calendar.Time;
      Elapsed_Time : Duration;
   begin
      accept Start(Id : in Integer) do
         My_Id := Id;
      end Start;

      Start_Time := Ada.Calendar.Time;
      
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & Integer'Image(My_Id) & " - Message " & Integer'Image(I));
         Ada.Delay.Delay_For(Ada.Duration(My_Id * 0.2)); -- Different delays for each task
      end loop;
      
      Elapsed_Time := Ada.Calendar.Clock - Start_Time;
      Ada.Text_IO.Put_Line("Task " & Integer'Image(My_Id) & " completed after" & 
                           Duration'Image(Elapsed_Time) & " seconds");
   end Worker_Task;

   Task_1 : Worker_Task;
   Task_2 : Worker_Task;
   Task_3 : Worker_Task;
   
begin
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   Task_1.Start(1);
   Task_2.Start(2);
   Task_3.Start(3);
   
   Ada.Text_IO.Put_Line("All tasks started. Waiting for completion...");
   
   -- Keep main task alive long enough for worker tasks to complete
   Ada.Delay.Delay_For(5.0);
   
   Ada.Text_IO.Put_Line("Main procedure completed.");
end Parallel_Tasks;