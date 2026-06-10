module pc(
input clk,
input reset,
output reg [31:0] pc
);

always @(posedge clk or posedge reset)
begin
    if(reset)
        pc <= 32'd0;
    else
        pc <= pc + 32'd4;
end

endmodule
module instruction_memory(

input [31:0] addr,
output [31:0] instruction

);

reg [31:0] mem [0:15];

integer i;

initial
begin

for(i=0;i<16;i=i+1)
mem[i]=32'h00000013;   // NOP

mem[0]=32'h00500093;
mem[1]=32'h00A00113;
mem[2]=32'h002081B3;
mem[3]=32'h40208233;
mem[4]=32'h0020F2B3;
mem[5]=32'h0020E333;

end

assign instruction = mem[addr[5:2]];

endmodule
module register_file(

input clk,
input regwrite,

input [4:0] rs1,
input [4:0] rs2,
input [4:0] rd,

input [31:0] write_data,

output [31:0] read_data1,
output [31:0] read_data2

);

reg [31:0] reg_mem [0:31];

integer i;

initial begin
for(i=0;i<32;i=i+1)
reg_mem[i]=0;
end

assign read_data1=reg_mem[rs1];
assign read_data2=reg_mem[rs2];

always @(posedge clk)
begin

if(regwrite && rd!=0)
reg_mem[rd]<=write_data;

end

endmodule
module alu(

input [31:0] a,
input [31:0] b,

input [2:0] alu_control,

output reg [31:0] result
);

always @(*)
begin

case(alu_control)

3'b000:
result = a + b;

3'b001:
result = a - b;

3'b010:
result = a & b;

3'b011:
result = a | b;

default:
result = 32'd0;

endcase

end

endmodule
module control_unit(

input [6:0] opcode,
input [6:0] funct7,

output reg regwrite,
output reg alusrc,

output reg [2:0] alu_control
);

always @(*)
begin

regwrite=0;
alusrc=0;
alu_control=0;

case(opcode)

7'b0110011:
begin

regwrite=1;

case(funct7)

7'b0000000:
alu_control=3'b000;

7'b0100000:
alu_control=3'b001;

default:
alu_control=3'b000;

endcase

end

7'b0010011:
begin
regwrite=1;
alusrc=1;
alu_control=3'b000;
end

endcase

end

endmodule
