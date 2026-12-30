# humanize-pl-en

An agent skill that edits Polish and English prose so it reads like its author instead of a language model. It keeps
facts, quotations and the strength of every claim. It can also review a text and only point out the problems.

*Po polsku: skill dla agentów (Claude Code, Codex i podobne), który usuwa z tekstów po polsku i angielsku ślady pisania
przez AI. Ma osobne reguły dla polszczyzny: kalki z angielskiego, styl urzędowy i szablon wpisu blogowego.*

## Why another one

The skills this one builds on were written for English. Polish texts fail in other ways: calques such as "dedykowany",
noun chains, a pronoun in every sentence, English word order. Those rules are in
[`references/polish.md`](skills/humanize-pl-en/references/polish.md).

## Install

Claude Code, as a plugin:

```
/plugin marketplace add kbalicki/humanize-pl-en
/plugin install humanize-pl-en@humanize-pl-en
```

Or copy the skill for one user:

```
git clone https://github.com/kbalicki/humanize-pl-en
cp -r humanize-pl-en/skills/humanize-pl-en ~/.claude/skills/
```

Other agents: put `skills/humanize-pl-en` where your agent looks for skills. The skill is plain Markdown, with no
scripts of its own.

To keep a copy inside a shared project, use `sync-to.sh`. It copies the skill with its license files and shows the
differences; with `--check` it only compares:

```
./sync-to.sh ~/project/.claude/skills
./sync-to.sh ~/project/.claude/skills --check
```

## Use

- "Humanize this email" / "Popraw ten tekst, żeby brzmiał po ludzku"
- "Does this post sound like AI? Don't rewrite it" / "Sprawdź, co tu brzmi sztucznie, bez poprawiania"
- "Run humanize-pl-en on docs/article.md"

## What it does not do

It does not detect who wrote a text and does not try to beat AI detectors. It will not invent details to make a vague
sentence concrete; it asks for them or writes the plain version.

## Credits

This skill is based on three others, all under the MIT License. Thank you to their authors:

- [humanizer](https://github.com/blader/humanizer) by Siqi Chen: what to protect, weak and strong patterns, leftovers
- [no-ai-slop](https://github.com/petergyang/no-ai-slop) by Peter Yang: the smallest effective edit, the review mode, the
  portability test, the final checklist
- [anti-ai-writing](https://github.com/artemnovitckii/content-skills) by Artem Novitckii: naming the fault before fixing
  it, the order of priorities, specificity

The rules were merged, rewritten and extended with the Polish part. Their license notices are in [NOTICE](NOTICE).

## License

MIT, see [LICENSE](LICENSE).
