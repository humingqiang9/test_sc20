with Ada.Text_IO;
with Ada.Task_Identification;

procedure parallel_task_example_12345 is

   task type Printer_Task;
   task body Printer_Task is
      My_Id : Ada.Task_Identification.Task_Id;
   begin
      My_Id := Ada.Task_Identification.Current_Task;
      for I in 1..5 loop
         Ada.Text_IO.Put_Line("Task " & 
           Ada.Task_Identification.Image(My_Id) & 
           " printing message " & Integer'Image(I));
         delay 0.1; -- 稍微延迟以展示并行性
      end loop;
   end Printer_Task;

   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Ada.Text_IO.Put_Line("Starting parallel tasks...");
   
   -- 主任务等待所有子任务完成
   null; -- 实际上任务会自动运行
end parallel_task_example_12345;