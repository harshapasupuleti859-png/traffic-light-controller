`timescale 1ns/1ps

module tb_traffic_light;

logic clk;
logic rst;

logic red;
logic yellow;
logic green;

traffic_light dut(
    .clk(clk),
    .rst(rst),
    .red(red),
    .yellow(yellow),
    .green(green)
);

always #5 clk = ~clk;

initial
begin

    clk = 0;
    rst = 1;

    #20;
    rst = 0;

    #500;

    $finish;

end

initial
begin

    $dumpfile("traffic.vcd");
    $dumpvars(0,tb_traffic_light);

end

initial
begin

    $monitor(
      "TIME=%0t RED=%b GREEN=%b YELLOW=%b",
      $time,red,green,yellow
    );

end

endmodule// Code your testbench here
// or browse Examples
