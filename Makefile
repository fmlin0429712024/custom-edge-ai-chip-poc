.PHONY: test synth area

test:
	python3 model/scorer.py
	mkdir -p build
	iverilog -g2012 -o build/tb.vvp rtl/scorer.sv tb/tb_scorer.sv
	vvp -N build/tb.vvp

synth:
	yosys -q -p "read_verilog -sv rtl/scorer.sv; synth -top scorer; tee -o /dev/stdout stat"

area:
	./scripts/area.sh
