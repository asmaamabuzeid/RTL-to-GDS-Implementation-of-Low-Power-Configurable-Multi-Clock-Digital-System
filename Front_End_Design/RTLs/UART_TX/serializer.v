module serializer #(
    parameter Data_Width = 8
)(

input      [Data_Width-1:0] P_DATA_SER,
input                       ser_en_SER,
input                       CLK_SER,
input                       RST_SER,
input                       Data_Valid_ser,
input                       Busy_ser,       

output                      ser_done_SER,
output                      ser_data_SER

);

reg [2:0] counter ;
reg [Data_Width-1:0] shift_reg ;     //internal shift register.      

// Combinational done signal logic
assign ser_done_SER = (counter == 3'd7)? 1:0;

assign ser_data_SER = shift_reg[0];

always@(posedge CLK_SER or negedge RST_SER)
begin
   if(!RST_SER)
      begin
          shift_reg    <= 'b0;
          counter      <= 'b0; 
      end

   // Store Data
   else if(Data_Valid_ser && !Busy_ser)
       shift_reg <= P_DATA_SER;
 
   // Serializing Operation
   else if(ser_en_SER && !ser_done_SER)
       begin 
          shift_reg <= shift_reg >> 1;
          counter   <= counter + 1;
       end
   else if(ser_done_SER)
   begin
      counter <= 0;
   end
end
endmodule
