module seven_seg_decoder(
    input wire [2:0] num,
    output reg [6:0] seg
);

    always @(*) begin
        case (num)
            3'd0: seg = 7'b1111110;
            3'd1: seg = 7'b0110000;
            3'd2: seg = 7'b1101101;
            3'd3: seg = 7'b1111001;
            3'd4: seg = 7'b0110011;
            3'd5: seg = 7'b1011011;
            3'd6: seg = 7'b1011111;
            default: seg = 7'b0000000;
        endcase
    end

endmodule