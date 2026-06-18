module mux3_1 (
    input  wire [7:0] a, // 8位数据输入 a
    input  wire [7:0] b, // 8位数据输入 b
    input  wire [7:0] c, // 8位数据输入 c
    input  wire [1:0] s, // 2位选择输入 s
    output reg  [7:0] y  // 8位数据输出 y (使用 reg 类型以便在 always 块中赋值)
);

    // 组合逻辑电路，敏感列表使用 * 代表所有输入变化都会触发
    always @(*) begin
        case (s)
            2'b00: y = a;       // 当 S 为 00 时，输出 a
            2'b01: y = b;       // 当 S 为 01 时，输出 b
            2'b10: y = c;       // 当 S 为 10 时，输出 c
            default: y = a;     // 处理 "其它组合" (即 11)，输出 a
        endcase
    end

endmodule