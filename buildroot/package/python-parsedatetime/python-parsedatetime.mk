################################################################################
#
# python-parsedatetime
#
################################################################################

PYTHON_PARSEDATETIME_VERSION = 2.6
PYTHON_PARSEDATETIME_SOURCE = parsedatetime-$(PYTHON_PARSEDATETIME_VERSION).tar.gz
PYTHON_PARSEDATETIME_SITE = https://files.pythonhosted.org/packages/a8/20/cb587f6672dbe585d101f590c3871d16e7aec5a576a1694997a3777312ac
PYTHON_PARSEDATETIME_SETUP_TYPE = setuptools
PYTHON_PARSEDATETIME_LICENSE = Apache-2.0
PYTHON_PARSEDATETIME_LICENSE_FILES = LICENSE.txt

$(eval $(python-package))
