# SPDX-License-Identifier: GPL-2.0
hostprogs-y	:= genheaders
HOST_EXTRACFLAGS += \
        -I$(objtree)/selinux-uapi \
        -I$(srctree)/security/selinux/include

always		:= $(hostprogs-y)
