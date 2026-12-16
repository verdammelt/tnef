TESTS		=	one-file.test rtf.test two-files.test 		\
			missing-filenames.test long-filename.test 	\
			data-before-name.test MAPI_OBJECT.test 		\
			MAPI_ATTACH_DATA_OBJ.test triples.test 		\
			body.test multi-name-property.test 		\
			garbage-at-end.test multi-value-attribute.test  \
			unicode-mapi-attr.test unicode-mapi-attr-name.test \
			illegal-file-name.test
XFAIL_TESTS	=

AM_TESTS_ENVIRONMENT	=	TNEF=$(top_builddir)/src/tnef; export TNEF;

CLEANFILES	=	*.output *.diff *.error

clean-local:
	rm -rf *.dir

EXTRA_DIST	=	$(TESTS) file-util.sh

SUBDIRS		=	baselines datafiles
