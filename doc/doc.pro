DOXYGEN_BIN=doxygen

QT -= gui

QMAKE_EXTRA_TARGETS += doc
doc.target = doc
isEmpty(DOXYGEN_BIN) {
    doc.commands = @echo "Unable to detect doxygen in PATH"
} else {
    doc.commands = @$${DOXYGEN_BIN} Doxyfile;
}
doc.depends = FORCE

PRE_TARGETDEPS += doc
QMAKE_EXTRA_TARGETS = doc

# work around newer qmake versions not able to install wildcard names
install_docs.path = /usr/share/doc/
install_docs.extra = cp -r $$PWD/html $(INSTALL_ROOT)$$install_docs.path/sync-app-doc
install_docs.depends = doc

INSTALLS += install_docs
