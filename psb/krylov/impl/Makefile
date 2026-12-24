TOP=../../..
include $(TOP)/Make.inc

KRYLOV_SRC=psb_skrylov_impl.f90 psb_dkrylov_impl.f90 psb_ckrylov_impl.f90 psb_zkrylov_impl.f90
BLOCK_SRC=$(KRYLOV_SRC:%krylov_impl.f90=%blockkrylov_impl.f90)
EXTENDED_SRC=$(KRYLOV_SRC:%krylov_impl.f90=%extended_krylov_impl.f90)
EXTENDED_BLOCK_SRC=$(KRYLOV_SRC:%krylov_impl.f90=%extended_blockkrylov_impl.f90)
MEX_SRC=$(KRYLOV_SRC:%krylov_impl.f90=%mex_impl.f90)
BLOCK_MEX_SRC=$(MEX_SRC:%mex_impl.f90=%blockmex_impl.f90)
EXTENDED_MEX_SRC=$(MEX_SRC:%mex_impl.f90=%extended_mex_impl.f90)
BLOCKEXTENDED_MEX_SRC=$(MEX_SRC:%mex_impl.f90=%blockextended_mex_impl.f90)
FSRC=$(KRYLOV_SRC) $(BLOCK_SRC) $(EXTENDED_SRC) $(EXTENDED_BLOCK_SRC) \
     $(MEX_SRC) $(BLOCK_MEX_SRC) $(EXTENDED_MEX_SRC) $(BLOCKEXTENDED_MEX_SRC)

.PHONY: src cpy clean
src: $(FSRC)

cpy: src
	$(TOP)/cpy.sh $(TOP) $(TARGET)/krylov/impl $(FSRC)

$(KRYLOV_SRC): psb_%krylov_impl.f90: Xkrylov_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(BLOCK_SRC): psb_%blockkrylov_impl.f90: Xblockkrylov_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(EXTENDED_SRC): psb_%extended_krylov_impl.f90: Xextended_krylov_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(EXTENDED_BLOCK_SRC): psb_%extended_blockkrylov_impl.f90: Xextended_blockkrylov_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(MEX_SRC): psb_%mex_impl.f90: Xmex_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(BLOCK_MEX_SRC): psb_%blockmex_impl.f90: Xblockmex_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(EXTENDED_MEX_SRC): psb_%extended_mex_impl.f90: Xextended_mex_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(BLOCKEXTENDED_MEX_SRC): psb_%blockextended_mex_impl.f90: Xblockextended_mex_impl.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

clean:
	$(RM) $(FSRC)
