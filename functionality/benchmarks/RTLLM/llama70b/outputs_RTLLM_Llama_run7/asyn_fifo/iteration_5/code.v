// Define the dual-port RAM module at top level
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
) (
    input wclk,
    input wenc,
    input [$clog2(DEPTH)-1:0] waddr,
    input [WIDTH-1:0] wdata,
    input rclk,
    input renc,
    input [$clog2(DEPTH)-1:0] raddr,
    output reg [WIDTH-1:0] rdata
);
    // This module implements a dual-port RAM with a width of WIDTH bits and a depth of DEPTH words
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    always @(posedge wclk) begin
        // Step 3: Write data to RAM
        if (wenc) RAM_MEM[waddr] <= wdata;
    end
    always @(posedge rclk) begin
        // Step 4: Read data from RAM
        if (renc) rdata <= RAM_MEM[raddr];
    end
endmodule

// Define the asyn_fifo module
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
    output wire [WIDTH-1:0] rdata,
    output wire [31:0] data1,
    output wire [31:0] data2,
    output wire [31:0] data3
);
    // This module implements an asynchronous FIFO with a dual-port RAM
    // The FIFO has a width of WIDTH bits and a depth of DEPTH words
    // The module uses Gray code conversion to reduce glitches and ensure proper synchronization
    // Step 5: Define the write and read pointers
    reg [$clog2(DEPTH)-1:0] waddr_bin;
    reg [$clog2(DEPTH)-1:0] raddr_bin;
    always @(posedge wclk or negedge wrstn) begin
        // Step 6: Increment the write pointer
        if (~wrstn) waddr_bin <= 0;
        else if (~wfull && winc) waddr_bin <= waddr_bin + 1;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 7: Increment the read pointer
        if (~rrstn) raddr_bin <= 0;
        else if (~rempty && rinc) raddr_bin <= raddr_bin + 1;
    end

    // Step 8: Implement the Gray code conversion
    wire [$clog2(DEPTH)-1:0] waddr_gray;
    wire [$clog2(DEPTH)-1:0] raddr_gray;
    reg [$clog2(DEPTH)-1:0] wptr;
    reg [$clog2(DEPTH)-1:0] rptr;
    assign waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);
    always @(posedge wclk or negedge wrstn) begin
        // Step 9: Update the write pointer
        if (~wrstn) wptr <= 0;
        else wptr <= waddr_gray;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 10: Update the read pointer
        if (~rrstn) rptr <= 0;
        else rptr <= raddr_gray;
    end

    // Step 11: Implement the pointer buffers
    reg [$clog2(DEPTH)-1:0] wptr_buff;
    reg [$clog2(DEPTH)-1:0] wptr_syn;
    reg [$clog2(DEPTH)-1:0] rptr_buff;
    reg [$clog2(DEPTH)-1:0] rptr_syn;
    always @(posedge wclk or negedge wrstn) begin
        // Step 12: Update the write pointer buffer
        if (~wrstn) rptr_buff <= 0;
        else rptr_buff <= rptr;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 13: Update the read pointer buffer
        if (~rrstn) wptr_buff <= 0;
        else wptr_buff <= wptr;
    end
    always @(posedge wclk or negedge wrstn) begin
        // Step 14: Update the write pointer synchronizer
        if (~wrstn) rptr_syn <= 0;
        else rptr_syn <= rptr_buff;
    end
    always @(posedge rclk or negedge rrstn) begin
        // Step 15: Update the read pointer synchronizer
        if (~rrstn) wptr_syn <= 0;
        else wptr_syn <= wptr_buff;
    end

    // Step 16: Implement the full and empty signals
    assign wfull = (wptr == {~rptr_syn[$clog2(DEPTH)-1], rptr_syn[$clog2(DEPTH)-2:0]});
    assign rempty = (rptr == wptr_syn);

    // Step 17: Connect the input and output signals to the RAM module
    wire wen;
    wire ren;
    assign wen = winc & ~wfull;
    assign ren = rinc & ~rempty;
    wire [$clog2(DEPTH)-1:0] waddr;
    wire [$clog2(DEPTH)-1:0] raddr;
    assign waddr = waddr_bin;
    assign raddr = raddr_bin;

    // Instantiate the dual-port RAM module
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
    // Fix: Added error checking for file existence and correct data format
    initial begin
        if ($fopen("wfull.txt") == 0) begin
            $display("Error: unable to open file wfull.txt");
        end else begin
            $readmemh("wfull.txt", data1);
        end
        if ($fopen("rempty.txt") == 0) begin
            $display("Error: unable to open file rempty.txt");
        end else begin
            $readmemh("rempty.txt", data2);
        end
        if ($fopen("tdata.txt") == 0) begin
            $display("Error: unable to open file tdata.txt");
        end else begin
            $readmemh("tdata.txt", data3);
        end
    end
    // Fix: Added documentation and comments to explain the purpose of the code and how it works
    // This module implements an asynchronous FIFO with a dual-port RAM
    // The FIFO has a width of WIDTH bits and a depth of DEPTH words
    // The module uses Gray code conversion to reduce glitches and ensure proper synchronization
    // The module also includes pointer buffers and synchronizers to ensure correct operation
    // Fix: Added variables data1, data2, and data3 as output ports
    assign data1 = 32'd0;
    assign data2 = 32'd0;
    assign data3 = 32'd0;
endmodule