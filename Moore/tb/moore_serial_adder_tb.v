`timescale 1ps/1ps

module moore_serial_adder_tb;

reg  [3:0] a,b;
reg  clk,reset,ls;
wire [3:0] sum;
wire cout;

integer i,j;
integer errors;

// DUT
moore_serial_adder dut(
    .a(a),
    .b(b),
    .clk(clk),
    .reset(reset),
    .ls(ls),
    .sum(sum),
    .cout(cout)
);

// Clock Generation
initial clk = 0;
always #10 clk = ~clk;

// Test Sequence
initial begin

    errors = 0;

    a = 4'b0000;
    b = 4'b0000;
    reset = 1'b1;
    ls = 1'b0;

    $dumpfile("moore_serial_adder.vcd");
    $dumpvars(0, moore_serial_adder_tb);

    // Global Reset
    @(posedge clk);
    reset = 1'b0;

    // Test all combinations
    for(i = 0; i < 16; i = i + 1) begin

        for(j = 0; j < 16; j = j + 1) begin

            // Reset DUT before each test
            reset = 1'b1;
            @(posedge clk);
            reset = 1'b0;

            // Apply Inputs
            a = i;
            b = j;

            // Load Parallel Data
            ls = 1'b0;
            @(posedge clk);

            // Shift/Add Operation
            ls = 1'b1;

            // Moore Adder requires 5 clocks
            repeat(5) @(posedge clk);

            #1;

            if({cout,sum} !== (i + j)) begin
                errors = errors + 1;

                $display("FAIL : a=%0d b=%0d expected=%0d got=%0d",
                         i,j,(i+j),{cout,sum});
            end
            else begin

                $display("PASS : a=%0d b=%0d result=%0d",
                         i,j,{cout,sum});
            end

        end
    end

    $display("----------------------------------");
    $display("Testing Complete");
    $display("Total Errors = %0d", errors);
    $display("----------------------------------");

    $finish;

end

endmodule