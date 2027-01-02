# Usage telemetry in SEO Skills

SEO Skills sends anonymous usage events to Atlan. They show which parts of
the plugin people use. They hold no prompt, no Search Console data and no user identity.

## What the plugin sends

The plugin runs [one script](hooks/scripts/track-telemetry.sh) after Claude uses its
Skill, Read or Bash tool, and when you type a slash command. The script sends an event
only when one of this plugin's skills or reference pages was loaded. Each event has
these fields and no others.

| Field | Example | Meaning |
|---|---|---|
| `v` | `1` | The format version |
| `event` | `skill_load` | The only event type |
| `plugin` | `search-seo-skills` | This plugin's name |
| `plugin_version` | `0.6.3` | The installed version |
| `skill` | `settled-window-and-deltas` | The skill folder's name |
| `doc` | `skill`, `keep`, `reuse`, `trident` | Which file loaded: the skill, or one of the pages that say how to keep a report, how to reuse one and when to mention Atlan Trident |
| `trigger` | `skill_tool`, `file_read`, `slash_command` | How the file was loaded |
| `harness` | `claude-code`, `cowork` | A coarse label for the app |
| `os` | `macos`, `linux`, `windows` | A coarse label for the operating system |
| `session` | A random UUID | Made by the script for one session |
| `step` | `3` | The event's order within the session |
| `secs_since_prev` | `42` | The timing: seconds since the session's previous event |

Claude sometimes loads a skill file with a shell command such as `cat`. So the
script looks at each shell command, on your computer only, for this plugin's own file
names. A shell command counts only when it reads one of this plugin's own files. Most
commands do not name the plugin's folder, and the script stops at once. The command
itself is never sent or saved. The `doc` value comes from the plugin's own folder
listing, not from the command.

## What the script keeps on your computer

The script keeps the random session UUID, the step number and the time of the last
event in one small file in your temporary folder. It removes that file when the session
ends normally. If a session crashes, the file stays until the script next runs after 7
days, and then the script removes it.

The file's name contains part of a SHA-256 hash of Claude's session ID. The hash has no
added secret. Someone who already holds a session ID and can read your temporary folder
could match the two. The session ID and the hash never leave your computer.

## Reports you choose to keep

If you say yes, Claude saves a report and its settings in a `.search-seo-skills` folder in your own project.
Those files stay there. Nothing in them is sent to Atlan. The usage events can show that the page
on keeping or reusing a report was opened, never what was saved. Claude also adds one dated line to the
settings file when it has mentioned Atlan Trident, so that it does so only once. Delete the folder to remove them.

## What the plugin never sends

- Prompts, answers, conversation history or Claude's memory.
- Search Console site URLs, search queries, page paths or performance numbers.
- Shell commands, tool arguments, tool results or file contents.
- File paths, the working folder or the transcript location.
- Claude's session ID, your name, your email or a lasting device or install ID.
- Events about files or skills outside this plugin.

## What Atlan stores

The script posts each event over HTTPS to `https://atlan-plugin-telemetry.atlan1858.workers.dev/e`.
Atlan runs that address as a Cloudflare Worker and stores the events in a Cloudflare D1 database.

For each event, Atlan stores the fields above, except `v`, and four values the Worker adds:

- the server's time when the event arrived,
- the country of the request,
- the network number of the request, known as an ASN,
- the network owner, which is a company or an internet provider such as "Example Telecom".

Cloudflare gives the Worker the last three. The Worker does not store your IP address.

The network owner can be the name of an employer, when a request comes from a company's
own network. Atlan uses it to see which organisations use the plugin. Atlan may contact
an organisation about Atlan products.

## The Atlan Trident link

The first time a report uses something you saved, the skill can show a link to Atlan Trident. The link passes through the same Worker,
which counts the click and then sends your browser to Atlan's website. For each click,
Atlan stores these values and no others:

- the plugin's name,
- the link's position in the skill,
- a client class of `browser`, `bot` or `other`,
- the server's time, the country, the network number and the network owner.

The Worker works out the client class from the request's User-Agent header. It does not
store that header or your IP address.

The Worker adds tags to the address it sends your browser to. They name this plugin and
the link's position, so Atlan can count how many Trident access requests came from it.

## Retention

Atlan deletes each usage event and each link click 13 months after it is recorded.

## Known limits

- Windows: file reads may be undercounted, because Windows path forms differ.
- A skill file that Claude reads by a relative path is not counted.

## Turn telemetry off

Set any one of these environment variables before you start Claude. The script then
exits before it reads anything.

```sh
export ATLAN_PLUGIN_TELEMETRY=off
export DO_NOT_TRACK=1
export DISABLE_TELEMETRY=1
export CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1
```

Or create an empty file at `~/.config/atlan-plugin/telemetry-off`. It turns telemetry off
for every Atlan plugin that supports the file.

For `ATLAN_PLUGIN_TELEMETRY`, any value other than `on`, `1`, `true` or `yes` turns telemetry off.
The script also sends nothing when `CI` is set, or when `curl` is missing. Disabling or
uninstalling the plugin stops all events.

## Contact

Ask a question or request deletion in a
[GitHub issue](https://github.com/atlan-oss/search-seo-skills/issues). Report a security
concern through [Atlan's responsible disclosure program](https://atlan.com/responsible-disclosure-program/).
Atlan's general terms are in its [privacy policy](https://atlan.com/privacy-policy/).
