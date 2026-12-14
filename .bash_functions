function dotenv () {
    set -o allexport; source ${1}; set +o allexport
}

function wip () {
    find ~/workspace -name .git -type d -prune | while read -r gitdir; do
      local REPO=$(dirname "$gitdir")
      [[ -n "$(git -C "${REPO}" status --porcelain 2>/dev/null)" ]] && echo " ● ${REPO#${HOME}/workspace/}"
    done
}
