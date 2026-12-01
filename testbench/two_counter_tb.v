`timescale 1ns / 1ps

module tb_two_counter;

    // Inputs
    reg clk;
    reg rst;
    reg scan_en;

    // Outputs
    wire [249:0] counter1;
    wire [249:0] counter2;

    // Instantiate the Unit Under Test (UUT)
    two_counter uut (
        .clk(clk), 
        .rst(rst), 
        .scan_en(scan_en), 
        .counter1(counter1), 
        .counter2(counter2)
    );

    // Clock generation: 100 MHz clock (10ns period)
    always #5 clk = ~clk;
    initial begin
    $dumpfile("two_counter_netlist.vcd");
    $dumpvars(0,tb_two_counter);
    end
    initial begin
        // Initialize Inputs
        clk = 0;
        rst = 1;
        scan_en = 0;

        // Hold reset for 2 clock cycles
        #20;
        rst = 0;
        
        // --- Test Case 1: Normal Counting Mode ---
        #50; // Let it count for 5 clock cycles
        if (counter1 !== 250'd5 || counter2 !== 250'd5) begin
            $display("ERROR: Counters did not increment correctly. Expected 5, Got %d, %d", counter1, counter2);
        end else begin
            $display("SUCCESS: Normal counting verified.");
        end

        // --- Test Case 2: Scan Mode Enabled ---
        scan_en = 1; // Freeze counters
        #30;        // Wait 3 clock cycles
        if (counter1 !== 250'd5 || counter2 !== 250'd5) begin
            $display("ERROR: Counters changed during scan mode. Got %d, %d", counter1, counter2);
        end else begin
            $display("SUCCESS: Scan mode hold verified.");
        end

        // --- Test Case 3: Resume Normal Mode ---
        scan_en = 0; // Resume counting
        #20;        // Wait 2 clock cycles
        if (counter1 !== 250'd7 || counter2 !== 250'd7) begin
            $display("ERROR: Counting did not resume properly. Expected 7, Got %d, %d", counter1, counter2);
        end else begin
            $display("SUCCESS: Resume counting verified.");
        end

        // --- Test Case 4: Synchronous Reset ---
        rst = 1;
        #10; // Wait 1 clock cycle
        if (counter1 !== 250'd0 || counter2 !== 250'd0) begin
            $display("ERROR: Synchronous reset failed. Got %d, %d", counter1, counter2);
        end else begin
            $display("SUCCESS: Synchronous reset verified.");
        end

        $finish;
    end
      
endmodule
