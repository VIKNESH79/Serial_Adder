`timescale 1ps/1ps

module melay_serial_adder_tb;

reg  [3:0] a,b;
reg  clk,reset,ls;
wire [3:0] sum;
wire cout;

integer i,j;
integer errors;

melay_serial_adder dut(
    .a(a),
    .b(b),
    .clk(clk),
    .ls(ls),
    .reset(reset),
    .cout(cout),
    .sum(sum)
);

// Clock generation
initial clk = 0;
always #5 clk = ~clk;

// Dump file
initial begin
    $dumpfile("melay_serial_adder.vcd");
    $dumpvars(0, melay_serial_adder_tb);
end

initial begin

    errors = 0;

    // Initialize inputs
    a     = 0;
    b     = 0;
    ls    = 0;
    reset = 1;

    @(posedge clk);
    reset = 0;

    // Test all combinations
    for(i=0; i<16; i=i+1) begin
        for(j=0; j<16; j=j+1) begin

            // Clear all internal FFs
            reset = 1;
            @(posedge clk);
            reset = 0;

            // Apply inputs
            a = i;
            b = j;

            // Load operands
            ls = 0;
            @(posedge clk);

            // Perform 4 serial additions
            ls = 1;
            repeat(4) @(posedge clk);

            // Allow signals to settle
            #1;

            if ({cout,sum} !== (i+j)) begin
                errors = errors + 1;
                $display("FAIL : a=%0d b=%0d expected=%0d got=%b_%b",
                         i,j,i+j,cout,sum);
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