EXTRA_DIST	=	help.test help.baseline			\
			version.test version.baseline		\
			basic.test basic.baseline		\
			body.test body.baseline			\
			debug.test debug.baseline		\
			list.test list.baseline			\
			verbose.test verbose.baseline		\
			overwrite.test overwrite.baseline	\
			directory.test directory.baseline	\
			maxsize.test maxsize.baseline		\
			use-path.test use-path.baseline		\
			interactive.test interactive.test	\
			test.tnef AUTHORS.baseline 		\
			message.html.baseline 			\
			body-test.html.baseline			\
			rtf-test.rtf.baseline			\
			triples-test.txt.baseline		\
			triples-test-2.txt.baseline		\
			triples-test-2.rtf.baseline             \
			mime-types.test mime-types.baseline     \
			stdin.test stdin.baseline               \
			body-pref.test				\
			mime-strings.test mime-strings.baseline

TESTS		=	help.test version.test basic.test debug.test 	\
			list.test verbose.test overwrite.test 		\
			directory.test maxsize.test			\
			body.test mime-types.test			\
			stdin.test body-pref.test mime-strings.test	\
			use-path.test
#			interactive.test

XFAIL_TESTS	=	interactive.test

AM_TESTS_ENVIRONMENT	=	TNEF=$(top_builddir)/src/tnef; export TNEF;

CLEANFILES	=	*.output *.diff AUTHORS AUTHORS.1 AUTHORS.2

clean-local:
	rm -rf test-dir *.dir

