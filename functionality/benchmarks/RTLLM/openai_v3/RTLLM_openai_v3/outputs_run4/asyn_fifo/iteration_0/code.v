`timescale 1ns/1ns

// Step 2: Define Dual-port RAM module with parameters for DEPTH and WIDTH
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
    // Step 6: Declare a two-dimensional array RAM_MEM to store data
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    
    // Step 7: Implement write operation in RAM
    always @(posedge wclk) begin
        if (wenc)
            RAM_MEM[waddr] <= wdata;
    end
    
    // Step 8: Implement read operation in RAM
    always @(posedge rclk) begin
        if (renc)
            rdata <= RAM_MEM[raddr];
    end
endmodule

// Step 1: Define the Asynchronous FIFO module
module asyn_fifo #(parameter WIDTH = 8, parameter DEPTH = 16) (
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

    parameter ADDR_WIDTH = $clog2(DEPTH);
    
    // Step 3: Create binary registers for write and read pointers
    reg [ADDR_WIDTH:0] waddr_bin, raddr_bin;

    // Step 4: Manage the write pointer
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn)
            waddr_bin <= 'd0; // Reset write pointer
        else if (!wfull && winc)
            waddr_bin <= waddr_bin + 1'd1; // Increment write pointer
    end

    // Step 5: Manage the read pointer
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn)
            raddr_bin <= 'd0; // Reset read pointer
        else if (!rempty && rinc)
            raddr_bin <= raddr_bin + 1'd1; // Increment read pointer
    end

    // Step 9: Convert binary pointers to Gray code
    wire [ADDR_WIDTH:0] waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    wire [ADDR_WIDTH:0] raddr_gray = raddr_bin ^ (raddr_bin >> 1);
    
    reg [ADDR_WIDTH:0] wptr, rptr;

    // Step 10: Update write pointer with Gray code
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn)
            wptr <= 'd0; // Reset write Gray pointer
        else
            wptr <= waddr_gray;
    end

    // Step 11: Update read pointer with Gray code
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn)
            rptr <= 'd0; // Reset read Gray pointer
        else
            rptr <= raddr_gray;
    end

    // Step 12: Declare pointer buffers for synchronization
    reg [ADDR_WIDTH:0] wptr_buff, rptr_buff;
    reg [ADDR_WIDTH:0] wptr_syn, rptr_syn;

    // Step 13: Synchronize read pointer with write clock domain
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            rptr_buff <= 'd0;
            rptr_syn <= 'd0;
        end else begin
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end

    // Step 14: Synchronize write pointer with read clock domain
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            wptr_buff <= 'd0;
            wptr_syn <= 'd0;
        end else begin
            wptr_buff <= wptr;
            wptr_syn <= wptr_buff;
        end
    end

    // Step 15: Determine full and empty conditions
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});
    assign rempty = (rptr == wptr_syn);

    // Step 16: Control signals for RAM
    wire wen = winc & !wfull;
    wire ren = rinc & !rempty;

    wire [ADDR_WIDTH-1:0] waddr = waddr_bin[ADDR_WIDTH-1:0];
    wire [ADDR_WIDTH-1:0] raddr = raddr_bin[ADDR_WIDTH-1:0];

    // Step 17: Instantiate the dual-port RAM module
    dual_port_RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dual_port_RAM_inst (
        .wclk (wclk),
        .wenc (wen),
        .waddr (waddr),
        .wdata (wdata),
        .rclk (rclk),
        .renc (ren),
        .raddr (raddr),
        .rdata (rdata)
    );

endmodule