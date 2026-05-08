`timescale 1ns/1ns

// Step 1: Define the module and parameters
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

// Step 2: Define the input and output ports
// Already defined in the module declaration

// Step 3: Instantiate the dual-port RAM module
// Define the dual_port_RAM module at the top level
// dual_port_RAM instantiation will be done later

// Step 4: Define the write and read pointers
reg [3:0] waddr_bin; // Using 4 bits for Gray code conversion
reg [3:0] raddr_bin;
always @(posedge wclk or negedge wrstn) begin
    // Step 4: Increment the write pointer on the positive edge of the write clock
    if (!wrstn) waddr_bin <= 'd0;
    else if (!wfull && winc) waddr_bin <= waddr_bin + 1'd1;
end
always @(posedge rclk or negedge rrstn) begin
    // Step 4: Increment the read pointer on the positive edge of the read clock
    if (!rrstn) raddr_bin <= 'd0;
    else if (!rempty && rinc) raddr_bin <= raddr_bin + 1'd1;
end

// Step 5: Convert the write and read pointers to Gray code
wire [3:0] waddr_gray;
wire [3:0] raddr_gray;
reg [3:0] wptr;
reg [3:0] rptr;
assign waddr_gray = waddr_bin ^ (waddr_bin >> 1); // Step 5: Convert to Gray code
assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);
always @(posedge wclk or negedge wrstn) begin
    // Step 5: Update the write pointer
    if (!wrstn) wptr <= 'd0;
    else wptr <= waddr_gray;
end
always @(posedge rclk or negedge rrstn) begin
    // Step 5: Update the read pointer
    if (!rrstn) rptr <= 'd0;
    else rptr <= raddr_gray;
end

// Step 6: Define the pointer buffers
reg [3:0] wptr_buff;
reg [3:0] wptr_syn;
reg [3:0] rptr_buff;
reg [3:0] rptr_syn;
always @(posedge wclk or negedge wrstn) begin
    // Step 6: Update the read pointer buffer
    if (!wrstn) begin
        rptr_buff <= 'd0;
        rptr_syn <= 'd0;
    end
    else begin
        rptr_buff <= rptr;
        rptr_syn <= rptr_buff;
    end
end
always @(posedge rclk or negedge rrstn) begin
    // Step 6: Update the write pointer buffer
    if (!rrstn) begin
        wptr_buff <= 'd0;
        wptr_syn <= 'd0;
    end
    else begin
        wptr_buff <= wptr;
        wptr_syn <= wptr_buff;
    end
end

// Step 7: Determine the full and empty conditions
assign wfull = (wptr == {~rptr_syn[3:2], rptr_syn[1:0]}); // Step 7: Full condition
assign rempty = (rptr == wptr_syn); // Step 7: Empty condition

// Step 8: Connect the input and output signals to the RAM module
wire wen;
wire ren;
wire [3:0] waddr;
wire [3:0] raddr;
assign wen = winc & !wfull; // Step 8: Write enable
assign ren = rinc & !rempty; // Step 8: Read enable
assign waddr = waddr_bin[3:0]; // Step 8: Write address
assign raddr = raddr_bin[3:0]; // Step 8: Read address

// Instantiate the dual_port_RAM module
dual_port_RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dual_port_RAM_inst (
    .wclk(wclk),
    .wenc(wen),
    .waddr(waddr),
    .wdata(wdata),
    .rclk(rclk),
    .renc(ren),
    .raddr(raddr),
    .rdata(rdata)
);

endmodule

// Define the dual_port_RAM module at the top level
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
) (
    input wclk,
    input wenc,
    input [3:0] waddr,
    input [WIDTH-1:0] wdata,
    input rclk,
    input renc,
    input [3:0] raddr,
    output reg [WIDTH-1:0] rdata
);
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    always @(posedge wclk) begin
        if (wenc) RAM_MEM[waddr] <= wdata;
    end
    always @(posedge rclk) begin
        if (renc) rdata <= RAM_MEM[raddr];
    end
endmodule