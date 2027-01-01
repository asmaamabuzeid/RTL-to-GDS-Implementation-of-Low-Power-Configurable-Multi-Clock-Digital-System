module SYS_CTRL #(
    parameter Data_Width    = 8 ,       // Data bus width (8-bit default)
              Add_Width     = 4         // Register File Address width
)(
    // Clock and Reset Interfaces
    input                           CLK         ,     // System clock
    input                           RST         ,     // Domain 1 Active-low asynchronous reset

    // ALU Interface
    input      [(2*Data_Width)-1:0] ALU_OUT     ,     // 16-bit ALU output result
    input                           OUT_Valid   ,     // Valid pulse indicating ALU result is ready
    output reg [3:0]                ALU_FUN     ,     // ALU operation function selection code
    output reg                      EN          ,     // ALU enable signal
   
    // Register File Interface
    input       [Data_Width-1:0]    RdData      ,     // Data read from Register File
    input                           RdData_Valid,     // Valid pulse indicating read data is ready
    output reg                      WrEn        ,     // Register File write enable
    output reg                      RdEn        ,     // Register File read enable
    output reg [Add_Width-1:0]      Address     ,     // Register File address bus
    output reg [Data_Width-1:0]     WrData      ,     // Data to be written to Register File

    // Clock Management Signals
    output                          clk_div_en  ,     // Clock Divider enable signal
    output reg                      CLK_EN      ,     // ALU Clock Gating enable signal

   // UART Interface & System Flow Control
    input      [Data_Width-1:0]     RX_P_DATA   ,     // Received byte (comand) from UART RX
    input                           RX_D_VLD    ,     // Valid pulse for received UART byte
    input                           FIFO_FULL   ,     // FIFO full indicator
    output reg [Data_Width-1:0]     TX_P_DATA   ,     // Byte payload to transmit via UART TX
    output reg                      TX_D_VLD          // Triggering UART TX transmission

);

assign clk_div_en = 1;

// State Machine Encodings (Gray Coded)
localparam  [3:0]   IDLE               = 'b0000 ,        // Waiting for a valid command command byte
                    Recieve_RF_Wr_Addr = 'b0001 ,        // Waiting for address to write into
                    Recieve_RF_Wr_data = 'b0011 ,        // Waiting for data to write into the recieved address
                    Recieve_RF_RD_Addr = 'b0010 ,        // Waiting to recieve the address which read from
                    Recieve_OP_A       = 'b0110 ,        // Waiting to operand A and write into address 0x0 in RF
                    Recieve_OP_B       = 'b0111 ,        // Waiting to operand B	and write into address 0x1 in RF
                    Recieve_Alu_Fun    = 'b0101 ,        // ALU Function code
                    ALU_EXCUTE         = 'b0100 ,        // Excuting ALU Operations
                    Send_to_FIFO       = 'b1100 ;        // Taking output from RF and ALU
                    

// Command operation codes
localparam [7:0]    RF_WRITE_CMD  = 8'hAA, // Command for Register File Write
                    RF_READ_CMD   = 8'hBB, // Command for Register File Read
                    ALU_W_OP_CMD  = 8'hCC, // Command for ALU op with NEW Operands
                    ALU_WN_OP_CMD = 8'hDD; // Command for ALU op with EXISTING Operands

// states signals
reg [3:0]   current_state , next_state    ;

// Storage Register
reg [(2*Data_Width)-1:0] Alu_out_store;       // Alu out storing register
reg [Data_Width-1:0]     Wr_addr_store;       // write address storing register
reg [3:0] ALU_FUN_REG;                        // write address storing register

//Flags  
reg ALU_DATA_SAVED    ,       // flag to check alu_out data is saved
    byte_counter      ,       // to count recieved bytes number from Alu
    WRITE_ADD_RECIEVED;       // flag to check write_addr is saved 

// Storage ALU out (AS memory (FF) response with clock edge)
always @ (posedge CLK or negedge RST) 
begin
   if(!RST)
     begin 
        Alu_out_store <= 0;
     end
   else if(ALU_DATA_SAVED)
     begin
        Alu_out_store <= ALU_OUT;
     end
end

// store Wr_ADDR 
always @ (posedge CLK or negedge RST) 
begin
   if(!RST)
     begin 
        Wr_addr_store <= 0;
     end
   else if(WRITE_ADD_RECIEVED)
     begin
        Wr_addr_store <= RX_P_DATA ;
     end
end

// Byte counter logic
always @ (posedge CLK or negedge RST) 
begin
   if(!RST)
     begin 
        byte_counter <= 0;
     end
   else if(!RdData_Valid && current_state == Send_to_FIFO && !FIFO_FULL && byte_counter == 0)
     begin
        byte_counter <= 1 ;
     end
   else if(!RdData_Valid && current_state == Send_to_FIFO && !FIFO_FULL && byte_counter == 1)
     begin
        byte_counter <= 0 ;
     end
end

// Store ALU Function
always @ (posedge CLK or negedge RST)
begin
    if(!RST)
        ALU_FUN_REG <= 4'b0;

    else if(current_state == Recieve_Alu_Fun && RX_D_VLD)
        ALU_FUN_REG <= RX_P_DATA[3:0];
end


// State transitions
always @ (posedge CLK or negedge RST) 
begin
    if (!RST) 
        current_state <= IDLE;      // Reset FSM to default IDLE state
    else 
        current_state <= next_state; 
    
end

    
// next state & output logic
always @ (*)
 begin
    EN             = 0;
    WrEn           = 0;

    RdEn           = 0;
    Address        = 0;

    WrData         = 0;
    CLK_EN         = 0;

    TX_P_DATA      = 0;
    TX_D_VLD       = 0;

    WRITE_ADD_RECIEVED = 0;
    ALU_DATA_SAVED     = 0;

    ALU_FUN = ALU_FUN_REG;

  case(current_state)

  // recieving commands state
  IDLE :
  begin
    if(RX_D_VLD)
    begin
        // commands
        case(RX_P_DATA)
        
        // register file write
        RF_WRITE_CMD :
        begin
            next_state = Recieve_RF_Wr_Addr;
        end

        // register file read
        RF_READ_CMD :
        begin
            next_state = Recieve_RF_RD_Addr;
        end

        // alu operation with operand
        ALU_W_OP_CMD : 
        begin
            next_state = Recieve_OP_A;
        end

        // alu operation without operan
        ALU_WN_OP_CMD : 
        begin
            next_state = Recieve_Alu_Fun;
        end
        default : 
        begin
            next_state = IDLE;
        end
        endcase
    end
    else 
        next_state = IDLE;
  end
  
  // recieve write address
  Recieve_RF_Wr_Addr :
  begin
    if(RX_D_VLD)
      begin
        WRITE_ADD_RECIEVED = 1;

        next_state = Recieve_RF_Wr_data;
      end
    else 
      begin
        WRITE_ADD_RECIEVED = 0;

        next_state = Recieve_RF_Wr_Addr;
      end
  end
  
  // recieve write data
  Recieve_RF_Wr_data :
  begin
    
    if(RX_D_VLD)
      begin
        WrEn    = 1              ;
        Address = Wr_addr_store[Add_Width-1:0] ;      // TO preserve the address i write in
        WrData  = RX_P_DATA;

        next_state = IDLE ;
      end
    else 
        next_state = Recieve_RF_Wr_data;
  end

  // recieve read address  
  Recieve_RF_RD_Addr :
  begin

        if(RX_D_VLD) 
          begin 
            RdEn = 1;    
            Address = RX_P_DATA[Add_Width-1:0] ;   

            next_state = Send_to_FIFO;
          end  
        else 
            next_state = Recieve_RF_RD_Addr;
  end
  
  // recieve operand A
  Recieve_OP_A :
  begin
    if(RX_D_VLD)
    begin
        WrEn = 1 ;
        Address = 'b0;
        WrData = RX_P_DATA;

        next_state = Recieve_OP_B;
    end
    else 
        next_state = Recieve_OP_A;
  end

  // recieve operand B
  Recieve_OP_B :
  begin
    if(RX_D_VLD)
    begin
        WrEn = 1 ;
        Address = 'b1;
        WrData  = RX_P_DATA;

        next_state = Recieve_Alu_Fun;
    end
    else 
        next_state = Recieve_OP_B;
  end

  // recieve Alu Function 
  Recieve_Alu_Fun :
  begin
    CLK_EN = 1;  // Clock gate enable

    if(RX_D_VLD)
    begin
        next_state = ALU_EXCUTE;
    end
    else
        next_state = Recieve_Alu_Fun;
  end

  // Excuting alu operation
  ALU_EXCUTE :
  begin
    EN     = 1;
    CLK_EN = 1;  // Clock gate enable

    if(OUT_Valid)
      begin
        ALU_DATA_SAVED = 1;

        next_state = Send_to_FIFO;
      end
    else
      begin
        ALU_DATA_SAVED = 0;

        next_state = ALU_EXCUTE;
      end
  end

  // sending recieved Alu_result or read data to fifo
  Send_to_FIFO :
  begin
    // Read data from RF to FIFO
    if(RdData_Valid && !FIFO_FULL)
    begin
        TX_P_DATA  = RdData;
        TX_D_VLD   = 1;

        next_state = IDLE;
    end
    
    // ALU out to FIFO
    else if(!FIFO_FULL && byte_counter == 0)
    begin
        TX_D_VLD   = 1;

        // Send the first byte
        TX_P_DATA = Alu_out_store[Data_Width-1:0];

        next_state = Send_to_FIFO;
    end
    else if(!FIFO_FULL && byte_counter == 1)
    begin
        // Send the seconed byte
        TX_P_DATA = Alu_out_store[(2*Data_Width)-1:8];
        TX_D_VLD   = 1;

        next_state = IDLE;
    end
    else
    begin
        next_state = Send_to_FIFO;
    end
  end

  default:
  begin
    EN             = 0;
    WrEn           = 0;

    RdEn           = 0;
    Address        = 0;

    WrData         = 0;
    CLK_EN         = 0;

    TX_P_DATA      = 0;
    TX_D_VLD       = 0;

    next_state = IDLE ;
  end

  endcase
 end
endmodule
