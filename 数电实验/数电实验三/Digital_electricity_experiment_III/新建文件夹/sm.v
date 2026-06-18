module sm (
    input  wire clk,    // 时钟信号
    input  wire sm_en,  // 使能信号
    output reg  sm      // 1位输出 (SM状态)
);

    // 根据表2备注：sm 初始值为 0
    initial begin
        sm = 1'b0;
    end

    // 根据表2功能：
    // 触发条件：clk 下降沿 (negedge)
    // 逻辑：当 sm_en 为 1 时，sm 取反
    always @(negedge clk) begin
        if (sm_en == 1'b1) begin
            sm <= ~sm;  // 取反操作：0变1，1变0
        end
        // 如果 sm_en 为 0，保持原值（隐含逻辑）
    end

endmodule