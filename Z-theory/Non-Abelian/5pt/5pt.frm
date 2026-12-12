*
* This program computes the alpha' expansion of disk integrals
* using the method described in 1609.07078. The procedures that
* do all the work are in the file BGap.h
*
        Format 250;
        Off statistics;

        #include- BGap.h

* left/right are the integration domain/integrand
* modify accordingly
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

* the number here is the alpha' order (allowed range 1,...,7)
* If you want the field theory limit, set it to 1
        #call BGexpand(2)

        bracket zeta2,zeta3,zeta5,zeta7;
        print +s -f;
	.end
