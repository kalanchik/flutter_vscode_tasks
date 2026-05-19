echo "Initializing Flutter project structure..."

# Core
mkdir -p \
  lib/core/constants \
  lib/core/di \
  lib/core/router \
  lib/core/network \
  lib/core/storage

# Shared
mkdir -p \
  lib/shared/widgets \
  lib/shared/blocs \
  lib/shared/utils \
  lib/shared/extensions

echo "Project structure initialized"