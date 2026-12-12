# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYPI_VERIFY_REPO=https://github.com/standard-webhooks/standard-webhooks
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 optfeature pypi

DESCRIPTION="Standard Webhooks"
HOMEPAGE="
	https://github.com/standard-webhooks/standard-webhooks
	https://pypi.org/project/standardwebhooks/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# The sdist excludes tests/ (tool.hatch.build exclude), so there is
# nothing for pytest to run.

pkg_postinst() {
	optfeature "asymmetric (ed25519) webhook signatures" \
		">=dev-python/cryptography-2.6"
}
