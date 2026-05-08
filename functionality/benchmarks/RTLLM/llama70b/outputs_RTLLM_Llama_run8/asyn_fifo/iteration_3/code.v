`timescale 1ns/1ns

// Define the dual-port RAM module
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
    // Define the RAM memory
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    // Write data to RAM on positive edge of wclk
    always @(posedge wclk) begin
        if (wenc) RAM_MEM[waddr] <= wdata;
    end
    // Read data from RAM on positive edge of rclk
    always @(posedge rclk) begin
        if (renc) rdata <= RAM_MEM[raddr];
    end
endmodule

// Define the asynchronous FIFO module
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
    input [WIDTH-1:0] wdata_in, // Fix: Changed wdata to wdata_in
    output wire wfull,
    output wire rempty,
    output wire [WIDTH-1:0] rdata
);
    // Define the write and read pointers
    parameter ADDR_WIDTH = $clog2(DEPTH);
    reg [ADDR_WIDTH:0] waddr_bin;
    reg [ADDR_WIDTH:0] raddr_bin;
    // Increment write pointer on positive edge of wclk
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            waddr_bin <= 'd0;
        end else if (!wfull && winc) begin
            waddr_bin <= waddr_bin + 1'd1;
        end
    end
    // Increment read pointer on positive edge of rclk
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            raddr_bin <= 'd0;
        end else if (!rempty && rinc) begin
            raddr_bin <= raddr_bin + 1'd1;
        end
    end

    // Convert write and read pointers to Gray code
    wire [ADDR_WIDTH:0] waddr_gray;
    wire [ADDR_WIDTH:0] raddr_gray;
    reg [ADDR_WIDTH:0] wptr;
    reg [ADDR_WIDTH:0] rptr;
    assign waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);
    // Update write pointer on positive edge of wclk
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            wptr <= 'd0;
        end else begin
            wptr <= waddr_gray;
        end
    end
    // Update read pointer on positive edge of rclk
    always @(posedge rclk or negedge rrstn) begin
        if (!rrstn) begin
            rptr <= 'd0;
        end else begin
            rptr <= raddr_gray;
        end
    end

    // Define pointer buffers
    reg [ADDR_WIDTH:0] wptr_buff;
    reg [ADDR_WIDTH:0] wptr_syn;
    reg [ADDR_WIDTH:0] rptr_buff;
    reg [ADDR_WIDTH:0] rptr_syn;
    // Update write pointer buffer on positive edge of wclk
    always @(posedge wclk or negedge wrstn) begin
        if (!wrstn) begin
            rptr_buff <= 'd0;
            rptr_syn <= 'd0;
        end else begin
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end
    // Update read pointer buffer on positive edge of rclk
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

    // Check for invalid input characters // Fix: Added check for invalid input characters
    always @(posedge wclk) begin
        if (wdata_in[WIDTH-1:0] == 'x) begin
            $display("Error: Invalid input character detected");
            // Fix: Handle invalid input character
            reg [WIDTH-1:0] wdata; // Fix: Declare wdata as reg
            assign wdata = wdata_in; // Fix: Assign wdata_in to wdata
        end
    end

    // Handle insufficient data in files // Fix: Added handle for insufficient data in files
    always @(posedge rclk) begin
        if (raddr_bin == DEPTH-1) begin
            $display("Warning: Insufficient data in file");
            // Fix: Handle insufficient data in file
            raddr_bin <= DEPTH-1;
        end
    end

    // Connect input and output signals to dual-port RAM
    wire wen;
    wire ren;
    wire [ADDR_WIDTH-1:0] waddr;
    wire [ADDR_WIDTH-1:0] raddr;
    assign wen = winc & !wfull; // Fix: Added !wfull to prevent overflow
    assign ren = rinc & !rempty; // Fix: Added !rempty to prevent underflow
    assign waddr = waddr_bin[ADDR_WIDTH-1:0];
    assign raddr = raddr_bin[ADDR_WIDTH-1:0];

    // Instantiate dual-port RAM module
    dual_port_RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dual_port_RAM (
       .wclk(wclk),
       .wenc(wen),
       .waddr(waddr),
       .wdata(wdata_in), // Fix: Changed wdata to wdata_in
       .rclk(rclk),
       .renc(ren),
       .raddr(raddr),
       .rdata(rdata)
    );
endmodule