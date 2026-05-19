// ============================================================
//  RTL-to-GDSII Design: 8-Bit Synchronous Counter
//  Tool     : Cadence Virtuoso
//  Course   : Digital Logic / VLSI Design
//  Author   : Esiri Angel Ediri
//  University: Prairie View A&M University
// ============================================================

// --- Verilog RTL Source ---

module counter_8bit (
    input  wire       clk,    // Clock
    input  wire       rst_n,  // Active-low synchronous reset
    input  wire       en,     // Count enable
    output reg  [7:0] count   // 8-bit count output
);

    always @(posedge clk) begin
        if (!rst_n)
            count <= 8'b0000_0000;   // Reset to 0
        else if (en)
            count <= count + 1'b1;   // Increment on each rising edge
    end

endmodule


// --- Testbench ---

module tb_counter_8bit;

    reg       clk;
    reg       rst_n;
    reg       en;
    wire [7:0] count;

    // Instantiate DUT
    counter_8bit uut (
        .clk   (clk),
        .rst_n (rst_n),
        .en    (en),
        .count (count)
    );

    // Clock generation: 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $dumpfile("counter_tb.vcd");
        $dumpvars(0, tb_counter_8bit);

        // Apply reset
        rst_n = 0; en = 0;
        @(posedge clk); #1;

        // Release reset, enable counting
        rst_n = 1; en = 1;
        repeat(260) @(posedge clk);  // Count past 255 (rollover check)

        // Disable counting
        en = 0;
        repeat(5) @(posedge clk);

        // Re-enable
        en = 1;
        repeat(10) @(posedge clk);

        // Apply mid-count reset
        rst_n = 0;
        @(posedge clk); #1;
        rst_n = 1;
        repeat(5) @(posedge clk);

        $display("Simulation complete.");
        $finish;
    end

    // Monitor output
    initial begin
        $monitor("Time=%0t | clk=%b rst_n=%b en=%b | count=%0d",
                  $time, clk, rst_n, en, count);
    end

endmodule
