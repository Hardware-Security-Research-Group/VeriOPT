`timescale 1ns/1ns

// Dual-port RAM module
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
    // Step 1: Instantiate dual-port RAM with DEPTH x WIDTH
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    
    // Write operation
    always @(posedge wclk) begin
        if (wenc) 
            RAM_MEM[waddr] <= wdata;
    end

    // Read operation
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

    // Step 2: Write and Read Pointers
    reg [ADDR_WIDTH:0] waddr_bin; // Binary write pointer
    reg [ADDR_WIDTH:0] raddr_bin; // Binary read pointer

    // Write Pointer Logic
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            waddr_bin <= 'd0;
        end else if (!wfull && winc) begin
            waddr_bin <= waddr_bin + 1'd1;
        end
    end

    // Read Pointer Logic
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            raddr_bin <= 'd0;
        end else if (!rempty && rinc) begin
            raddr_bin <= raddr_bin + 1'd1;
        end
    end

    // Step 3: Gray Code Conversion
    wire [ADDR_WIDTH:0] waddr_gray; // Gray code write pointer
    wire [ADDR_WIDTH:0] raddr_gray; // Gray code read pointer

    // Convert Binary Pointers to Gray Code
    assign waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);

    // Store Gray Code in Registers
    reg [ADDR_WIDTH:0] wptr; // Current Gray code write pointer
    reg [ADDR_WIDTH:0] rptr; // Current Gray code read pointer

    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            wptr <= 'd0;
        end else begin
            wptr <= waddr_gray;
        end
    end

    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            rptr <= 'd0;
        end else begin
            rptr <= raddr_gray;
        end
    end

    // Step 4: Pointer Synchronizers
    reg [ADDR_WIDTH:0] wptr_buff; // Buffered write pointer
    reg [ADDR_WIDTH:0] wptr_syn;  // Synchronized write pointer
    reg [ADDR_WIDTH:0] rptr_buff; // Buffered read pointer
    reg [ADDR_WIDTH:0] rptr_syn;  // Synchronized read pointer

    // Synchronize Read Pointer with Write Clock
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            rptr_buff <= 'd0;
            rptr_syn <= 'd0;
        end else begin
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end

    // Synchronize Write Pointer with Read Clock
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            wptr_buff <= 'd0;
            wptr_syn <= 'd0;
        end else begin
            wptr_buff <= wptr;
            wptr_syn <= wptr_buff;
        end
    end

    // Step 5: Full and Empty Signal Generation
    // Generate Full Signal (wfull)
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});

    // Generate Empty Signal (rempty)
    assign rempty = (rptr == wptr_syn);

    // Step 6: Input and Output Connections
    wire wen; // Write enable
    wire ren; // Read enable
    wire [ADDR_WIDTH-1:0] waddr; // Write address for RAM
    wire [ADDR_WIDTH-1:0] raddr; // Read address for RAM

    // Control write and read enables
    assign wen = winc & !wfull;
    assign ren = rinc & !rempty;

    // Connect binary addresses to RAM module
    assign waddr = waddr_bin[ADDR_WIDTH-1:0];
    assign raddr = raddr_bin[ADDR_WIDTH-1:0];

    // Instantiate dual-port RAM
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