################################################################################
#
# python-rq
#
################################################################################

PYTHON_RQ_VERSION = 2.6.1
PYTHON_RQ_SOURCE = rq-$(PYTHON_RQ_VERSION).tar.gz
PYTHON_RQ_SITE = https://files.pythonhosted.org/packages/86/6f/a2848f5ba0ca7f1f879c7ad44a2e7b06b98197a7da39be39eda775807f33
PYTHON_RQ_SETUP_TYPE = hatch
PYTHON_RQ_LICENSE = FIXME: license id couldn't be detected
PYTHON_RQ_LICENSE_FILES = LICENSE

$(eval $(python-package))
