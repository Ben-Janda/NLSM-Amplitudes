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

* Abelian Z-integrals are defined as the sum over all permutations in the
* integration domain.

        Function perm;

        L [Z_X(1,2,3,4,5,6)] = perm(2,3,4,5,6) + perm(2,3,4,6,5) + perm(2,3,5,4,6) + perm(2,3,5,6,4)
                            + perm(2,3,6,4,5) + perm(2,3,6,5,4) + perm(2,4,3,5,6) + perm(2,4,3,6,5)
                            + perm(2,4,5,3,6) + perm(2,4,5,6,3) + perm(2,4,6,3,5) + perm(2,4,6,5,3)
                            + perm(2,5,3,4,6) + perm(2,5,3,6,4) + perm(2,5,4,3,6) + perm(2,5,4,6,3)
                            + perm(2,5,6,3,4) + perm(2,5,6,4,3) + perm(2,6,3,4,5) + perm(2,6,3,5,4)
                            + perm(2,6,4,3,5) + perm(2,6,4,5,3) + perm(2,6,5,3,4) + perm(2,6,5,4,3)
                            + perm(3,2,4,5,6) + perm(3,2,4,6,5) + perm(3,2,5,4,6) + perm(3,2,5,6,4)
                            + perm(3,2,6,4,5) + perm(3,2,6,5,4) + perm(3,4,2,5,6) + perm(3,4,2,6,5)
                            + perm(3,4,5,2,6) + perm(3,4,5,6,2) + perm(3,4,6,2,5) + perm(3,4,6,5,2)
                            + perm(3,5,2,4,6) + perm(3,5,2,6,4) + perm(3,5,4,2,6) + perm(3,5,4,6,2)
                            + perm(3,5,6,2,4) + perm(3,5,6,4,2) + perm(3,6,2,4,5) + perm(3,6,2,5,4)
                            + perm(3,6,4,2,5) + perm(3,6,4,5,2) + perm(3,6,5,2,4) + perm(3,6,5,4,2)
                            + perm(4,2,3,5,6) + perm(4,2,3,6,5) + perm(4,2,5,3,6) + perm(4,2,5,6,3)
                            + perm(4,2,6,3,5) + perm(4,2,6,5,3) + perm(4,3,2,5,6) + perm(4,3,2,6,5)
                            + perm(4,3,5,2,6) + perm(4,3,5,6,2) + perm(4,3,6,2,5) + perm(4,3,6,5,2)
                            + perm(4,5,2,3,6) + perm(4,5,2,6,3) + perm(4,5,3,2,6) + perm(4,5,3,6,2)
                            + perm(4,5,6,2,3) + perm(4,5,6,3,2) + perm(4,6,2,3,5) + perm(4,6,2,5,3)
                            + perm(4,6,3,2,5) + perm(4,6,3,5,2) + perm(4,6,5,2,3) + perm(4,6,5,3,2)
                            + perm(5,2,3,4,6) + perm(5,2,3,6,4) + perm(5,2,4,3,6) + perm(5,2,4,6,3)
                            + perm(5,2,6,3,4) + perm(5,2,6,4,3) + perm(5,3,2,4,6) + perm(5,3,2,6,4)
                            + perm(5,3,4,2,6) + perm(5,3,4,6,2) + perm(5,3,6,2,4) + perm(5,3,6,4,2)
                            + perm(5,4,2,3,6) + perm(5,4,2,6,3) + perm(5,4,3,2,6) + perm(5,4,3,6,2)
                            + perm(5,4,6,2,3) + perm(5,4,6,3,2) + perm(5,6,2,3,4) + perm(5,6,2,4,3)
                            + perm(5,6,3,2,4) + perm(5,6,3,4,2) + perm(5,6,4,2,3) + perm(5,6,4,3,2)
                            + perm(6,2,3,4,5) + perm(6,2,3,5,4) + perm(6,2,4,3,5) + perm(6,2,4,5,3)
                            + perm(6,2,5,3,4) + perm(6,2,5,4,3) + perm(6,3,2,4,5) + perm(6,3,2,5,4)
                            + perm(6,3,4,2,5) + perm(6,3,4,5,2) + perm(6,3,5,2,4) + perm(6,3,5,4,2)
                            + perm(6,4,2,3,5) + perm(6,4,2,5,3) + perm(6,4,3,2,5) + perm(6,4,3,5,2)
                            + perm(6,4,5,2,3) + perm(6,4,5,3,2) + perm(6,5,2,3,4) + perm(6,5,2,4,3)
                            + perm(6,5,3,2,4) + perm(6,5,3,4,2) + perm(6,5,4,2,3) + perm(6,5,4,3,2);


        id perm(?a) = Zint(1,?a,[p],1,2,3,4,5,6);

* Order alpha'^4 is enough for our purposes, but you can go up to order 7.

        #call BGexpand(4)

        bracket zeta2,zeta3,zeta5,zeta7;
        print +s -f;
	.end
