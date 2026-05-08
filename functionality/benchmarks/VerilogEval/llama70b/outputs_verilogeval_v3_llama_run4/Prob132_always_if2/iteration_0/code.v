module TopModule (
  input      cpu_overheated,
  output reg shut_off_computer,
  input      arrived,
  input      gas_tank_empty,
  output reg keep_driving
);

  // Step 1: Declare the module TopModule with the required ports
  // No code needed here, already done above

  // Step 2: Declare the registers shut_off_computer and keep_driving
  // Already done above as output reg

  // Step 3: Implement the always block for shut_off_computer
  always @(*) begin
    // Step 3a: Set shut_off_computer to 1 when cpu_overheated is true
    // Step 3b: Reset shut_off_computer to 0 when cpu_overheated is false
    shut_off_computer = cpu_overheated;
  end

  // Step 4: Implement the always block for keep_driving
  always @(*) begin
    // Step 4a: Set keep_driving to ~gas_tank_empty when arrived is false
    // Step 4b: Reset keep_driving to 0 when arrived is true
    keep_driving = ~arrived && ~gas_tank_empty;
  end

  // Step 5: Verify that the new module correctly implements the desired behavior and fixes the bug
  // No code needed here, already implemented above

endmodule