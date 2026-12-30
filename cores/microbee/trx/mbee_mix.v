// The Microbee core's sound mix (0.4.7). Two steps, because the machine and the BeeTalker sit in different modules:
//   mbee_mix      in rtl/microbee_core.v: speaker, tape, BeeThoven and SN76489
//   mbee_mix_out  in trx/mbee_core.v:     + the BeeTalker
// The sum is 18 bits wide in the scale of a 16-bit sample, and nothing is limited here: the speaker at rest and the BeeThoven at rest are
// constant levels that would use up the range on one side. trx/mbee_audio.v takes them out first and limits after that.
// Levels: a sound chip at full reaches +-24480 (up to 0.4.5 a quarter of that, in 0.4.6 half), the speaker +-12000. The chips stand above the
// speaker because music on them seldom comes near their full level, while the speaker is always at its own.
// Written for this project (TREX).
`timescale 1ns / 1ps
module mbee_mix (
    input  wire               speaker,       // PIO port B bit 6
    input  wire               tape_on,       // a tape runs and its sound is switched on
    input  wire               cass_in,
    input  wire               bt_en,
    input  wire        [15:0] bt,            // the BeeThoven, 0 .. 6120
    input  wire signed [15:0] sn,            // the SN76489, +-3060
    output wire signed [17:0] audio          // at most +-(12000 + 1500 + 24480 + 24480) = +-62460
);
    wire signed [17:0] spk_level  = speaker ? 18'sd12000 : -18'sd12000;
    wire signed [17:0] tape_level = tape_on ? (cass_in ? 18'sd1500 : -18'sd1500) : 18'sd0;
    wire signed [17:0] bt_level   = bt_en ? $signed({2'b00, bt[12:0], 3'b000}) - 18'sd24480 : 18'sd0;
    wire signed [17:0] sn_level   = {sn[14:0], 3'b000};
    assign audio = spk_level + tape_level + bt_level + sn_level;
endmodule

module mbee_mix_out (
    input  wire               clk,
    input  wire signed [17:0] machine,       // mbee_mix, at most +-62460
    input  wire signed [15:0] talker,        // the BeeTalker, +-6120
    output reg  signed [17:0] mix = 18'sd0   // at most +-86940
);
    wire signed [17:0] tk_level = {talker, 2'b00};
    always @(posedge clk) mix <= machine + tk_level;
endmodule
