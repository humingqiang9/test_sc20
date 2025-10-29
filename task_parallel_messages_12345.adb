with Ada.Text_IO; use Ada.Text_IO;
with Ada.Task_Identification; use Ada.Task_Identification;

procedure Task_Parallel_Messages is

   task type Message_Task;
   
   task body Message_Task is
      Task_Id : Task_Identification.Task_Id := Current_Task;
      Task_Number : Integer;
   begin
      Task_Number := Integer(Task_Identification.Id(Task_Id) mod 1000);
      for I in 1..5 loop
         Put_Line("Task " & Integer'Image(Task_Number) & " - Message " & Integer'Image(I));
         delay 0.1; -- 短暂延迟以展示并行性
      end loop;
   end Message_Task;

   -- 创建多个任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   Put_Line("Starting parallel tasks...");
   
   -- 主任务等待其他任务完成
   null; -- 任务会自动等待完成
   
   Put_Line("All tasks completed.");
end Task_Parallel_Messages;