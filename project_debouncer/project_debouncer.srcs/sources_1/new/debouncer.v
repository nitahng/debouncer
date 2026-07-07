
//////////////////////////////////////////////////////////////////////////////////
// Debouncer
// With a debouncer delay of 10ms or 0.01 s
// Author: Anita Huang
// June 11th 2026
//////////////////////////////////////////////////////////////////////////////////

module debouncer(input button,
                 input clk, 
                 output reg signal);
    
  parameter freq_clk = 10_000_000;   // time for 1 cycle = (1 / freq_clk) = 10ns
  parameter delay_secs = 0.01;

  parameter cycles_delay =  5_000_000;   // delay_secs / (1 / freq_clk)
  reg [31:0] cycle_counter;
  
  reg sync_input_1;
  reg sync_input_2;
  
  //Syncronize Button Input
  always @(posedge clk)
   begin 
    sync_input_1 <= button;
    sync_input_2 <= sync_input_1;
   end
   
  always @(posedge clk)
    begin
     if (sync_input_2 != signal)
        if (cycle_counter == cycles_delay - 1 )
        
         begin 
            cycle_counter <= 32'd0;
            signal <= sync_input_2;
         end
         
        else 
            cycle_counter <= cycle_counter + 1;
            
     else if (sync_input_2 == signal && cycle_counter != cycles_delay)
        cycle_counter <= 32'd0;
        
    end 
    
endmodule
