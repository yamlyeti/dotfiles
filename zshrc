# ██╗██╗ ██████╗ ██████╗ ███╗   ███╗███╗   ███╗██╗████████╗     ██████╗██╗  ██╗ █████╗ ███╗   ██╗ ██████╗ ███████╗███████╗██╗██╗
# ██║██║██╔════╝██╔═══██╗████╗ ████║████╗ ████║██║╚══██╔══╝    ██╔════╝██║  ██║██╔══██╗████╗  ██║██╔════╝ ██╔════╝██╔════╝██║██║
# ██║██║██║     ██║   ██║██╔████╔██║██╔████╔██║██║   ██║       ██║     ███████║███████║██╔██╗ ██║██║  ███╗█████╗  ███████╗██║██║
# ╚═╝╚═╝██║     ██║   ██║██║╚██╔╝██║██║╚██╔╝██║██║   ██║       ██║     ██╔══██║██╔══██║██║╚██╗██║██║   ██║██╔══╝  ╚════██║╚═╝╚═╝
# ██╗██╗╚██████╗╚██████╔╝██║ ╚═╝ ██║██║ ╚═╝ ██║██║   ██║       ╚██████╗██║  ██║██║  ██║██║ ╚████║╚██████╔╝███████╗███████║██╗██╗
# ╚═╝╚═╝ ╚═════╝ ╚═════╝ ╚═╝     ╚═╝╚═╝     ╚═╝╚═╝   ╚═╝        ╚═════╝╚═╝  ╚═╝╚═╝  ╚═╝╚═╝  ╚═══╝ ╚═════╝ ╚══════╝╚══════╝╚═╝╚═╝


alias vim="nvim"
POWERLEVEL9K_DISABLE_CONFIGURATION_WIZARD=true

export ZSH="$HOME/.oh-my-zsh"
typeset -g POWERLEVEL9K_INSTANT_PROMPT=off
ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(asdf git brew terraform zsh-autosuggestions aws macos docker git-extras)

source $ZSH/oh-my-zsh.sh

#Atuin history
. "$HOME/.atuin/bin/env"
eval "$(atuin init zsh)"

# Aliases

# Terraform
alias tfp="tf plan -out plan"
alias tfa="tf apply plan"
alias tfi=" tf init"

## Python
alias python='python3'
alias pip='python3 -m pip'
alias py='python'
alias sq='source ~/venv/qualys/bin/activate'
alias sdr='source ~/venv/deepracer/bin/activate'
alias dea='deactivate'

## Terraform
alias tf="terraform"
alias tfw="terraform workspace"

## Auth
alias moolti="/Users/josh.bergman/repos/personal/moolticute/build/moolticuted"
alias mooltiapp="/Users/josh.bergman/repos/personal/moolticute/build/moolticute.app/Contents/MacOS/moolticute"

## spt
alias spt="spotify_player"

## Utilities
alias chafa="TERM=xterm-ghostty chafa -f kitty"
alias vimdiff="nvim -d"
alias wea="curl wttr.in/new-cumberland-pa"
alias s='source'
alias ..="cd .."
alias ...="cd ../../"
alias ....="cd ../../../"
alias t="task"
alias ta="task add"
alias tw="timew"
alias zshrc="cat ~/repos/personal/mac-config/zshrc"
alias zshcfg="vim ~/repos/personal/mac-config/zshrc"
alias sshcfg="vim ~/repos/personal/mac-config/ssh-cfg"
alias sz="source ~/.zshrc"
alias neo="neofetch"
alias envs="curl -s 'https://api.devops.apiture.com/environments' | jq -r '.environments[]'"
alias od="cd '/Users/josh.bergman/Library/CloudStorage/OneDrive-Apiture,Inc/'"
alias execzsh="exec zsh"
alias p='pwd'
alias h='history'
alias l="ls -al"
alias c="clear"
alias cdc="cd && c && fortune -s | cowsay -f stimpy"
alias delsnag="cd ~/Downloads/snagit && rm -rf * && c"
alias ni="nvim"
alias tk="tmux kill-server"
alias tm="tmux"
alias lg="lazygit"
alias nte='cd /Users/josh.bergman/notes'
alias lnte='ls -al /Users/josh.bergman/notes/'
alias inv='nvim $(fzf -m --preview="bat --color=always {}")'
alias td="todoist"

##K8S
alias kap="k get po"
alias kas="k get svc"
alias kai="k get ing"
alias kad="k get deploy"
alias kar="k get rs"
alias kdd="k describe depoly"
alias kdp="k describe po"
alias kds="k describe svc"
alias kdi="k describe ing"
alias kdr="k describe rs"
alias mk="minikube"
alias k="kubectl"
alias moff="minikube stop"
alias mon="minikube start"
alias mpurge="minikube stop && minikube delete"

## Git
alias mp='gh pr list --author "@me"'
alias mi='gh issue list -a "@me"'
alias pm="git pull origin master"
alias gb='git checkout -b '
alias gfma='git fetch && git merge origin/main || git merge origin/master'
alias gfm='git fetch && git merge origin/master'
alias gcm='git checkout master || git checkout main && gu'
alias gacp='git add . && git commit -m $co && git push && unset co && echo $co'
alias gcd='git checkout develop && gu'
alias gbr='git branch'
alias gch='git checkout '
alias gcc='git commit -m'
alias gp='git push -u origin head'
alias gpp='git push'
alias gu='git pull'
alias gs='git status'
alias gl='git log'
alias ga='git add .'
alias gsi='gh-sub-issue'

## Docker
alias dp='docker ps'
alias da='docker ps -a'
alias di='docker images'
alias db='docker build --rm -t'


# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh


# completion using arrow keys (based on history)
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# ---- Eza (better ls) -----
alias ls="eza --icons=always"

# ---- Zoxide (better cd) ----
eval "$(zoxide init zsh)"

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
DISABLE_AUTO_TITLE=true


# Go
export PATH=$PATH:$(go env GOBIN):$(go env GOPATH)/bin

# Gemini API key
export GEMINI_API_KEY="AIzaSyBZxKhHk3X3SKZO-DKT5HVJ1HjI5m92Ajg"
export GOOGLE_CLOUD_PROJECT="gen-lang-client-0331343798"


# Task Master aliases added on 7/11/2025
alias taskmaster='task-master'


# CTRL+f for auto-suggestions
 bindkey '^F' autosuggest-accept
 bindkey '^g' complete-word
export PATH="$HOME/.local/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"

# IntelliShell
export INTELLI_HOME="/Users/josh.bergman/Library/Application Support/org.IntelliShell.Intelli-Shell"
# export INTELLI_SEARCH_HOTKEY='^@'
# export INTELLI_VARIABLE_HOTKEY='^l'
# export INTELLI_BOOKMARK_HOTKEY='^b'
# export INTELLI_FIX_HOTKEY='^x'
# export INTELLI_SKIP_ESC_BIND=0

# Added by Gemini on 2025-10-10
# Creates a new issue and adds it as a sub-task to a parent issue (epic).
# Usage: gh-sub-issue <"title"> <"body">
# TODO: Update PARENT_ISSUE in ~3 months (around January 2026).
gh-sub-issue() {
  if [ "$#" -lt 2 ]; then
    echo "Usage: gh-sub-issue <title> <body>"
    return 1
  fi

  PARENT_ISSUE=11724
  TITLE=$1
  BODY=$2
  PROJECT_NUMBER=1616

  # Get the URL of the parent issue to extract the repository
  PARENT_ISSUE_URL=$(gh issue view $PARENT_ISSUE --json url --jq '.url')
  if [ -z "$PARENT_ISSUE_URL" ]; then
    echo "Failed to get URL for parent issue #$PARENT_ISSUE."
    return 1
  fi

  # Extract owner/repo from the URL
  PARENT_REPO=$(echo "$PARENT_ISSUE_URL" | cut -d'/' -f4-5)
  if [ -z "$PARENT_REPO" ]; then
    echo "Failed to parse repository from parent issue URL: $PARENT_ISSUE_URL"
    return 1
  fi
  echo "Parent issue is in repository: $PARENT_REPO"
  OWNER=$(dirname "$PARENT_REPO")

  # --- Create the issue first, without adding to project ---
  echo "Creating new issue with title: '$TITLE'..."
  NEW_ISSUE_URL=$(gh issue create --title "$TITLE" --body "$BODY" --label "devops" --assignee "@me" --repo "$PARENT_REPO")

  if [ -z "$NEW_ISSUE_URL" ]; then
    echo "Failed to create issue."
    return 1
  fi
  echo "Successfully created issue: $NEW_ISSUE_URL"
  NEW_ISSUE_NUMBER=$(basename "$NEW_ISSUE_URL")

  # --- Add the new issue to the project using its Node ID ---
  echo "Adding issue to project..."
  PROJECT_ID=$(gh project view $PROJECT_NUMBER --owner "$OWNER" --format json --jq '.id' 2>/dev/null)
  if [ -z "$PROJECT_ID" ]; then
      echo "Failed to get project ID for project #$PROJECT_NUMBER."
      echo "Warning: Could not add issue to project."
  else
      ISSUE_ID=$(gh issue view $NEW_ISSUE_NUMBER --repo "$PARENT_REPO" --json id --jq '.id' 2>/dev/null)
      if [ -z "$ISSUE_ID" ]; then
          echo "Failed to get issue ID for new issue #$NEW_ISSUE_NUMBER."
          echo "Warning: Could not add issue to project."
      else
          NEW_ITEM_JSON=$(gh api graphql -f query='mutation($project_id: ID!, $item_id: ID!) { addProjectV2ItemById(input: {projectId: $project_id, contentId: $item_id}) { item { id } } }' -f project_id="$PROJECT_ID" -f item_id="$ISSUE_ID")
          echo "NEW_ITEM_JSON: $NEW_ITEM_JSON"

          if [ $? -eq 0 ]; then
              echo "Successfully added issue to project."
              NEW_ITEM_ID=$(echo "$NEW_ITEM_JSON" | jq -r '.data.addProjectV2ItemById.item.id')

              # --- Set the project status ---
              echo "Setting project status to 'Ready to Work'..."
              PROJECT_FIELDS_JSON=$(gh project field-list $PROJECT_NUMBER --owner "$OWNER" --format json 2>/dev/null)
              STATUS_FIELD_ID=$(echo "$PROJECT_FIELDS_JSON" | jq -r '.fields[] | select(.name == "Status") | .id')
              STATUS_OPTION_ID=$(echo "$PROJECT_FIELDS_JSON" | jq -r '.fields[] | select(.name == "Status") | .options[] | select(.name == "Ready to Work") | .id')

              if [ -n "$NEW_ITEM_ID" ] && [ -n "$STATUS_FIELD_ID" ] && [ -n "$STATUS_OPTION_ID" ]; then
                  gh project item-edit                   --id "$NEW_ITEM_ID"                   --field-id "$STATUS_FIELD_ID"                   --project-id "$PROJECT_ID"                   --single-select-option-id "$STATUS_OPTION_ID" > /dev/null

                  if [ $? -eq 0 ]; then
                      echo "Successfully set status to 'Ready to Work'."
                  else
                      echo "Warning: Failed to set project status."
                  fi
              else
                  echo "Warning: Could not find necessary IDs to set project status."
              fi
          else
              echo "Warning: Failed to add issue to project via API."
          fi
      fi
  fi

        # --- Set parent-child relationship ---

    

        echo "Setting parent for issue #$NEW_ISSUE_NUMBER to #$PARENT_ISSUE..."

    

        # Get the current body of the parent issue

        PARENT_ISSUE_BODY=$(gh issue view $PARENT_ISSUE --repo "$PARENT_REPO" --json body --jq '.body')

    

        if [ -z "$PARENT_ISSUE_BODY" ]; then

            echo "Warning: Could not retrieve body for parent issue #$PARENT_ISSUE."

            echo "Skipping parent-child relationship."

        else

            # Append the new issue as a task list item to the parent's body

            NEW_PARENT_ISSUE_BODY=$(printf "%s\n- [ ] #%s" "$PARENT_ISSUE_BODY" "$NEW_ISSUE_NUMBER")

    

            gh issue edit $PARENT_ISSUE --repo "$PARENT_REPO" --body "$NEW_PARENT_ISSUE_BODY" > /dev/null

    

            if [ $? -eq 0 ]; then

                echo "Successfully set parent-child relationship."

            else

                echo "Warning: Failed to set parent-child relationship by updating parent issue body."

            fi

        fi

  

  echo "Done."
}


# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/josh.bergman/.lmstudio/bin"
# End of LM Studio CLI section


# bun completions
[ -s "/home/jbergman/.bun/_bun" ] && source "/home/jbergman/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Android Studio
export ANDROID_HOME=$HOME/Android/Sdk
export PATH=$PATH:$ANDROID_HOME/platform-tools
