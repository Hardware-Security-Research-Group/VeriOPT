`timescale 1ns/1ns

// Dual-port RAM module with separate read and write interfaces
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
    // Step 1.6: RAM storage implementation
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];

    // Step 1.2 & 1.4: Write operation with separate clock
    always @(posedge wclk) begin
        if (wenc)
            RAM_MEM[waddr] <= wdata;
    end

    // Step 1.3 & 1.5: Read operation with separate clock
    always @(posedge rclk) begin
        if (renc)
            rdata <= RAM_MEM[raddr];
    end
endmodule

// Asynchronous FIFO module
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

    // Step 2: Binary write and read pointers
    reg [ADDR_WIDTH:0] waddr_bin;
    reg [ADDR_WIDTH:0] raddr_bin;

    // Step 2.1: Write pointer management
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            waddr_bin <= 0; // Initialize write pointer
        end else if (!wfull && winc) begin
            waddr_bin <= waddr_bin + 1'b1; // Increment write pointer
        end
    end

    // Step 2.2: Read pointer management
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            raddr_bin <= 0; // Initialize read pointer
        end else if (!rempty && rinc) begin
            raddr_bin <= raddr_bin + 1'b1; // Increment read pointer
        end
    end

    // Step 3: Gray code conversion
    wire [ADDR_WIDTH:0] waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    wire [ADDR_WIDTH:0] raddr_gray = raddr_bin ^ (raddr_bin >> 1);

    // Step 3.2: Store Gray code pointers
    reg [ADDR_WIDTH:0] wptr;
    reg [ADDR_WIDTH:0] rptr;

    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            wptr <= 0; // Initialize write Gray code pointer
        end else begin
            wptr <= waddr_gray; // Update write pointer
        end
    end

    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            rptr <= 0; // Initialize read Gray code pointer
        end else begin
            rptr <= raddr_gray; // Update read pointer
        end
    end

    // Step 4: Pointer synchronization with buffers
    reg [ADDR_WIDTH:0] wptr_buff, wptr_syn;
    reg [ADDR_WIDTH:0] rptr_buff, rptr_syn;

    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            rptr_buff <= 0; // Initialize read pointer buffer
            rptr_syn <= 0;  // Initialize synchronized read pointer
        end else begin
            rptr_buff <= rptr; // Buffer read pointer
            rptr_syn <= rptr_buff; // Synchronize read pointer to write clock domain
        end
    end

    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            wptr_buff <= 0; // Initialize write pointer buffer
            wptr_syn <= 0;  // Initialize synchronized write pointer
        end else begin
            wptr_buff <= wptr; // Buffer write pointer
            wptr_syn <= wptr_buff; // Synchronize write pointer to read clock domain
        end
    end

    // Step 5: Full and empty signal logic
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});
    assign rempty = (rptr == wptr_syn);

    // Step 6: Connect input and output to RAM
    wire wen = winc & ~wfull;
    wire ren = rinc & ~rempty;
    wire [ADDR_WIDTH-1:0] waddr = waddr_bin[ADDR_WIDTH-1:0];
    wire [ADDR_WIDTH-1:0] raddr = raddr_bin[ADDR_WIDTH-1:0];

    // Step 1.1: Instantiate dual-port RAM
    dual_port_RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH))
    dual_port_RAM_inst (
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