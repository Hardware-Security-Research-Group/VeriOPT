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
    // RAM storage array
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];

    // Write operation on positive edge of wclk
    always @(posedge wclk) begin
        if (wenc)
            RAM_MEM[waddr] <= wdata;
    end

    // Read operation on positive edge of rclk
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

    // Binary registers for write and read pointers
    reg [ADDR_WIDTH:0] waddr_bin;
    reg [ADDR_WIDTH:0] raddr_bin;

    // Write pointer management with reset logic
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn)
            waddr_bin <= 'd0;
        else if (!wfull && winc)
            waddr_bin <= waddr_bin + 1'd1;
    end

    // Read pointer management with reset logic
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn)
            raddr_bin <= 'd0;
        else if (!rempty && rinc)
            raddr_bin <= raddr_bin + 1'd1;
    end

    // Convert pointers to Gray code
    wire [ADDR_WIDTH:0] waddr_gray;
    wire [ADDR_WIDTH:0] raddr_gray;
    reg [ADDR_WIDTH:0] wptr;
    reg [ADDR_WIDTH:0] rptr;

    // Step 3 & 4: Convert binary to Gray code
    assign waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);

    // Store the converted pointers
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn)
            wptr <= 'd0;
        else
            wptr <= waddr_gray;
    end

    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn)
            rptr <= 'd0;
        else
            rptr <= raddr_gray;
    end

    // Synchronize pointers with buffer registers
    reg [ADDR_WIDTH:0] wptr_buff;
    reg [ADDR_WIDTH:0] wptr_syn;
    reg [ADDR_WIDTH:0] rptr_buff;
    reg [ADDR_WIDTH:0] rptr_syn;

    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            rptr_buff <= 'd0;
            rptr_syn <= 'd0;
        end else begin
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end

    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            wptr_buff <= 'd0;
            wptr_syn <= 'd0;
        end else begin
            wptr_buff <= wptr;
            wptr_syn <= wptr_buff;
        end
    end

    // Determine full and empty conditions
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});
    assign rempty = (rptr == wptr_syn);

    // Connect I/O signals to dual-port RAM
    wire wen = winc & !wfull;
    wire ren = rinc & !rempty;
    wire [ADDR_WIDTH-1:0] waddr = waddr_bin[ADDR_WIDTH-1:0];
    wire [ADDR_WIDTH-1:0] raddr = raddr_bin[ADDR_WIDTH-1:0];

    dual_port_RAM #(
        .DEPTH(DEPTH),
        .WIDTH(WIDTH)
    ) ram_inst (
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