################################################################################
#
# python-croniter
#
################################################################################

PYTHON_CRONITER_VERSION = 6.0.0
PYTHON_CRONITER_SOURCE = croniter-$(PYTHON_CRONITER_VERSION).tar.gz
PYTHON_CRONITER_SITE = https://files.pythonhosted.org/packages/ad/2f/44d1ae153a0e27be56be43465e5cb39b9650c781e001e7864389deb25090
PYTHON_CRONITER_SETUP_TYPE = setuptools
PYTHON_CRONITER_LICENSE = MIT
PYTHON_CRONITER_LICENSE_FILES = LICENSE

$(eval $(python-package))
