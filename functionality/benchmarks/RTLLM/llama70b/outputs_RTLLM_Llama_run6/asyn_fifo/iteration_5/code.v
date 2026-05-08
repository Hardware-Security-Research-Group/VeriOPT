// Fix 1: Use the 'logic' data type instead of 'eg' and 'wire' to make the code more modern and consistent
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
)(
    input logic wclk,
    input logic wenc,
    input logic [$clog2(DEPTH)-1:0] waddr,
    input logic [WIDTH-1:0] wdata,
    input logic rclk,
    input logic renc,
    input logic [$clog2(DEPTH)-1:0] raddr,
    output logic [WIDTH-1:0] rdata
);
    // Fix 2: Use the 'logic' data type for the RAM memory
    logic [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    // Fix 3: Use the 'posedge' and 'negedge' keywords to specify the clock edges
    always @(posedge wclk) begin
        // Fix 4: Use the 'if' statement to check the write enable signal
        if (wenc) RAM_MEM[waddr] <= wdata;
    end
    always @(posedge rclk) begin
        if (renc) rdata <= RAM_MEM[raddr];
    end
endmodule

// Fix 5: Use the 'logic' data type for the module inputs and outputs
module asyn_fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 16
)(
    input logic wclk,
    input logic rclk,
    input logic wrstn,
    input logic rrstn,
    input logic winc,
    input logic rinc,
    input logic [WIDTH-1:0] wdata,
    output logic wfull,
    output logic rempty,
    output logic [WIDTH-1:0] rdata
);
    // Fix 6: Use the '$clog2' function to calculate the address width
    parameter ADDR_WIDTH = $clog2(DEPTH);
    logic [ADDR_WIDTH:0] waddr_bin;
    logic [ADDR_WIDTH:0] raddr_bin;
    // Fix 7: Use the 'posedge' and 'negedge' keywords to specify the clock edges
    always @(posedge wclk or negedge wrstn) begin
        if (~wrstn) begin
            waddr_bin <= 'd0;
        end else if (!wfull && winc) begin
            waddr_bin <= waddr_bin + 1'd1;
        end else if (wfull && winc) begin
            // Fix 8: Handle the case where the FIFO is full and the write pointer is still incrementing
            waddr_bin <= waddr_bin;
        end
    end
    always @(posedge rclk or negedge rrstn) begin
        if (~rrstn) begin
            raddr_bin <= 'd0;
        end else if (!rempty && rinc) begin
            raddr_bin <= raddr_bin + 1'd1;
        end else if (rempty && rinc) begin
            // Fix 9: Handle the case where the FIFO is empty and the read pointer is still incrementing
            raddr_bin <= raddr_bin;
        end
    end

    // Fix 10: Use the 'logic' data type for the Gray code conversion
    logic [ADDR_WIDTH:0] waddr_gray;
    logic [ADDR_WIDTH:0] raddr_gray;
    logic [ADDR_WIDTH:0] wptr;
    logic [ADDR_WIDTH:0] rptr;
    assign waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);
    // Fix 11: Use the 'posedge' and 'negedge' keywords to specify the clock edges
    always @(posedge wclk or negedge wrstn) begin
        if (~wrstn) begin
            wptr <= 'd0;
        end else begin
            wptr <= waddr_gray;
        end
    end
    always @(posedge rclk or negedge rrstn) begin
        if (~rrstn) begin
            rptr <= 'd0;
        end else begin
            rptr <= raddr_gray;
        end
    end

    // Fix 12: Use the 'logic' data type for the pointer buffers
    logic [ADDR_WIDTH:0] wptr_buff;
    logic [ADDR_WIDTH:0] wptr_syn;
    logic [ADDR_WIDTH:0] rptr_buff;
    logic [ADDR_WIDTH:0] rptr_syn;
    always @(posedge wclk or negedge wrstn) begin
        if (~wrstn) begin
            rptr_buff <= 'd0;
            rptr_syn <= 'd0;
        end else begin
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end
    always @(posedge rclk or negedge rrstn) begin
        if (~rrstn) begin
            wptr_buff <= 'd0;
            wptr_syn <= 'd0;
        end else begin
            wptr_buff <= wptr;
            wptr_syn <= wptr_buff;
        end
    end

    // Fix 13: Use the 'assign' statement to assign the full and empty signals
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});
    assign rempty = (rptr == wptr_syn);

    // Fix 14: Use the 'logic' data type for the input and output signals
    logic wen;
    logic ren;
    logic [ADDR_WIDTH-1:0] waddr;
    logic [ADDR_WIDTH-1:0] raddr;
    assign wen = winc &&!wfull; // Fix 15: Use the '&&' operator instead of '&' for logical AND
    assign ren = rinc &&!rempty; // Fix 16: Use the '&&' operator instead of '&' for logical AND
    assign waddr = waddr_bin[ADDR_WIDTH-1:0];
    assign raddr = raddr_bin[ADDR_WIDTH-1:0];

    // Fix 17: Instantiate the dual-port RAM module
    dual_port_RAM #(.DEPTH(DEPTH),.WIDTH(WIDTH)) dual_port_RAM(
       .wclk(wclk),
       .wenc(wen),
       .waddr(waddr),
       .wdata(wdata),
       .rclk(rclk),
       .renc(ren),
       .raddr(raddr),
       .rdata(rdata)
    );
    // Fix 18: Add comments to explain the purpose of each section
    // This module implements a dual-port RAM with asynchronous read and write operations
    // The module uses a Gray code conversion to reduce glitches and ensure proper synchronization
    // The module includes pointer buffers to synchronize the write and read pointers
    // Fix 19: Add checks for invalid inputs or edge cases
    always @(posedge wclk) begin
        if (winc && wfull) begin
            $display("Warning: Write pointer is still incrementing while FIFO is full.");
        end
    end
    always @(posedge rclk) begin
        if (rinc && rempty) begin
            $display("Warning: Read pointer is still incrementing while FIFO is empty.");
        end
    end
endmodule