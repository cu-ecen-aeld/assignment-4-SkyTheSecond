include $(sort $(wildcard $(BR2_EXTERNAL_PROJECT_BASE_PATH)/package/*/*.mk))

# Workaround for host-m4 1.4.19 build failure with newer host GCC versions
# (gnulib's _GL_ATTRIBUTE_NODISCARD misdetects default C standard).
# See: https://lists.buildroot.org/pipermail/buildroot/2025-April/777274.html
HOST_M4_CONF_ENV = CFLAGS="$(HOST_CFLAGS) -std=gnu17"

# Workaround for host-e2fsprogs build failure with newer host GCC versions
# (tdb.c defines its own 'bool' typedef, which collides with 'bool' becoming
# a reserved keyword under -std=c23 and later default standards).
HOST_E2FSPROGS_CONF_ENV = CFLAGS="$(HOST_CFLAGS) -std=gnu17"

# Workaround for host-gawk build failure with newer host GCC defaults
# (old K&R-style function pointer casts rejected under stricter
# argument-type checking in newer C standards).
HOST_GAWK_CONF_ENV = CFLAGS="$(HOST_CFLAGS) -std=gnu17"

# Workaround for host-gmp build failure with newer host GCC defaults
# (GMP's configure-time compiler-quirk probes use old K&R-style
# unspecified-parameter function declarations, which newer GCC's
# stricter default standard now rejects as a hard argument-count error).
HOST_GMP_CONF_ENV = CFLAGS="$(HOST_CFLAGS) -std=gnu17"
