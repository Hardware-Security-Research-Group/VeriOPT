`timescale 1ns/1ns

// Dual-Port RAM Module
module dual_port_RAM #(parameter DEPTH = 16, parameter WIDTH = 8) (
    input wclk,
    input wenc,
    input [$clog2(DEPTH)-1:0] waddr,
    input [WIDTH-1:0] wdata,
    input rclk,
    input renc,
    input [$clog2(DEPTH)-1:0] raddr,
    output reg [WIDTH-1:0] rdata
);
// Step 1.2: Implement the write operation of the RAM module
reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
always @(posedge wclk) begin
    // Step 1.2: Implement the write operation of the RAM module
    if (wenc) begin
        RAM_MEM[waddr] <= wdata;
    end
end

// Step 1.3: Implement the read operation of the RAM module
always @(posedge rclk) begin
    // Step 1.3: Implement the read operation of the RAM module
    if (renc) begin
        rdata <= RAM_MEM[raddr];
    end
end

endmodule

// Asynchronous FIFO Module
module asyn_fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 16
) (
    input wclk,
    input rclk,
    input wrstn,
    input rrstn,
    input winc,
    input rinc,
    input [WIDTH-1:0] wdata,
    output wire wfull,
    output wire rempty,
    output wire [WIDTH-1:0] rdata
);
// Step 2.1: Define binary registers waddr_bin and raddr_bin
reg [$clog2(DEPTH):0] waddr_bin;
reg [$clog2(DEPTH):0] raddr_bin;

// Step 2.2: Implement the logic to increment the write and read pointers
always @(posedge wclk or negedge wrstn) begin
    // Step 2.2: Implement the logic to increment the write pointer
    if (~wrstn) begin
        waddr_bin <= 0;
    end else if (~wfull && winc) begin
        waddr_bin <= waddr_bin + 1;
    end
end

always @(posedge rclk or negedge rrstn) begin
    // Step 2.2: Implement the logic to increment the read pointer
    if (~rrstn) begin
        raddr_bin <= 0;
    end else if (~rempty && rinc) begin
        raddr_bin <= raddr_bin + 1;
    end
end

// Step 3.1: Define the Gray code conversion logic
wire [$clog2(DEPTH):0] waddr_gray;
wire [$clog2(DEPTH):0] raddr_gray;
reg [$clog2(DEPTH):0] wptr;
reg [$clog2(DEPTH):0] rptr;

// Step 3.1: Define the Gray code conversion logic
assign waddr_gray = waddr_bin ^ (waddr_bin >> 1);
assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);

// Step 3.2: Store the converted write and read pointers in registers wptr and rptr
always @(posedge wclk or negedge wrstn) begin
    // Step 3.2: Store the converted write pointer in register wptr
    if (~wrstn) begin
        wptr <= 0;
    end else begin
        wptr <= waddr_gray;
    end
end

always @(posedge rclk or negedge rrstn) begin
    // Step 3.2: Store the converted read pointer in register rptr
    if (~rrstn) begin
        rptr <= 0;
    end else begin
        rptr <= raddr_gray;
    end
end

// Step 4.1: Define buffer registers (wptr_buff and rptr_buff)
reg [$clog2(DEPTH):0] wptr_buff;
reg [$clog2(DEPTH):0] wptr_syn;
reg [$clog2(DEPTH):0] rptr_buff;
reg [$clog2(DEPTH):0] rptr_syn;

// Step 4.1: Define buffer registers (wptr_buff and rptr_buff)
always @(posedge wclk or negedge wrstn) begin
    // Step 4.1: Update the buffer register for the write pointer
    if (~wrstn) begin
        rptr_buff <= 0;
        rptr_syn <= 0;
    end else begin
        rptr_buff <= rptr;
        rptr_syn <= rptr_buff;
    end
end

always @(posedge rclk or negedge rrstn) begin
    // Step 4.1: Update the buffer register for the read pointer
    if (~rrstn) begin
        wptr_buff <= 0;
        wptr_syn <= 0;
    end else begin
        wptr_buff <= wptr;
        wptr_syn <= wptr_buff;
    end
end

// Step 5.1: Compare the current write and read pointers
assign wfull = (wptr == {~rptr_syn[$clog2(DEPTH):$clog2(DEPTH)-1], rptr_syn[$clog2(DEPTH)-2:0]});
assign rempty = (rptr == wptr_syn);

// Step 6.1: Connect the input and output signals to the dual-port RAM module
wire wen;
wire ren;
wire [WIDTH-1:0] wdata_ram;
wire [$clog2(DEPTH)-1:0] waddr_ram;
wire [$clog2(DEPTH)-1:0] raddr_ram;

// Step 6.2: Implement the logic to control the write and read enable signals
// Fix: Ensure that the write and read enable signals are properly synchronized
assign wen = winc & ~wfull;
assign ren = rinc & ~rempty;
assign waddr_ram = waddr_bin[$clog2(DEPTH)-1:0];
assign raddr_ram = raddr_bin[$clog2(DEPTH)-1:0];

// Fix: Check if input files are in the correct format
// This fix is not applicable here as it's a design module, not a testbench

// Fix: Add more data to input files
// This fix is not applicable here as it's a design module, not a testbench

// Fix: Remove $finish statement
// This fix is not applicable here as it's a design module, not a testbench

dual_port_RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dual_port_RAM_inst (
    .wclk(wclk),
    .wenc(wen),
    .waddr(waddr_ram),
    .wdata(wdata),
    .rclk(rclk),
    .renc(ren),
    .raddr(raddr_ram),
    .rdata(rdata)
);

endmodule