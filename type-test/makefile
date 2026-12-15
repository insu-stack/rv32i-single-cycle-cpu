###############################
# makefile : VCS, SIMV, VERDI
###############################

EXSRC		= ./rtl/*.sv
TBSRC		= ./tb/*.sv
PKGSRC  = ./rtl/pkg/*.sv
VERB    = UVM_MEDIUM
#time_out 1000nsec
TIMEOUT	=1000000
#=============================
# VCS compile option definition
# =============================

VCS_OPT	 = -full64 -sverilog -timescale=1ns/1ps -debug_access+all
VCS_OPT		+= -kdb -lca
VCS_OPT		+= -l comp.log
# UVM_OPT		= -ntb_opts uvm-1.2
#------------------------------
#SIM_OPT = +UVM_VERBOSITY=$(VERB)
SIM_OPT	+= -l sim.log

#===============================
# RUN OPT
# ==============================
RUN_OPT	= +UVM_TIMEOUT=$(TIMEOUT),NO
RUN_OPT += +UVM_CONFIG_DB_TRACE

#===============================
# VERDI OPT
# ==============================
VERDI_UVM = +UVM_VERDI_TRACE=UVM=AWARE+HIER_TR_RECORD +UVM_LOG_RECORD

#===============================
# make option
# ==============================
all : comp sim

generate_f:
	find -path $(PKGSRC) -name "*.sv" -print > pkg.f
	cat pkg.f >files.f
	find $(EXSRC) $(TBSRC) -prune -path $(PKGSRC) -o -name "*.sv" -print >> files.f

comp: generate_f
	vcs $(VCS_OPT) -f files.f -o simv

sim:
	./simv $(SIM_OPT)

verdi:
	verdi -dbdir.simv.daidir -ssf wave.fsdb -nologo

UVM :
	./simv -gui=verdi $(RUN_OPT) $(VERDI_UVM) -l run.log &

clean:
			rm -rf simv simv.daidir csrc ucli.key vc_hdrs.h files.f pkg.f
			rm -rf *.fsdb *.log novas* verdiLog

.PHONY: all comp sim verdi clean
