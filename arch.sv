`timescale 1ns/1ps
module arch (
input pixin, rowselect,
input clk,
output pixmid, pixdown);
wire [7:0] stage1, stage2;
down down0(clk,rowselect,pixin,stage1);
up up0(clk,rowselect,stage1,pixmid);
pipo pipo0(rowselect,stage1,stage2);
up up1(clk,rowselect,stage2,pixdown);

endmodule
