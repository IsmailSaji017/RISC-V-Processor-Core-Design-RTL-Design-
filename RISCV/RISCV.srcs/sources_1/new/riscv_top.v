module riscv_top(

input clk,
input reset
);

wire [31:0] pc_out;
wire [31:0] instruction;

wire [31:0] rs1_data;
wire [31:0] rs2_data;

wire [31:0] alu_input;
wire [31:0] alu_result;

wire regwrite;
wire alusrc;

wire [2:0] alu_control;

wire [4:0] rs1;
wire [4:0] rs2;
wire [4:0] rd;

wire [31:0] imm;

assign rs1 = instruction[19:15];
assign rs2 = instruction[24:20];
assign rd  = instruction[11:7];

assign imm = { {20{instruction[31]}},
instruction[31:20] };

pc U1(
.clk(clk),
.reset(reset),
.pc(pc_out)
);

instruction_memory U2(
.addr(pc_out),
.instruction(instruction)
);

control_unit U3(

.opcode(instruction[6:0]),
.funct7(instruction[31:25]),

.regwrite(regwrite),
.alusrc(alusrc),

.alu_control(alu_control)
);

register_file U4(

.clk(clk),
.regwrite(regwrite),

.rs1(rs1),
.rs2(rs2),
.rd(rd),

.write_data(alu_result),

.read_data1(rs1_data),
.read_data2(rs2_data)
);

assign alu_input =
(alusrc)?
imm :
rs2_data;

alu U5(

.a(rs1_data),
.b(alu_input),

.alu_control(alu_control),

.result(alu_result)
);

endmodule