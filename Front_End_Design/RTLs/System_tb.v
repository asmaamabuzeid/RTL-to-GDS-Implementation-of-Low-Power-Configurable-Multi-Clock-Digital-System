`timescale 1ns/1ps

module System_tb;

    // Parameters
    parameter Data_Width_tb      = 8;
    parameter Add_Width_tb       = 4;
    parameter Div_Ratio_tb       = 8;
    parameter NUM_STAGES_RST_tb  = 2;
    parameter Reg_Depth_tb       = 16;
    parameter Prescale_width_tb  = 6;
    parameter ptr_size_FIFO_tb   = 4;
    parameter NUM_STAGES_tb      = 2;
    parameter Address_size_tb    = 3;

    //=========================== Timing Parameters ===========================
    // UART_CLK = 3.6864 MHz => Period = 271.26 ns (BIT_TIME = 271ns)
    parameter integer BIT_TIME   = 271;                     
    parameter integer REF_PERIOD = 20;                      // 50 MHz ref clock => 20 ns

    // Dynamic bit period calculated based on active prescale
    integer current_prescale = 32;                          // Default target prescale
    integer bit_period_tb    = 32 * 271;                    // Initial Bit Period (8672 ns)

    //=========================== Command Localparams ===========================
    localparam CMD_WR_REG  = 8'hAA;
    localparam CMD_RD_REG  = 8'hBB;
    localparam CMD_ALU_OP  = 8'hCC;
    localparam CMD_ALU_NOP = 8'hDD;

    // Testbench Signals
    reg                  REF_CLK_tb;
    reg                  UART_CLK_tb;
    reg                  RST_tb;
    reg                  RX_IN_tb;
   
    wire                 TX_OUT_tb;
    wire                 RX_parity_error_tb;
    wire                 RX_Stop_Error_tb;

    // Variables for checking received data
    reg [Data_Width_tb-1:0]   received_data;        // for Regfile
    reg [2*Data_Width_tb-1:0] received_data_16bit;  // for ALU

    integer error_count = 0;

    // Dynamic Parity Configuration for TB
    reg parity_enable_tb = 1'b0; // 0: Disabled, 1: Enabled
    reg parity_type_tb   = 1'b0; // 0: Even, 1: Odd

    // Instantiate Top Module
    SYS_TOP #(
        .Data_Width(Data_Width_tb),
        .Add_Width(Add_Width_tb),
        .Div_Ratio(Div_Ratio_tb),
        .NUM_STAGES_RST(NUM_STAGES_RST_tb),
        .Reg_Depth(Reg_Depth_tb),
        .Prescale_width(Prescale_width_tb),
        .ptr_size_FIFO(ptr_size_FIFO_tb),
        .NUM_STAGES(NUM_STAGES_tb),
        .Address_size(Address_size_tb)
    ) SYS_TOP_tb (
        .REF_CLK(REF_CLK_tb),
        .RST(RST_tb),
        .UART_CLK(UART_CLK_tb),
        .RX_IN(RX_IN_tb),
        .TX_OUT(TX_OUT_tb),
        .RX_parity_error(RX_parity_error_tb),
        .RX_Stop_Error(RX_Stop_Error_tb)
    );

//=========================== Clock Generators ===========================
    always #(REF_PERIOD / 2.0) REF_CLK_tb = ~REF_CLK_tb;
    always #(BIT_TIME / 2.0)   UART_CLK_tb = ~UART_CLK_tb;

//=========================== Monitor for protocol errors ===========================
    initial begin
        $monitor("[%0t] MONITOR: RX_parity_error = %b | RX_Stop_Error = %b | RST = %b",
                 $time, RX_parity_error_tb, RX_Stop_Error_tb, RST_tb);
    end
   
//================================= Tasks ================================

    task initialization;
        begin
            REF_CLK_tb       = 0;
            UART_CLK_tb      = 0;
            RX_IN_tb         = 1'b1;
            parity_enable_tb = 1'b0;
            parity_type_tb   = 1'b0;
            error_count      = 0;
            current_prescale = 32;
            bit_period_tb    = current_prescale * BIT_TIME;
            $display("[%0t] SYSTEM: Initial inputs applied.", $time);
        end
    endtask
       
    task reset_system;
        begin
            RST_tb   = 1'b1; // Active Low Reset Initialization
            #(REF_PERIOD);
            RST_tb   = 1'b0; // Assert Active Low Reset
            RX_IN_tb = 1'b1;
            #(REF_PERIOD * 10);
            RST_tb   = 1'b1; // De-assert Reset
            #(REF_PERIOD * 20); // Wait for Synchronizers to settle
            $display("[%0t] SYSTEM: Reset Applied, Synchronized, and Released.", $time);
        end
    endtask

    // Task to send a byte serially with dynamic Parity support
    task uart_send_byte(
        input [Data_Width_tb-1:0] data_in,
        input parity_en,
        input parity_type // 0: Even, 1: Odd
    );
    integer i;
    reg parity_bit;
    begin
        parity_bit = (parity_type) ? ~^data_in : ^data_in;

        // Ensure Idle state before frame
        // RX_IN_tb = 1'b1;
        // #(bit_period_tb);

        // 1. Start Bit
        RX_IN_tb = 1'b0;
        #(bit_period_tb);

        // 2. Data Bits (LSB First)
        for (i = 0; i < Data_Width_tb; i = i + 1) begin
            RX_IN_tb = data_in[i];
            #(bit_period_tb);
        end

        // 3. Parity Bit (If enabled)
        if (parity_en)
         begin
            RX_IN_tb = parity_bit;
            #(bit_period_tb);
        end

        // 4. Stop Bit
        RX_IN_tb = 1'b1;
        #(bit_period_tb);
    end
    endtask


    
    // Task to capture a byte coming out of UART TX
    task uart_receive_byte(
        output [Data_Width_tb-1:0] data_out
    );
    integer i;
    begin
        // Wait for Start Bit (falling edge on TX_OUT)
        @(negedge TX_OUT_tb);
       
        // Wait 1.5 BIT_PERIODs to skip Start Bit and sample in middle of Data Bit 0
        #(bit_period_tb * 1.5);


        // Sample data bits, LSB first
        for (i = 0 ; i <Data_Width_tb ; i = i + 1)
        begin
            data_out[i] = TX_OUT_tb;
            #(bit_period_tb);
        end

        if(parity_enable_tb)
        begin
            #(bit_period_tb);      // Parity bit delay if parity enabled
        end

         // 5. Skip Stop Bit and return to Idle
         #(bit_period_tb);

        $display("[%0t] UART RX CHECK: Captured Byte = 0x%h (%0d)", $time, data_out, data_out);
    end
    endtask

    // Task to capture a 16-bit word by receiving two consecutive UART bytes
    task uart_receive_2bytes(
        output [2*Data_Width_tb-1:0] data_out
    );
    reg [Data_Width_tb-1:0] byte_lsb;
    reg [Data_Width_tb-1:0] byte_msb;
    begin
        // Receive MSB first then LSB
        uart_receive_byte(byte_lsb);
        uart_receive_byte(byte_msb);
           
        data_out = {byte_msb, byte_lsb};
    end
    endtask

    // Task: Write to Register File
    task write_reg(
        input [Data_Width_tb-1:0] address,
        input [Data_Width_tb-1:0] data
    );
        begin
            $display("[%0t] -> [WRITE REG] Addr: 0x%h | Data: 0x%h", $time, address, data);

            uart_send_byte(CMD_WR_REG, parity_enable_tb, parity_type_tb);
            uart_send_byte(address,    parity_enable_tb, parity_type_tb);    
            uart_send_byte(data,       parity_enable_tb, parity_type_tb);

          //  #(bit_period_tb * 5);
        end
    endtask

    // Task: Read from Register File & Verify Output
    task read_reg_and_check(
        input [Data_Width_tb-1:0] address,
        input [Data_Width_tb-1:0] expected_data
    );
        begin
            $display("[%0t] -> [READ REG] Requesting Addr: 0x%h (Expected: 0x%h)", $time, address, expected_data);

            uart_send_byte(CMD_RD_REG, parity_enable_tb, parity_type_tb);
            uart_send_byte(address,    parity_enable_tb, parity_type_tb);    
               
            uart_receive_byte(received_data);
           
            if (received_data === expected_data) 
            begin
                $display("[%0t] [PASS] Read match! Got 0x%h as expected.", $time, received_data);
            end
             else
            begin
                $display("[%0t] [FAIL] Read mismatch! Got 0x%h, Expected 0x%h", $time, received_data, expected_data);
                error_count = error_count + 1;
            end
            #(bit_period_tb * 5);
        end
    endtask

    // Task: Execute ALU Operation & Verify Output
    task execute_alu_and_check(
        input [Data_Width_tb-1:0]   op_a,
        input [Data_Width_tb-1:0]   op_b,
        input [Data_Width_tb-1:0]   alu_fun,
        input [2*Data_Width_tb-1:0] expected_result
    );
        begin
            $display("[%0t] -> [ALU OP] OpA: 0x%h, OpB: 0x%h, Fun: 0x%h (Expected Res: 0x%h)", $time, op_a, op_b, alu_fun, expected_result);
            // 1. Send ALU command
            uart_send_byte(CMD_ALU_OP, parity_enable_tb, parity_type_tb);
            #(bit_period_tb * 2);

            // 2. Send Operand A
            uart_send_byte(op_a,       parity_enable_tb, parity_type_tb);   
            #(bit_period_tb * 2);

            // 3. Send Operand B
            uart_send_byte(op_b,       parity_enable_tb, parity_type_tb);
             #(bit_period_tb * 2);

            // 4. Send ALU Function
            uart_send_byte(alu_fun,    parity_enable_tb, parity_type_tb);
             #(bit_period_tb * 2);    
               
            uart_receive_2bytes(received_data_16bit);

            if (received_data_16bit === expected_result) 
            begin
                $display("[%0t] [PASS] ALU result match! Got 0x%h as expected.", $time, received_data_16bit);
            end 
            else
             begin
                $display("[%0t] [FAIL] ALU result mismatch! Got 0x%h, Expected 0x%h", $time, received_data_16bit, expected_result);
                error_count = error_count + 1;
            end
            #(bit_period_tb * 2);        
        end
    endtask

    // Task: Execute ALU NOP Command
    task execute_alu_nop(
        input [Data_Width_tb-1:0] alu_fun
    );
        begin
            $display("[%0t] -> [ALU NOP] Executing NOP command", $time);

            uart_send_byte(CMD_ALU_NOP, parity_enable_tb, parity_type_tb);
            uart_send_byte(alu_fun,     parity_enable_tb, parity_type_tb);     
        end
    endtask

//=========================== INITIAL BLOCK ===========================
    initial begin
        initialization();
        reset_system();

        $display("\n--- PHASE 1: SYSTEM CONFIGURATION ---");
        // Update TB configuration state
        parity_enable_tb = 1'b1;
        parity_type_tb   = 1'b0; // Even Parity

        // Now enable Parity: Prescale = 32 (0x80) | Parity Enable (0x01) => 0x81
        write_reg(8'h02, 8'h81);

        // Config Reg (0x03): Set Division Ratio
        write_reg(8'h03, 8'h20);

        $display("\n--- PHASE 2: REGISTER FILE WRITE & READ TESTS ---");
        write_reg(8'h04, 8'h55);
        write_reg(8'h05, 8'hAA);
        write_reg(8'h06, 8'h3F);

        read_reg_and_check(8'h04, 8'h55);
        read_reg_and_check(8'h05, 8'hAA);
        read_reg_and_check(8'h06, 8'h3F);

        $display("\n--- PHASE 3: ALU OPERATIONS & VERIFICATION ---");
        execute_alu_and_check(8'h10, 8'h05, 8'h00, 16'h0015); // ADD
        execute_alu_and_check(8'h20, 8'h05, 8'h01, 16'h001B); // SUB
        execute_alu_and_check(8'hF0, 8'h0F, 8'h02, 16'h0E10); // MULT

        execute_alu_nop(8'h03);

        #(bit_period_tb *40 );
        $display("\n========================================");
        if (error_count == 0) begin
            $display("ALL TESTS PASSED SUCCESSFULLY! No errors detected.");
        end else begin
            $display("SIMULATION FINISHED WITH %0d ERRORS.", error_count);
        end
        $display("========================================\n");
        $finish;
    end

endmodule
































