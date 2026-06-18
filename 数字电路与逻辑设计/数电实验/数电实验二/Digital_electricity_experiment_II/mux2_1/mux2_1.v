module mux2_1 (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       s,
    output reg  [7:0] y  // 在always块中赋值，输出必须声明为reg类型
);

    // 组合逻辑电路，敏感列表包含所有输入
    always @(*) begin
        if (s == 1'b1) begin
            y = b;  // 当 s=1 时，输出 b
        end
        else begin
            y = a;  // 当 s=0 时，输出 a
        end
    end

endmodule