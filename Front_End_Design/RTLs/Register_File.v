module Register_File #(
  parameter Add_Width  = 4 ,
            Data_Width = 8 ,
            Reg_Depth  = 16
)(

input                       CLK,                 //system clock
input                       RST,                 //Active Low Reset
input                       WrEn,                //Write Enable
input                       RdEn,                //Read Enable
input      [Add_Width-1:0]  Address,             //Address bus
input      [Data_Width-1:0] WrData,              //Write Data Bus

output reg [Data_Width-1:0] RdData,              //Read Data Bus
output reg                  RdData_Valid,        //Read Data Valid
output     [Data_Width-1:0] REG0,                //Register at Address 0x0 (ALU Operand A)
output     [Data_Width-1:0] REG1,                //Register at Address 0x1 (ALU Operand B)
output     [Data_Width-1:0] REG2,                //Register at Address 0x2 (UART Config)
output     [Data_Width-1:0] REG3                 //Register at Address 0x3 (Div Ratio)

);
 
reg [Data_Width-1:0] Register [Reg_Depth-1:0];
integer i;

always @(posedge CLK or negedge RST)
begin
 if(!RST)
  begin
       RdData       <= 0;
       RdData_Valid <= 0;
    for(i=0 ; i<Reg_Depth ; i=i+1)
    begin
      if(i == 2)
      // UART Config Default ---> [7:2] prescale = 32 , [1] par_typ = 0(even), [0] par_en = 1
         Register[i] <= 'b10000001;    
      else if(i == 3)
      //Div Ratio  Default ---> [7:0] Division ratio = 32
         Register[i] <= 'b00100000;
      else 
         Register[i] <= 'b0;
    end
  end
 else 
   begin 

    if(WrEn && !RdEn)                          // Write Operation
    begin                          
        Register[Address]<= WrData;          
    end

    if(RdEn && !WrEn)                     // Read Operation
     begin
        RdData       <= Register[Address];
        RdData_Valid <= 1;
     end
     else 
     begin
         RdData_Valid <= 0;
      end

   end
end
 
//Instantly Update the outputs
assign REG0 = Register[0];           
assign REG1 = Register[1];
assign REG2 = Register[2];
assign REG3 = Register[3];


endmodule
