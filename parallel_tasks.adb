with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;
with Ada.Task_Identification;

procedure Parallel_Tasks is
   package Random_Task is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Task;
   
   Gen: Random_Task.Generator;

   task type Worker_Task;
   
   task body Worker_Task is
      Task_Id: Integer;
   begin
      Task_Id := Integer(Ada.Task_Identification.Identity);
      Reset(Gen);
      delay Duration(Random(Gen) mod 5) / 10.0; -- 随机延迟0-0.5秒
      Put_Line("Task " & Integer'Image(Task_Id) & " is printing a message!");
   end Worker_Task;

   T1: Worker_Task;
   T2: Worker_Task;
   T3: Worker_Task;
   T4: Worker_Task;
   T5: Worker_Task;
   
begin
   Put_Line("Main program waiting for tasks to complete...");
   delay 1.0;
   Put_Line("All tasks completed.");
end Parallel_Tasks;