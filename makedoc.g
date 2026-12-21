if fail = LoadPackage("AutoDoc", ">= 2022.07.10") then
    Error("AutoDoc 2022.07.10 or newer is required");
fi;
AutoDoc(rec(
    scaffold := rec(
        # Subtitle, author and date come from PackageInfo.g.
        TitlePage := rec(
            Title := "Floating-point numbers",
            Version := "Version &Version;",
            Abstract := """
  This document describes the package <Package>float</Package>, which
  implements arbitrary-precision floating-point numbers in &GAP;.
  <P/>
  For comments or questions on <Package>float</Package>, please contact
  the author.
  <P/>
  The package homepage is <URL>https://gap-packages.github.io/float/</URL>.
""",
            Copyright := "&copyright; 2011-2021 by Laurent Bartholdi",
            Acknowledgements := """
  Part of this work was supported by the
  "Swiss National Science Foundation (SNSF)", the
  "German Research Foundation (DFG)", and the Courant Research Centre
  "Higher Order Structures" of the University of Göttingen.
""",
        ),
        includes := [ "chapters.xml" ],
        bib := "floatbib.xml",
    ),
    gapdoc := rec( LaTeXOptions := rec( InputEncoding := "latin1" ) ),
));
