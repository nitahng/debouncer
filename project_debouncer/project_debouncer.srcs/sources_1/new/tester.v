
//////////////////////////////////////////////////////////////////////////////////
// Tester for Debouncer
// 
// Author: Anita Huang
// June 11th
//////////////////////////////////////////////////////////////////////////////////

module tester(input button1,
              input clk,
              output led0,
              output led1,
              output led2,
              output led3);
              
wire [3:0] ledlist;

reg [2:0] state; //always make sure the bit size is enough
wire button_pressed;
reg last_value;
reg pulse;
     
debouncer inst1(.button(button1), .clk(clk), .signal(button_pressed)); 

// Button Press Edge Detection
// Given that last_value is determined after each clock edge...
// And button_pressed is the most recent button data
// Generate ONE PULSE that lasts for 1 clock cycle if button pressed

always @(posedge clk)
    begin
     last_value <= button_pressed;
     if (last_value == 0 && button_pressed == 1) 
        pulse <= 1'd1;
     else 
        pulse <= 1'd0;
    end
   
always @(posedge clk)    
    begin
     state <= state == 4 ? 0 : 
              pulse ? state + 1:
              state;     
    end            
      
assign ledlist [0] = (state == 0);      
assign ledlist [1] = (state == 1);      
assign ledlist [2] = (state == 2);      
assign ledlist [3] = (state == 3);      

assign led0 = ledlist[0];
assign led1 = ledlist[1];
assign led2 = ledlist[2];
assign led3 = ledlist[3];
   
endmodule