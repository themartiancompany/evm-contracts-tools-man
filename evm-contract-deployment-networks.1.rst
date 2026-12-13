..
   SPDX-License-Identifier: AGPL-3.0-or-later

   -------------------------------------------------------
   Copyright © 2024, 2025, 2026
               Pellegrino Prevete

   All rights reserved
   -------------------------------------------------------

   This program is free software: you can redistribute it
   and/or modify it under the terms of the
   GNU Affero General Public License as published by
   the Free Software Foundation, either version 3 of the
   License, or (at your option) any later version.

   This program is distributed in the hope that it will
   be useful, but WITHOUT ANY WARRANTY; without even the
   implied warranty of MERCHANTABILITY or FITNESS FOR A
   PARTICULAR PURPOSE.
   See the GNU Affero General Public License
   for more details.

   You should have received a copy of the
   GNU Affero General Public License
   along with this program.
   If not, see <https://www.gnu.org/licenses/>.

.. role:: man(strong)
.. role:: command(strong)
.. role:: subcommand(strong)

========================================
evm-contract-deployment-networks
========================================

-----------------------------------------------------------------------------------
Ethereum Virtual Machine (EVM) deployment networks discovery tool
-----------------------------------------------------------------------------------
:Version: evm-contract-deployment-networks |version|
:Manual section: 1


Synopsis
========

evm-contract-deployment-networks *[options]* *config-file*


Description
===========

Returns available networks for contract deployments on a network.


Options
=======

-A, --display-all

  Display all available networks
  for the deployment.


-S, --display-safest

  Display safest network
  for the deployment.


-C, --display-cheapest

  Display cheapest network
  for the deployment.


-h, --help

  Displays help.


-c, --color

  Enable color output.

-v, --verbose

  Enable verbose output.


Bugs
====

https://github.com/themartiancompany/evm-contracts-tools/-/issues


Copyright
=========

Copyright Pellegrino Prevete. AGPL-3.0.


See also
========

:man:`evm-contract-call`

:man:`evm-contract-deployment-address`

:man:`evm-contract-deployment-networks`

:man:`evm-contract-deployment-versions`

:man:`evm-contract-deployments-dir`

:man:`evm-contracts-abi-get`

:man:`evm-wallet`

.. include:: variables.rst
