if fail = LoadPackage("AutoDoc", ">= 2022.07.10") then
    Error("AutoDoc 2022.07.10 or newer is required");
fi;
AutoDoc(rec(
    scaffold := rec(
        TitlePage := false,
        includes := [ "chapters.xml" ],
        bib := "floatbib.xml",
    ),
    gapdoc := rec( LaTeXOptions := rec( InputEncoding := "latin1" ) ),
));
