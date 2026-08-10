`timescale 1ns/1ps

module shift_register_tb;

reg clk;
reg reset;
reg serial_in;

wire serial_out;
wire [3:0] q;

shift_register uut (
    .clk(clk),
    .reset(reset),
    .serial_in(serial_in),
    .serial_out(serial_out),
    .q(q)
);

// Clock generation
always #5 clk = ~clk;

initial begin

    // Initialize signals
    clk = 0;
    reset = 1;
    serial_in = 0;

    // Reset
    #10;
    reset = 0;

    // Input sequence: 1 0 1 1
    serial_in = 1; #10;
    serial_in = 0; #10;
    serial_in = 1; #10;
    serial_in = 1; #10;

    // Additional input
    serial_in = 0; #10;

    $finish;
end

// Display values
initial begin
    $monitor("Time=%0t Reset=%b Serial_In=%b Q=%b Serial_Out=%b",
             $time, reset, serial_in, q, serial_out);
end

endmodule