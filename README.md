# Codex Account Profiles for OMP and Pi

A small Bash launcher for choosing a specific, separately authenticated OpenAI Codex account profile in Oh My Pi (OMP) or Pi.

**This is not an account rotator.** It does not inspect usage, retry after quota errors, pick another account, pool allowances, or bypass provider limits. You select a profile explicitly for each launch. Follow the provider terms for your accounts.

## Requirements

- Bash
- Oh My Pi (`omp`) and/or Pi (`pi`) installed and on `PATH`

## Install

Put `codex-profile` somewhere on your `PATH`, for example:

```sh
install -Dm755 codex-profile "$HOME/.local/bin/codex-profile"
```

## Sign in separately

OMP profiles isolate their own settings, sessions, and credentials:

```sh
codex-profile omp personal login openai-codex
codex-profile omp work login openai-codex
```

Complete the browser login for the account you intend for each named profile.

Pi uses a separate agent directory per profile:

```sh
codex-profile pi personal
```

In Pi, run `/login` and choose the OpenAI Codex account. Exit, then repeat for another profile:

```sh
codex-profile pi work
```

Pi profile data is stored under `~/.pi/codex-profiles/<name>` by default. To use another local directory, set `CODEX_PI_PROFILE_ROOT`. Keep these directories private; they hold credentials.

## Choose an account when launching

Name the account profile every time:

```sh
codex-profile omp personal
codex-profile omp work --model openai-codex/gpt-6-luna
codex-profile pi personal
codex-profile pi work --resume
```

Only the selected profile is used. If its account is out of usage or needs sign-in, the command reports that normally; it does not switch to another profile.

## Security

- Credentials stay in each client’s own local credential store.
- Never commit profile directories, auth databases, OAuth tokens, or screenshots that reveal credentials.
- The launcher forwards arguments to the selected client; it does not log prompts or tokens.
- This project contains no account credentials.
