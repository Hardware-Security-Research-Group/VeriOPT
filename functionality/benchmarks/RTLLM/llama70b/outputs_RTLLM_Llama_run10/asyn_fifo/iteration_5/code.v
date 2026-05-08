// Define the dual-port RAM module
module dual_port_RAM #(
    parameter DEPTH = 16,
    parameter WIDTH = 8
)(
    input wclk,
    input wenc,
    input [$clog2(DEPTH)-1:0] waddr,
    input [WIDTH-1:0] wdata,
    input rclk,
    input renc,
    input [$clog2(DEPTH)-1:0] raddr,
    output reg [WIDTH-1:0] rdata
);
    // Step 2: Define the RAM module's internal memory
    reg [WIDTH-1:0] RAM_MEM [0:DEPTH-1];
    
    // Step 2: Implement the write logic
    always @(posedge wclk) begin
        // Step 2: Write data to the RAM when wenc is high
        if (wenc) RAM_MEM[waddr] <= wdata;
    end
    
    // Step 2: Implement the read logic
    always @(posedge rclk) begin
        // Step 2: Read data from the RAM when renc is high
        if (renc) rdata <= RAM_MEM[raddr];
    end
endmodule

// Define the asynchronous FIFO module
module asyn_fifo #(
    parameter WIDTH = 8,
    parameter DEPTH = 16
)(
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
    // Step 1: Define the module parameters
    parameter ADDR_WIDTH = $clog2(DEPTH);
    
    // Step 3: Define the write and read pointers
    reg [ADDR_WIDTH:0] waddr_bin;
    reg [ADDR_WIDTH:0] raddr_bin;
    
    // Step 3: Implement the write pointer logic
    always @(posedge wclk or negedge wrstn) begin
        // Step 3: Reset the write pointer when wrstn is low
        if (~wrstn) begin
            waddr_bin <= 'd0;
        end else if (!wfull && winc) begin
            // Step 3: Increment the write pointer when winc is high and wfull is low
            waddr_bin <= waddr_bin + 1'd1;
        end
    end
    
    // Step 3: Implement the read pointer logic
    always @(posedge rclk or negedge rrstn) begin
        // Step 3: Reset the read pointer when rrstn is low
        if (~rrstn) begin
            raddr_bin <= 'd0;
        end else if (!rempty && rinc) begin
            // Step 3: Increment the read pointer when rinc is high and rempty is low
            raddr_bin <= raddr_bin + 1'd1;
        end
    end
    
    // Step 4: Define the Gray code conversion
    wire [ADDR_WIDTH:0] waddr_gray;
    wire [ADDR_WIDTH:0] raddr_gray;
    reg [ADDR_WIDTH:0] wptr;
    reg [ADDR_WIDTH:0] rptr;
    
    // Step 4: Implement the Gray code conversion
    assign waddr_gray = waddr_bin ^ (waddr_bin >> 1);
    assign raddr_gray = raddr_bin ^ (raddr_bin >> 1);
    
    // Step 4: Update the Gray code pointers
    always @(posedge wclk or negedge wrstn) begin
        // Step 4: Reset the write Gray code pointer when wrstn is low
        if (~wrstn) begin
            wptr <= 'd0;
        end else begin
            // Step 4: Update the write Gray code pointer
            wptr <= waddr_gray;
        end
    end
    
    // Step 4: Update the read Gray code pointer
    always @(posedge rclk or negedge rrstn) begin
        // Step 4: Reset the read Gray code pointer when rrstn is low
        if (~rrstn) begin
            rptr <= 'd0;
        end else begin
            // Step 4: Update the read Gray code pointer
            rptr <= raddr_gray;
        end
    end
    
    // Step 5: Define the pointer buffers
    reg [ADDR_WIDTH:0] wptr_buff;
    reg [ADDR_WIDTH:0] wptr_syn;
    reg [ADDR_WIDTH:0] rptr_buff;
    reg [ADDR_WIDTH:0] rptr_syn;
    
    // Step 5: Implement the pointer buffer logic
    always @(posedge wclk or negedge wrstn) begin
        // Step 5: Reset the read pointer buffer when wrstn is low
        if (~wrstn) begin
            rptr_buff <= 'd0;
            rptr_syn <= 'd0;
        end else begin
            // Step 5: Update the read pointer buffer
            rptr_buff <= rptr;
            rptr_syn <= rptr_buff;
        end
    end
    
    // Step 5: Implement the pointer buffer logic
    always @(posedge rclk or negedge rrstn) begin
        // Step 5: Reset the write pointer buffer when rrstn is low
        if (~rrstn) begin
            wptr_buff <= 'd0;
            wptr_syn <= 'd0;
        end else begin
            // Step 5: Update the write pointer buffer
            wptr_buff <= wptr;
            wptr_syn <= wptr_buff;
        end
    end
    
    // Step 6: Implement the full and empty signals
    assign wfull = (wptr == {~rptr_syn[ADDR_WIDTH:ADDR_WIDTH-1], rptr_syn[ADDR_WIDTH-2:0]});
    assign rempty = (rptr == wptr_syn);
    
    // Step 7: Define the input and output connections
    wire wen;
    wire ren;
    
    // Step 7: Implement the input and output connections
    assign wen = winc & !wfull;
    assign ren = rinc & !rempty;
    
    // Step 7: Implement the address connections
    wire [ADDR_WIDTH-1:0] waddr;
    wire [ADDR_WIDTH-1:0] raddr;
    assign waddr = waddr_bin[ADDR_WIDTH-1:0];
    assign raddr = raddr_bin[ADDR_WIDTH-1:0];
    
    // Step 7: Instantiate the dual-port RAM module
    dual_port_RAM #(.DEPTH(DEPTH), .WIDTH(WIDTH)) dual_port_RAM(
        .wclk(wclk),
        .wenc(wen),
        .waddr(waddr),
        .wdata(wdata),
        .rclk(rclk),
        .renc(ren),
        .raddr(raddr),
        .rdata(rdata)
    );
    
    // Fix: Initialize the write and read pointers to 0
    initial begin
        waddr_bin <= 'd0;
        raddr_bin <= 'd0;
    end
    
    // Fix: Handle the case where the write or read pointer is equal to the maximum value
    always @(posedge wclk or negedge wrstn) begin
        if (waddr_bin == DEPTH) begin
            waddr_bin <= 'd0;
        end
    end
    
    always @(posedge rclk or negedge rrstn) begin
        if (raddr_bin == DEPTH) begin
            raddr_bin <= 'd0;
        end
    end
    
    // Fix: Add error handling for invalid input characters in the files
    // This is not possible in the design module, it should be handled in the testbench
    
    // Fix: Add error handling for not enough words in the files
    // This is not possible in the design module, it should be handled in the testbench
    
    // Fix: Check if the files exist and contain valid data before trying to read them
    // This is not possible in the design module, it should be handled in the testbench
endmodule