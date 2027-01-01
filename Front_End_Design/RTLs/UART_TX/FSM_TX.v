module FSM_TX(

input            Data_Valid_FSM,
input            ser_done_FSM,
input            PAR_EN_FSM,
input            CLK_FSM,
input            RST_FSM,

output reg [1:0] mux_sel_FSM,
output reg       ser_en_FSM,
output reg       busy_FSM

);

// Encoding FSM States
localparam IDLE   = 3'd0;
localparam START  = 3'd1;
localparam DATA   = 3'd2;
localparam PARITY = 3'd3;
localparam STOP   = 3'd4;


reg [2:0] Current_State, Next_State;

// Current State logic
always @(posedge CLK_FSM or negedge RST_FSM)
begin
    if (!RST_FSM)
        Current_State <= IDLE;
    else
        Current_State <= Next_State;
end


//Next State Logic and Output Logic
always @(*)
begin
    // Default values
    Next_State  = Current_State;
    ser_en_FSM  = 1'b0;
    busy_FSM    = 1'b0;
    mux_sel_FSM = 2'b11;   // Stop/Idle bit = 1

   case(Current_State)

       // NO Operation state
        IDLE:
            begin
                busy_FSM    = 0;
                mux_sel_FSM = 2'b11;

                if(Data_Valid_FSM) 
                     Next_State = START;
             end
        
        START:
            begin
                mux_sel_FSM = 2'b00;    // Selecting start bit
                busy_FSM    = 1;
                Next_State  = DATA;
            end

        // data frame transmitting
        DATA:
            begin
                ser_en_FSM  = 1;
                busy_FSM    = 1;
                mux_sel_FSM = 2'b01;    // Selecting data bits
        
                if(ser_done_FSM)
                   begin

                        // checking on parity enable
                        if(PAR_EN_FSM)
                            Next_State = PARITY;
                        else 
                            Next_State = STOP;
                    end
            end

        // Adding parity bit if enabled
        PARITY:
            begin
                mux_sel_FSM = 2'b10;   // Selecting parity bit
                busy_FSM    = 1;
                Next_State  = STOP;
            end

        // Frame ending
        STOP:
            begin
                mux_sel_FSM = 2'b11;   // Selecting stop bit
                busy_FSM    = 1;
                Next_State  = IDLE;
            end

        default:
            begin
                Next_State  = IDLE;
                ser_en_FSM  = 'b0;
                busy_FSM    = 'b0;
                mux_sel_FSM = 2'b11;   // S
            end
    endcase
end
endmodule
