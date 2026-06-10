module tb_riscv;

reg clk;
reg reset;

riscv_top DUT(
.clk(clk),
.reset(reset)
);

always #5 clk = ~clk;

initial
begin
clk = 0;
reset = 1;

#10;
reset = 0;

#100;

$finish;

end


initial
begin

$display("---------------------------------------------------");
$display("TIME\tPC\t\tINSTR\t\tALU");
$display("---------------------------------------------------");

$monitor(
"%0t\t%h\t%h\t%h",

$time,

DUT.pc_out,
DUT.instruction,
DUT.alu_result

);

end

endmodule
