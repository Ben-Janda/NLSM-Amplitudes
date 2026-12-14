*
* This program computes the alpha' expansion of disk integrals
* using the method described in 1609.07078. The procedures that
* do all the work are in the file BGap.h.
*
* To make these programs work, you need to have the BGap package
* in the directory Z-theory/BGap. You can get it from the link
* https://repo.or.cz/BGap.git
* Authors of BGap are: Carlos R. Mafra and Oliver Schlotterer.
*
* All .frm files contained in Z-theory directory could be run at
* once by executing the script Z-theory/run_all.sh.
*

        Format 250;
        Off statistics;

        #include- BGap.h

* Left/right are the integration domain/integrand permutations.
* Modify accordingly.

        L [Zint(1,2,3,4,5,[p],1,2,3,4,5)] = Zint(1,2,3,4,5,[p],1,2,3,4,5);
        L [Zint(1,2,3,4,5,[p],1,2,3,5,4)] = Zint(1,2,3,4,5,[p],1,2,3,5,4);
        L [Zint(1,2,3,4,5,[p],1,2,4,3,5)] = Zint(1,2,3,4,5,[p],1,2,4,3,5);
        L [Zint(1,2,3,4,5,[p],1,2,4,5,3)] = Zint(1,2,3,4,5,[p],1,2,4,5,3);
        L [Zint(1,2,3,4,5,[p],1,2,5,3,4)] = Zint(1,2,3,4,5,[p],1,2,5,3,4);
        L [Zint(1,2,3,4,5,[p],1,2,5,4,3)] = Zint(1,2,3,4,5,[p],1,2,5,4,3);
        L [Zint(1,2,3,4,5,[p],1,3,2,4,5)] = Zint(1,2,3,4,5,[p],1,3,2,4,5);
        L [Zint(1,2,3,4,5,[p],1,3,2,5,4)] = Zint(1,2,3,4,5,[p],1,3,2,5,4);
        L [Zint(1,2,3,4,5,[p],1,3,4,2,5)] = Zint(1,2,3,4,5,[p],1,3,4,2,5);
        L [Zint(1,2,3,4,5,[p],1,3,4,5,2)] = Zint(1,2,3,4,5,[p],1,3,4,5,2);
        L [Zint(1,2,3,4,5,[p],1,3,5,2,4)] = Zint(1,2,3,4,5,[p],1,3,5,2,4);
        L [Zint(1,2,3,4,5,[p],1,3,5,4,2)] = Zint(1,2,3,4,5,[p],1,3,5,4,2);
        L [Zint(1,2,3,4,5,[p],1,4,2,3,5)] = Zint(1,2,3,4,5,[p],1,4,2,3,5);
        L [Zint(1,2,3,4,5,[p],1,4,2,5,3)] = Zint(1,2,3,4,5,[p],1,4,2,5,3);
        L [Zint(1,2,3,4,5,[p],1,4,3,2,5)] = Zint(1,2,3,4,5,[p],1,4,3,2,5);
        L [Zint(1,2,3,4,5,[p],1,4,3,5,2)] = Zint(1,2,3,4,5,[p],1,4,3,5,2);
        L [Zint(1,2,3,4,5,[p],1,4,5,2,3)] = Zint(1,2,3,4,5,[p],1,4,5,2,3);
        L [Zint(1,2,3,4,5,[p],1,4,5,3,2)] = Zint(1,2,3,4,5,[p],1,4,5,3,2);
        L [Zint(1,2,3,4,5,[p],1,5,2,3,4)] = Zint(1,2,3,4,5,[p],1,5,2,3,4);
        L [Zint(1,2,3,4,5,[p],1,5,2,4,3)] = Zint(1,2,3,4,5,[p],1,5,2,4,3);
        L [Zint(1,2,3,4,5,[p],1,5,3,2,4)] = Zint(1,2,3,4,5,[p],1,5,3,2,4);
        L [Zint(1,2,3,4,5,[p],1,5,3,4,2)] = Zint(1,2,3,4,5,[p],1,5,3,4,2);
        L [Zint(1,2,3,4,5,[p],1,5,4,2,3)] = Zint(1,2,3,4,5,[p],1,5,4,2,3);
        L [Zint(1,2,3,4,5,[p],1,5,4,3,2)] = Zint(1,2,3,4,5,[p],1,5,4,3,2);

* Order alpha'^2 is enough for our purposes, but you can go up to order 7.

        #call BGexpand(2)

        bracket zeta2,zeta3,zeta5,zeta7;
        print +s -f;
	.end
