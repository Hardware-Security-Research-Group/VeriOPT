module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    always @(*) begin
        // Step 1a: Set default value for shut_off_computer
        shut_off_computer = 0;
        
        // Step 2a: Implement logic for shut_off_computer
        if (cpu_overheated)
            shut_off_computer = 1;
    end

    always @(*) begin
        // Step 1b: Set default value for keep_driving
        keep_driving = 0;
        
        // Step 2b: Implement logic for keep_driving
        if (~arrived)
            keep_driving = ~gas_tank_empty;
    end

endmodule