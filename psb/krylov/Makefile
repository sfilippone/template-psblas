TOP=../..
include $(TOP)/Make.inc

TYPED_SRC=psb_skrylov_mod.f90 psb_dkrylov_mod.f90 psb_ckrylov_mod.f90 psb_zkrylov_mod.f90
MEX_SRC=$(TYPED_SRC:%krylov_mod.f90=%mex_mod.f90)
UMBRELLA_SRC=psb_krylov_mod.f90 psb_mex_mod.f90
FSRC=$(UMBRELLA_SRC) $(TYPED_SRC) $(MEX_SRC)

.PHONY: src cpy clean
src: $(FSRC)
	$(MAKE) -C impl src

cpy: src
	$(TOP)/cpy.sh $(TOP) $(TARGET)/krylov $(FSRC)
	$(MAKE) -C impl cpy

$(UMBRELLA_SRC): %.f90: %.p90
	cp $< $@

$(TYPED_SRC): psb_%krylov_mod.f90: Xkrylov_mod.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

$(MEX_SRC): psb_%mex_mod.f90: Xmex_mod.p90 $(TOP)/%.sed
	sed -f $(word 2,$^) $< > $@

clean:
	$(RM) $(FSRC)
	$(MAKE) -C impl clean
