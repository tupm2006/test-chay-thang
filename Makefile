BOARD = tangnano9k
FAMILY = GW1N-9C
DEVICE = GW1NR-LV9QN88PC6/I5

SRC_FILE = test_chay_thang.v
PROJECT = test_chay_thang

all: $(PROJECT).fs

$(PROJECT).json: $(SRC_FILE)
	yosys -p "read_verilog $(SRC_FILE); synth_gowin -top Test_Chay_Thang -json $(PROJECT).json"

$(PROJECT)_pnr.json: $(PROJECT).json pins.cst
	nextpnr-himbaechel --json $(PROJECT).json --write $(PROJECT)_pnr.json --device $(DEVICE) --vopt family=$(FAMILY) --vopt cst=pins.cst

$(PROJECT).fs: $(PROJECT)_pnr.json
	gowin_pack -d $(FAMILY) -o $(PROJECT).fs $(PROJECT)_pnr.json

load: $(PROJECT).fs
	openFPGALoader -b $(BOARD) $(PROJECT).fs

flash: $(PROJECT).fs
	openFPGALoader -b $(BOARD) -f $(PROJECT).fs

clean:
	rm -f *.json *.fs work-obj93.cf
