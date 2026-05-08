`timescale 1ns/1ns

// Dual-port RAM module definition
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
    // RAM storage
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

// Asynchronous FIFO module definition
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

    // Write and Read Pointers
    reg [ADDR_WIDTH:0] waddr_bin;
    reg [ADDR_WIDTH:0] raddr_bin;

    // Write Pointer Management
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn)
            waddr_bin <= 0;
        else if (!wfull && winc)
            waddr_bin <= waddr_bin + 1;
    end

    // Read Pointer Management
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn)
            raddr_bin <= 0;
        else if (!rempty && rinc)
            raddr_bin <= raddr_bin + 1;
    end

    // Gray Code Conversion
    wire [ADDR_WIDTH:0] waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    wire [ADDR_WIDTH:0] raddr_gray = raddr_bin ^ (raddr_bin >> 1);

    // Pointer Buffers and Synchronizers
    reg [ADDR_WIDTH:0] wptr, rptr;
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn)
            wptr <= 0;
        else
            wptr <= waddr_gray;
    end

    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn)
            rptr <= 0;
        else
            rptr <= raddr_gray;
    end

    // Synchronize Pointers
    reg [ADDR_WIDTH:0] wptr_buff, wptr_syn;
    reg [ADDR_WIDTH:0] rptr_buff, rptr_syn;
    
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            rptr_buff <= 0;
            rptr_syn <= 0;
        end else begin
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end

    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            wptr_buff <= 0;
            wptr_syn <= 0;
        end else begin
            wptr_buff <= wptr;
            wptr_syn <= wptr_buff;
        end
    end

    // Full and Empty Signals
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});
    assign rempty = (rptr == wptr_syn);

    // Instantiate Dual-port RAM
    wire wen = winc & !wfull;
    wire ren = rinc & !rempty;
    wire [ADDR_WIDTH-1:0] waddr = waddr_bin[ADDR_WIDTH-1:0];
    wire [ADDR_WIDTH-1:0] raddr = raddr_bin[ADDR_WIDTH-1:0];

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