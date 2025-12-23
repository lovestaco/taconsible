.PHONY: install-zotero

install-zotero:
	LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8 ansible-playbook -i localhost, -c local install-zotero.yml --ask-become-pass

