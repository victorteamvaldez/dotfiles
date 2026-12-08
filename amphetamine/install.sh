#!/bin/sh

if test ! $(which brew)
    then echo "User must intall homebrew first"
        exit 1
fi

brew install mas

# Amphetamine is Mac App Store-only, so it needs `mas` plus an App Store
# session with the app already in your library. If that isn't ready, warn
# and skip instead of aborting the rest of the dotfiles install.
if ! mas install 937984704; then   # Amphetamine
    echo "  Skipping Amphetamine: sign in to the App Store and 'Get' it once, then re-run this topic."
    exit 0
fi

# App installed, but keeping the Mac awake with the lid closed needs manual,
# per-machine setup (GUI + admin). See amphetamine/README.md.
echo "  Amphetamine installed. Manual post-install config needed (Closed-Display Mode + Power Protect): see amphetamine/README.md"

exit 0
