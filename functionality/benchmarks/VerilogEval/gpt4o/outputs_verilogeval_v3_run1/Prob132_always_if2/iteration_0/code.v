module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    // Step 2: Implement logic for shut_off_computer
    always @(*) begin
        if (cpu_overheated)
            shut_off_computer = 1;  // If cpu_overheated is high, shut_off_computer is set to 1
        else
            shut_off_computer = 0;  // Otherwise, shut_off_computer is set to 0
    end

    // Step 3: Implement logic for keep_driving
    always @(*) begin
        if (~arrived)
            keep_driving = ~gas_tank_empty;  // If not arrived, keep_driving depends on gas_tank_empty
        else
            keep_driving = 0;  // Otherwise, keep_driving is set to 0
    end

endmodule