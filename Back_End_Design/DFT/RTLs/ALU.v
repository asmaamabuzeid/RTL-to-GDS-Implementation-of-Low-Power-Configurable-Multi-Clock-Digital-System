module ALU #(
      parameter op_width       = 8 
)(

    input                          CLK,
    input                          RST,
    input      [op_width-1:0]      A,         // Operand A
    input      [op_width-1:0]      B,         // Operand B 
    input      [3:0]               ALU_FUN,   // operation code
    input                          Enable,

    output reg [(2*op_width)-1:0]  ALU_OUT,   // ALU result
    output reg                     OUT_VALID  // high while any operation
);

//internal signalS
reg [(2*op_width)-1:0] ALU_REG;               
reg                    OUT_VALID_comb;

always @(*)
  begin 
    OUT_VALID_comb = 0;
    ALU_REG        = 0;

if(Enable)
  begin
      OUT_VALID_comb = 1;

      case(ALU_FUN)
 
      4'b0000:ALU_REG = A+B;                  // Addition
      4'b0001:ALU_REG = A-B;                  // Subtraction
      4'b0010:ALU_REG = A*B;                  // Multiplication
      4'b0011:
      begin
            if(B != 0)
              ALU_REG = A/B;                  // Division
            else
              ALU_REG = 'd0;
     end

     4'b0100:ALU_REG = A&B;                   // AND Operation
     4'b0101:ALU_REG = A|B;                   // OR Operation
     4'b0110:ALU_REG =~(A&B);                 // NAND Operation
     4'b0111:ALU_REG =~(A|B);                 // NOR Operation
     4'b1000:ALU_REG = A^B;                   // XOR Operation
     4'b1001:ALU_REG = ~(A^B);                // XNOR Operation
     4'b1010:ALU_REG = (A == B) ? 'd1 :'d0;   // Check whether A equal B
     4'b1011:ALU_REG = (A > B) ? 'd2 : 'd0;   // Check whether A greater than B
     4'b1100:ALU_REG = (A < B) ? 'd3 : 'd0;   // Check whether A less than B
     4'b1101:ALU_REG = A >> 1;                // Shift Right
     4'b1110:ALU_REG = A << 1;                // Shift Left
     default:ALU_REG = 'd0;                   //default Value
      
     endcase
  end
else 
     OUT_VALID_comb = 0;
end 

always @(posedge CLK or negedge RST)
  begin
      if(!RST)
      begin
         ALU_OUT   <= 0;
         OUT_VALID <= 0;
      end
      else 
      begin
        ALU_OUT   <= ALU_REG;
        OUT_VALID <= OUT_VALID_comb;
      end
  end

endmodule

