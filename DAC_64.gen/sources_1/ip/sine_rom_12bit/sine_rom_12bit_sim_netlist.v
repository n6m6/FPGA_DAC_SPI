// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2 (win64) Build 4029153 Fri Oct 13 20:14:34 MDT 2023
// Date        : Wed May 20 23:19:32 2026
// Host        : Nexora running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim {e:/vivado
//               project/DAC_64/DAC_64.gen/sources_1/ip/sine_rom_12bit/sine_rom_12bit_sim_netlist.v}
// Design      : sine_rom_12bit
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35tfgg484-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "sine_rom_12bit,blk_mem_gen_v8_4_7,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "blk_mem_gen_v8_4_7,Vivado 2023.2" *) 
(* NotValidForBitStream *)
module sine_rom_12bit
   (clka,
    wea,
    addra,
    dina,
    douta);
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME BRAM_PORTA, MEM_SIZE 8192, MEM_WIDTH 32, MEM_ECC NONE, MASTER_TYPE OTHER, READ_LATENCY 1" *) input clka;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA WE" *) input [0:0]wea;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA ADDR" *) input [9:0]addra;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DIN" *) input [11:0]dina;
  (* x_interface_info = "xilinx.com:interface:bram:1.0 BRAM_PORTA DOUT" *) output [11:0]douta;

  wire [9:0]addra;
  wire clka;
  wire [11:0]dina;
  wire [11:0]douta;
  wire [0:0]wea;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_rsta_busy_UNCONNECTED;
  wire NLW_U0_rstb_busy_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_dbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_sbiterr_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire [11:0]NLW_U0_doutb_UNCONNECTED;
  wire [9:0]NLW_U0_rdaddrecc_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [9:0]NLW_U0_s_axi_rdaddrecc_UNCONNECTED;
  wire [11:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [3:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;

  (* C_ADDRA_WIDTH = "10" *) 
  (* C_ADDRB_WIDTH = "10" *) 
  (* C_ALGORITHM = "1" *) 
  (* C_AXI_ID_WIDTH = "4" *) 
  (* C_AXI_SLAVE_TYPE = "0" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_BYTE_SIZE = "9" *) 
  (* C_COMMON_CLK = "0" *) 
  (* C_COUNT_18K_BRAM = "1" *) 
  (* C_COUNT_36K_BRAM = "0" *) 
  (* C_CTRL_ECC_ALGO = "NONE" *) 
  (* C_DEFAULT_DATA = "0" *) 
  (* C_DISABLE_WARN_BHV_COLL = "0" *) 
  (* C_DISABLE_WARN_BHV_RANGE = "0" *) 
  (* C_ELABORATION_DIR = "./" *) 
  (* C_ENABLE_32BIT_ADDRESS = "0" *) 
  (* C_EN_DEEPSLEEP_PIN = "0" *) 
  (* C_EN_ECC_PIPE = "0" *) 
  (* C_EN_RDADDRA_CHG = "0" *) 
  (* C_EN_RDADDRB_CHG = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_EN_SHUTDOWN_PIN = "0" *) 
  (* C_EN_SLEEP_PIN = "0" *) 
  (* C_EST_POWER_SUMMARY = "Estimated Power for IP     :     1.43485 mW" *) 
  (* C_FAMILY = "artix7" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_ENA = "0" *) 
  (* C_HAS_ENB = "0" *) 
  (* C_HAS_INJECTERR = "0" *) 
  (* C_HAS_MEM_OUTPUT_REGS_A = "1" *) 
  (* C_HAS_MEM_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_A = "0" *) 
  (* C_HAS_MUX_OUTPUT_REGS_B = "0" *) 
  (* C_HAS_REGCEA = "0" *) 
  (* C_HAS_REGCEB = "0" *) 
  (* C_HAS_RSTA = "0" *) 
  (* C_HAS_RSTB = "0" *) 
  (* C_HAS_SOFTECC_INPUT_REGS_A = "0" *) 
  (* C_HAS_SOFTECC_OUTPUT_REGS_B = "0" *) 
  (* C_INITA_VAL = "0" *) 
  (* C_INITB_VAL = "0" *) 
  (* C_INIT_FILE = "sine_rom_12bit.mem" *) 
  (* C_INIT_FILE_NAME = "sine_rom_12bit.mif" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_LOAD_INIT_FILE = "1" *) 
  (* C_MEM_TYPE = "0" *) 
  (* C_MUX_PIPELINE_STAGES = "0" *) 
  (* C_PRIM_TYPE = "1" *) 
  (* C_READ_DEPTH_A = "1024" *) 
  (* C_READ_DEPTH_B = "1024" *) 
  (* C_READ_LATENCY_A = "1" *) 
  (* C_READ_LATENCY_B = "1" *) 
  (* C_READ_WIDTH_A = "12" *) 
  (* C_READ_WIDTH_B = "12" *) 
  (* C_RSTRAM_A = "0" *) 
  (* C_RSTRAM_B = "0" *) 
  (* C_RST_PRIORITY_A = "CE" *) 
  (* C_RST_PRIORITY_B = "CE" *) 
  (* C_SIM_COLLISION_CHECK = "ALL" *) 
  (* C_USE_BRAM_BLOCK = "0" *) 
  (* C_USE_BYTE_WEA = "0" *) 
  (* C_USE_BYTE_WEB = "0" *) 
  (* C_USE_DEFAULT_DATA = "0" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_SOFTECC = "0" *) 
  (* C_USE_URAM = "0" *) 
  (* C_WEA_WIDTH = "1" *) 
  (* C_WEB_WIDTH = "1" *) 
  (* C_WRITE_DEPTH_A = "1024" *) 
  (* C_WRITE_DEPTH_B = "1024" *) 
  (* C_WRITE_MODE_A = "WRITE_FIRST" *) 
  (* C_WRITE_MODE_B = "WRITE_FIRST" *) 
  (* C_WRITE_WIDTH_A = "12" *) 
  (* C_WRITE_WIDTH_B = "12" *) 
  (* C_XDEVICEFAMILY = "artix7" *) 
  (* downgradeipidentifiedwarnings = "yes" *) 
  (* is_du_within_envelope = "true" *) 
  sine_rom_12bit_blk_mem_gen_v8_4_7 U0
       (.addra(addra),
        .addrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .clka(clka),
        .clkb(1'b0),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .deepsleep(1'b0),
        .dina(dina),
        .dinb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .douta(douta),
        .doutb(NLW_U0_doutb_UNCONNECTED[11:0]),
        .eccpipece(1'b0),
        .ena(1'b0),
        .enb(1'b0),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .rdaddrecc(NLW_U0_rdaddrecc_UNCONNECTED[9:0]),
        .regcea(1'b0),
        .regceb(1'b0),
        .rsta(1'b0),
        .rsta_busy(NLW_U0_rsta_busy_UNCONNECTED),
        .rstb(1'b0),
        .rstb_busy(NLW_U0_rstb_busy_UNCONNECTED),
        .s_aclk(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awid({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[3:0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_dbiterr(NLW_U0_s_axi_dbiterr_UNCONNECTED),
        .s_axi_injectdbiterr(1'b0),
        .s_axi_injectsbiterr(1'b0),
        .s_axi_rdaddrecc(NLW_U0_s_axi_rdaddrecc_UNCONNECTED[9:0]),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[11:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[3:0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_sbiterr(NLW_U0_s_axi_sbiterr_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb(1'b0),
        .s_axi_wvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .shutdown(1'b0),
        .sleep(1'b0),
        .wea(wea),
        .web(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2023.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
jLV29U0rrfMIZhYJzdoUrPoqB9eHQ5NXmWyCdqnN3Wgm+GU4C3zthrN1m4QGiaj0thPCIynZbX+0
7yjtkv+T5ByJ6NhiofAwWseGLvPXlYu6ERAPvi4SAYpF2VUqQHtPAbPmnPubGdDRgIEpeobF7hsz
rEcpEru1pyiScUriyuo=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
vsoizVrOONWw/DhjRLEYrtRmtji+Ok63CbpSg/l9VnoKAi8tAzqRbQ57atGB2N6IGGbKHkbK2Uzh
EHgWvYZeyt4hE+bpQX91vc9PNxfjQMGzPoFD3jCWk30EmEk+AND39eWx+DhJ8xhFuucoOQ2GwyAk
B+Mjs15naPE7DvlHel8hnD4dfSdYhGKp96oozu8JeBto8aHG6poOuYkxSwaut7NCI+mabCkMxtMp
RrydgmRuTvhRTbJMyx5CxFSZTRDrS5aU1vaRlnMiqKCI7g2KY9pemYaJsFeVodBuo6IyKGynyEhs
wr+VtUhQDtaVhMkwB95WwmMoDk9F2L5Au1I+TQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
W081dPMCWhKs5YlQD7n3zvf7+PTcnb8eFWxoVs8+zHLkxDMA1klITbsfztGYvJFce8Yao5XQLLqZ
oUE5Pq2arq+zwICFUcLjdMsmP1WmL82znHOPHm83zNwrxWMloHkySAqzFbgJeHa973uZqj0M8ydc
sYmzCYVlGVjt0QX0xqA=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Zpc3MmdLWaVOv+S4z2POuoyslYoAbWc+Npxq2UyQRtDwf566IId3uwAetolMAgfLo/G3ezuSOXMn
8NznS37h9XvmVrxA50SAux68P87WgkLtiUYqM3CMBKkxNlZ/TR8WzTuQyFdvzkOE9lp8HC7LXnk5
RDsnOM+su46FW7ysY01COslo9Xc7rhs6WFqx29+Xcqk8+ZMLSzaJfuwZdNmJFS3Q1vhlq3ZeYqMl
wMieB731KsPxjxp7VKNHpTbgFryC2isqc4ohBDOt52M/Bz4B/rIpFeHfZ7X3jWSiKtSuBsDN2NXf
EMjfAT248dlK7NxJ+NBNPhS5sLxTiGyQhta57A==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
rPMYqnkKhJKV1wltOfDrKos9ZbucaoX3WGTuqsdLkGpcKObzslHBwlGrKtWV7bZYmS2SM+QuEMfa
CE+tCUdsSiprp+n5BuSQlJa6BJ8mlqccjoo/JLw2QEmUhyMXQ3TLGomGGoZdeTmMPXhUBAOyLPea
Ddc8mgtTN8Kpy117GOTXDKP+IKJqW01fLrPJpgEhFiJCbyElLgtCRWmI94gX+y4XNVS0Cd1YwNw6
4nHgnEdC7fXARDKcYO3VsWC/pdzPQgursXloNLrVYa6i2xr+8E1V0+nSWwNYQZP7XUIVqXKMU8Ea
bT4acXrRCF/5tJJ5B9JparYI0zxXSbaakn1dIw==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2022_10", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
mfroTgL8g2pyIXQ/mGO9YHm19cd5mOlJ++qpusOYeVxGmkIhvF4aKx+AyIUz2yGGAeCtOzIasHty
pyqKgZhibSqxcpHgR0m6GOxXXOXJiHaK8NzxUzXeRJovcBI/WjtDhXeb1LRMI1J97jVBtJPJQH0Y
fGOD7jWvkvQwxnrZdyLp6kPWgSIcavHHDbO7iJv4gnyGp6W3/FCDo2RKWNLoW+SNjSdLZ6YRP8a+
ldaGU8TYvJ03KWlmik7repuN6AwxCjg2KeQ+x1sBAEXzROXomuSbvX3ZAo8UiIKAQY1SJumHLG3L
QI/S4Wbl1Hz6LDTsttMwP480gq6+tb6s1E4oWw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QJIabgm8dx/gVHbOQFwt8maOKVHFgkpZTPR6dzD8fqoGo9M9oGPTqBqchtPZWgv2UYFF2KEUSlV4
L3SDXBKrLs+NsAVTcICaEMiEi6j82zj/C1LsPkQfS8RLrg0ab8lbDMb5YqJ7lkHs3iM65x2iN1Mf
66cTgCbkAdl3rDpab75btpTQt5ZKiq5CSY3RZfyIW0uWbTGTELm6liuRKM9+K8BQwTU7A+FFFQBA
/9eJwQYzNNA/iwoYJ2WTPd6pBlzXriNLu9M+/2bYicNBSuH1PBR9v2ESrTB6k7EiV1zvBXV9NuG/
sFt4MumWMuSNwP2W38bQATxxW/l0IrmaXGOC/w==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
lhKf/Vgj6pHpme1ji4HVe36BU8pMkam/2I9lFeyOiBnIbzgdEGfLJBcEvkL33A7s0hxa6LFbHnkT
upgMpPjmIghBz3xUQ13vpiY152thFec6qvlcdg1r+GTmnBOSFl6g/OfZ3eFUhfsve6ZjQHpXnKFo
a55hN2+eP1EG9+VxGeM7XkHaeFhEIry52qtnmg072KEFIwRiGs2d/TJ4AqupuIdIiP1kTN9k+oqa
2ta1vdtqPY0dDHqrf+5YSd0CejkhQeCqg/bauLP3755SwdOPRgooG5ANT8hUpTiFMFXtU+GC9NSp
evJtMHUy1NbgMmhFHO+w3URLEdjSaBxZPD7YLdWkF65jY526tJzoek+BzEKoBaGfCaY7O1nHKXm+
89k3rPUy0Xo4/0nHpno+N/Db09heJPbnGsCwN/l+KnR6Lz8kvWziBjZe0ijOkKI+T12y3T1VeOtY
H/aqtNlQt1mhFwrbw6ezaAiDPVbCQXnly6b4tbb8+nFsxWOGIGAfLozB

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PNsQ8uEcQYrl+GaDuBaq1tQ5br5aAdaqHnyrc0NVu/JnQUk53jaiLx8Oz5fNACvWelUUk2/C+P5I
b2rbU1bb/dC6TqC5J1N0yoMYRYw58u4Lrl8Kgqgt9Rlph5Qgzzfxp+oblXF/pO4mRyAXpZhpNkFT
0Ar9BUtPOTOtJ9/g53SRnZ6GjxzfeD+25J4fcXBNo2gCTgUkwiLSsJRwTB/cJmn+dZPwPdIOHEP9
TkfDK+OrbLYO3T+DFBTCMRNH2NB1J9sc5s+nPU8iYnjgPTo6HoGW+LIlCz6yNJMZzJzoeW708utc
0fJXkT7vLDVh7olvy3V9AAY8Do0YR1kiZlhVhQ==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
zAz8RnGHFebkJFAS+gjC+mXHW7m7We+JgSmIz15mS01u/4+9Ng0sJfkeXOClmVPTQ2Mp2Yuv6/6f
ehzUTcANilWsqLM6Q1FToCPNX/NTqodlcHirGM7b5R9yevouNT/aqH12nmbunBQmBHmehNutdCjG
r6Z7kZgeZ2ZE7MMOF0rTy1XHEPkqgMNTRoS8R/pPWPTW4/j+bn3aJj0Q/fTz4Gi3mbSUKWs2fREQ
UKiuolNJkN6DiDvhlVYHUyytXNJG44ikmBXehoQQRLapkYaxnQmMRT1ok9uY6pKoy71CtvJ3Mt2x
EQv1GU2i4qQyAOwa0mkEohWXduicU6tDz3zQwQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
TK3eE9V+v1z2P1KjG4GrjhA1n3qDOpNzLGXdtjnjhF0QBFPSuhC+nmNqTPOb3p2a9r5KD0miY3Cd
+KpjH6Ao09E2/LD2Go4aLQh6vP+9BldlSKEwCGfx2NjBQrXWVH21lQR7IRjOvyTOclpd7SgtUJLw
dvebETyLiKr9C6RfnIBeptuCA3iJlXfwkh6I0JfzD5WBizQkotioZmmrXv5105pCXQ4Ta1WThFsA
2ll9dZeSjEDHUxxhfyfjryv9m4VL89ZDU/rGITsdptwB1BC1jLqmPDymY05lyECnjA6NIR5GGfI4
K2y2f4GfikKoN5r9IOvFzw963Wm82ZZPtXOKGg==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 18912)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
