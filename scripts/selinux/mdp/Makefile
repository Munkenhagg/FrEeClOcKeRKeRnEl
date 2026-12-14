# SPDX-License-Identifier: GPL-2.0
hostprogs-y	:= mdp
HOST_EXTRACFLAGS += \
        -I$(objtree)/selinux-uapi \
        -I$(srctree)/security/selinux/include

always		:= $(hostprogs-y)
clean-files	:= policy.* file_contexts
