`timescale 1ns/1ns

// Step 1: Define the dual-port RAM module separately
module dual_port_RAM #(parameter DEPTH = 16, parameter WIDTH = 8) (
    input wclk,                     // Write clock signal
    input wenc,                     // Write enable signal
    input [$clog2(DEPTH)-1:0] waddr,// Write address
    input [WIDTH-1:0] wdata,        // Write data
    input rclk,                     // Read clock signal
    input renc,                     // Read enable signal
    input [$clog2(DEPTH)-1:0] raddr,// Read address
    output reg [WIDTH-1:0] rdata    // Read data output
);
    // Define the RAM storage
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];

    // Step 1: Write data to RAM on rising edge of write clock
    always @(posedge wclk) begin
        if (wenc) RAM_MEM[waddr] <= wdata;
    end

    // Step 1: Read data from RAM on rising edge of read clock
    always @(posedge rclk) begin
        if (renc) rdata <= RAM_MEM[raddr];
    end
endmodule

// Step 2: Define the asynchronous FIFO module
module asyn_fifo #(parameter WIDTH = 8, parameter DEPTH = 16) (
    input wclk,                     // Write clock
    input rclk,                     // Read clock
    input wrstn,                    // Write reset (active low)
    input rrstn,                    // Read reset (active low)
    input winc,                     // Write increment signal
    input rinc,                     // Read increment signal
    input [WIDTH-1:0] wdata,        // Write data input
    output wire wfull,              // Write full signal
    output wire rempty,             // Read empty signal
    output wire [WIDTH-1:0] rdata   // Read data output
);

    // Step 2: Define parameters for addressing
    parameter ADDR_WIDTH = $clog2(DEPTH);

    // Step 2: Define binary write and read pointers
    reg [ADDR_WIDTH:0] waddr_bin;
    reg [ADDR_WIDTH:0] raddr_bin;

    // Step 2: Manage write pointer
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            waddr_bin <= 'd0; // Reset write pointer
        end else if (!wfull && winc) begin
            waddr_bin <= waddr_bin + 1'd1; // Increment write pointer
        end
    end

    // Step 2: Manage read pointer
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            raddr_bin <= 'd0; // Reset read pointer
        end else if (!rempty && rinc) begin
            raddr_bin <= raddr_bin + 1'd1; // Increment read pointer
        end
    end

    // Step 3: Convert binary pointers to Gray code
    wire [ADDR_WIDTH:0] waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    wire [ADDR_WIDTH:0] raddr_gray = raddr_bin ^ (raddr_bin >> 1);

    // Step 3: Define Gray code pointers
    reg [ADDR_WIDTH:0] wptr;
    reg [ADDR_WIDTH:0] rptr;

    // Step 4: Define pointer buffers for synchronization
    reg [ADDR_WIDTH:0] wptr_buff;
    reg [ADDR_WIDTH:0] wptr_syn;
    reg [ADDR_WIDTH:0] rptr_buff;
    reg [ADDR_WIDTH:0] rptr_syn;

    // Step 4: Synchronize read pointer into write clock domain
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            rptr_buff <= 'd0;
            rptr_syn <= 'd0;
        end else begin
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end

    // Step 4: Synchronize write pointer into read clock domain
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            wptr_buff <= 'd0;
            wptr_syn <= 'd0;
        end else begin
            wptr_buff <= wptr;
            wptr_syn <= wptr_buff;
        end
    end

    // Step 5: Generate full and empty signals
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});
    assign rempty = (rptr == wptr_syn);

    // Step 6: Define control signals for RAM
    wire wen = winc & !wfull;
    wire ren = rinc & !rempty;
    wire [ADDR_WIDTH-1:0] waddr = waddr_bin[ADDR_WIDTH-1:0];
    wire [ADDR_WIDTH-1:0] raddr = raddr_bin[ADDR_WIDTH-1:0];

    // Step 6: Instantiate the dual-port RAM module
    dual_port_RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dual_port_RAM (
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