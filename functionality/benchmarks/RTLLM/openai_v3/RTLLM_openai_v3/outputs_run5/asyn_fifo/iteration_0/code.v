`timescale 1ns/1ns

// Step 1: Define Dual-port RAM Module
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
) (
    input wclk, // Write clock
    input wenc, // Write enable
    input [$clog2(DEPTH)-1:0] waddr, // Write address
    input [WIDTH-1:0] wdata, // Write data
    input rclk, // Read clock
    input renc, // Read enable
    input [$clog2(DEPTH)-1:0] raddr, // Read address
    output reg [WIDTH-1:0] rdata // Read data
);
    // Step 6: Declare RAM memory
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];

    // Step 2: Implement Write Operation
    always @(posedge wclk) begin
        if (wenc)
            RAM_MEM[waddr] <= wdata;
    end

    // Step 3: Implement Read Operation
    always @(posedge rclk) begin
        if (renc)
            rdata <= RAM_MEM[raddr];
    end
endmodule

// Step 4: Define Asynchronous FIFO Module
module asyn_fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 16
)(
    input wclk, // Write clock
    input rclk, // Read clock
    input wrstn, // Write reset, active low
    input rrstn, // Read reset, active low
    input winc, // Write increment
    input rinc, // Read increment
    input [WIDTH-1:0] wdata, // Write data
    output wire wfull, // Write full indicator
    output wire rempty, // Read empty indicator
    output wire [WIDTH-1:0] rdata // Read data
);

    // Step 5: Declare Binary Pointers
    parameter ADDR_WIDTH = $clog2(DEPTH);
    reg [ADDR_WIDTH:0] waddr_bin; // Binary write address
    reg [ADDR_WIDTH:0] raddr_bin; // Binary read address

    // Step 5a: Increment Write Pointer
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn)
            waddr_bin <= 'd0;
        else if (!wfull && winc)
            waddr_bin <= waddr_bin + 1'd1;
    end

    // Step 5b: Increment Read Pointer
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn)
            raddr_bin <= 'd0;
        else if (!rempty && rinc)
            raddr_bin <= raddr_bin + 1'd1;
    end

    // Step 7: Convert Binary to Gray Code
    wire [ADDR_WIDTH:0] waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    wire [ADDR_WIDTH:0] raddr_gray = raddr_bin ^ (raddr_bin >> 1);
    reg [ADDR_WIDTH:0] wptr; // Gray write pointer
    reg [ADDR_WIDTH:0] rptr; // Gray read pointer

    // Step 7a: Update Write Pointer in Gray Code
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn)
            wptr <= 'd0;
        else
            wptr <= waddr_gray;
    end

    // Step 7b: Update Read Pointer in Gray Code
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn)
            rptr <= 'd0;
        else
            rptr <= raddr_gray;
    end

    // Step 8: Pointer Buffers for Synchronization
    reg [ADDR_WIDTH:0] wptr_buff; // Write pointer buffer
    reg [ADDR_WIDTH:0] wptr_syn; // Synchronized write pointer
    reg [ADDR_WIDTH:0] rptr_buff; // Read pointer buffer
    reg [ADDR_WIDTH:0] rptr_syn; // Synchronized read pointer

    // Step 8a: Synchronize Read Pointer to Write Clock Domain
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            rptr_buff <= 'd0;
            rptr_syn <= 'd0;
        end else begin
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end

    // Step 8b: Synchronize Write Pointer to Read Clock Domain
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            wptr_buff <= 'd0;
            wptr_syn <= 'd0;
        end else begin
            wptr_buff <= wptr;
            wptr_syn <= wptr_buff;
        end
    end

    // Step 9: Determine Full and Empty Conditions
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});
    assign rempty = (rptr == wptr_syn);

    // Step 10: RAM Connections
    wire wen = winc & !wfull; // Write enable signal
    wire ren = rinc & !rempty; // Read enable signal
    wire [ADDR_WIDTH-1:0] waddr = waddr_bin[ADDR_WIDTH-1:0]; // Write address
    wire [ADDR_WIDTH-1:0] raddr = raddr_bin[ADDR_WIDTH-1:0]; // Read address

    // Step 10a: Instantiate Dual-port RAM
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