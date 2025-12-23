Zotero Ansible Role
===================

An Ansible role to install Zotero on Linux Mint and other Debian-based distributions using the official Debian repository method.

Requirements
------------

- Ansible 2.1 or higher
- Debian-based Linux distribution (Linux Mint, Ubuntu, etc.)
- sudo/root access for package installation
- curl (for repository setup)

Role Variables
--------------

### Default Variables (defaults/main.yml)

- `zotero_install_method`: Installation method to use. Options:
  - `"deb_repo"` (default): Install via Debian repository
  - `"tarball"`: Install from official tarball (future implementation)
- `zotero_install_path`: Installation path for tarball method (default: `/opt/zotero`)
- `zotero_enable_backup`: Enable backup functionality (default: `false`, future feature)
- `zotero_enable_dark_theme`: Enable dark theme installation (default: `false`, future feature)
- `zotero_user`: User for desktop file creation (default: current user)

### Internal Variables (vars/main.yml)

- `zotero_repo_install_script`: URL to repository installation script
- `zotero_package_name`: Package name (`zotero`)
- `zotero_tarball_url`: Official tarball download URL (for future use)
- `zotero_desktop_file`: Desktop file name

Dependencies
------------

None.

Example Playbook
----------------

Basic usage:

```yaml
- hosts: localhost
  connection: local
  become: yes
  roles:
    - roles/zotero
```

With custom variables:

```yaml
- hosts: localhost
  connection: local
  become: yes
  roles:
    - role: roles/zotero
      vars:
        zotero_enable_backup: true
        zotero_enable_dark_theme: true
```

Using Make:

```bash
make install-zotero
```

Installation Method
-------------------

The role uses the Debian repository method by default, which:
1. Adds the official Zotero repository using the installation script
2. Updates the apt package cache
3. Installs Zotero via apt
4. Verifies the installation

This method allows for easy updates via `apt update && apt upgrade`.

Future Enhancements
-------------------

The role is structured to support future features:
- **Backup**: Export Zotero data directory (controlled by `zotero_enable_backup`)
- **Dark Theme**: Install and configure dark theme (controlled by `zotero_enable_dark_theme`)
- **Tarball Method**: Alternative installation from official tarball
- **Configuration**: Custom Zotero preferences

License
-------

BSD

Author Information
------------------

This role was created for managing Zotero installations on Linux Mint systems.
