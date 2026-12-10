# this is a bit of a hack to get home-manager sessionVariables to work,
# while home-manager doesn't own bash/bashrc, for distro portability
for f in \
  "/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh" \
  "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"; do
  [ -f "$f" ] && . "$f" && break
done

if [ -f ~/.bashrc ]; then
  . ~/.bashrc
fi

if [ -z "$DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec sway
fi
