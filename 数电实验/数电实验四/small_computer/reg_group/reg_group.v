module reg_group (
    input        we, clk,
    input  [1:0] sr, dr,
    input  [7:0] i,
    output [7:0] s, d
);
    reg [7:0] R0 = 8'h01, R1, R2, R3 = 8'h07; 

    assign s = (sr==0)? R0 : (sr==1)? R1 : (sr==2)? R2 : R3;
    assign d = (dr==0)? R0 : (dr==1)? R1 : (dr==2)? R2 : R3;

    always @(negedge clk) begin
        if (we) begin
            case (dr)
                2'b00: R0 <= i;
                2'b01: R1 <= i;
                2'b10: R2 <= i;
                2'b11: R3 <= i;
            endcase
        end
    end
endmodule