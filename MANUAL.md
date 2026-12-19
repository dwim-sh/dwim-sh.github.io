# dwim: a coding agent

dwim is a coding agent that runs in your terminal. It reads and edits files,
runs commands, and works through a task with you in an interactive shell.

This manual covers everything the [guide](./) leaves out: the shell in
detail, every slash command and key, every flag, and every file dwim keeps.

## Getting started

Run `dwim` in a project directory. It opens a shell: type what you want, and
the model reads files, runs commands, and answers.

If your project has an `AGENTS.md`, dwim gives it to the model as the
project's instructions. That is how a project describes its own conventions;
anything worth knowing about the repo belongs there.

To ask one thing and exit, give the prompt on the command line:

<pre><code><span class="p">$ </span>dwim "Explain this codebase to me in one sentence."</code></pre>

The reply goes to standard output, and everything else — progress, thinking,
commands, and their output — goes to standard error. Redirect the reply to a
file when you want it:

<pre><code><span class="p">$ </span>dwim "List the public functions in src/main.rs." &gt; functions.txt</code></pre>

Because no one is there to answer the model, the run starts in auto mode:
a reply that is not a command ending with `DONE` on a line of its own, and
the account the model gives after a hundred tool calls, are answered with
word to go on, with the tools on, up to ten times in a turn. A reply that ran
no command ends the run as it is — a question gets its answer and stops.

## The shell

The shell fills the terminal, with the conversation above an input box fixed
at the bottom. It reads one message at a time. Anything you type is sent to
the agent. While the model is busy, the line above the input box says what
it is doing; the line under the box names the directory the agent works in.

### The work area

The work appears above the input, in one area. Before there are steps, the
current command leads. Once there are steps, the current step leads and its
command sits underneath. Running shell commands stay yellow and show their
last five output lines. Finished calls fold, including failed attempts;
their exit status and output remain available in details. During
exploration, the latest call's preview stays visible while the model reads
its result. Replies always appear, with verbose mode off too. The current
state — thinking, running a tool, or writing a reply — stays on one line
above the input, outside the scrollable work details.

Finished work folds into one record in the conversation. Its steps and
output remain available when you start another task. If you are inspecting
output when it finishes, the view stays open until you close it.

### Scrolling

Page Up/Down and the mouse wheel scroll the conversation, from the input at
the bottom. Scrolling up holds the reading position while new output
arrives. Ctrl+Home goes to the start; Ctrl+End returns to the latest
output and follows it. Sending a message also returns to the latest output.
Dragging with the mouse selects conversation or work text and copies it to
the clipboard. Hold Shift while dragging to use the terminal's own selection
instead.

### Details

Press Ctrl+O, click "Ctrl+O details", or type `/details` to expand the work
area. Open a step to see its calls, and a call to read its retained output.
Ctrl+T opens the current command directly; Up/Down selects rows and
Enter expands or folds them. Esc closes details before interrupting work.

With details open, Page Up/Down and Ctrl+Home/End scroll the details, while
the mouse wheel scrolls the area under the pointer. Scrolling up holds the
reading position; Ctrl+End resumes following output. A plan update preserves
open output and the draft.

Calls stay attached to the step that started them. Calls made before the
plan stay under "Before steps". Removed steps keep their calls for
inspection. Assumptions stay in the work details; routine step updates add
no conversation entries.

### Thinking

The model thinks before every reply. The shell hides the thought unless
`/verbose` shows it; while the model thinks, using `/verbose` prints the
thought so far and what follows, and using it again hides the rest.
`/verbose` also starts new calls expanded while enabled.

### Shell mode

A line starting with `!` runs the rest of it as a shell command, without the
model: `! ls -la` shows what the command printed once it is over, and the
last lines it printed while it runs. The command runs in the directory the
agent works in, through the same shell program as the model's commands
(see `--shell`). Ctrl+C stops the command started last, the way it
interrupts the model.

At an empty prompt, a bang switches to shell mode: every line you type is
then a shell command, not a message to the model. Shell mode is marked by a
yellow prompt, a `● Shell mode` line over the input box, and a footer that
says `shell · ! exits`. Type `!` again at an empty prompt to switch back.
While the model works, a line typed in shell mode is still a command, not
a message, and the model keeps working.

### Other keys

| Key | What it does |
| --- | --- |
| Page Up / Page Down | Scroll the conversation |
| Mouse wheel | Scroll the conversation, or the work area under the pointer with details open |
| Ctrl+Home / Ctrl+End | Go to the start / follow the latest output |
| Ctrl+O | Expand or fold the work |
| Click "Ctrl+O details" | The same |
| Ctrl+T | Open the current command directly |
| Up / Down | Select a row with details open; recall an earlier message in the input |
| Enter / Space | Expand or fold the selected row; Enter also sends the message |
| Esc | Close details, then interrupt work |
| Ctrl+C | Interrupt work; stop the last `!` command; clear a line with text; exit on an empty line |
| Ctrl+D | Exit, on an empty line |
| Ctrl+J | Insert a newline into the message |
| Ctrl+A / Ctrl+E / Ctrl+W / Ctrl+K / Ctrl+U | Home, end, delete word, kill to end, kill to start |
| Drag with mouse | Select text, copy to clipboard |

## Slash commands

Lines starting with a slash are commands, not messages. `/help` in the shell
lists them.

| Command | What it does |
| --- | --- |
| `/model` | Open a picker of the models, each family under its name, and under them the providers that run them. Up and down move over the models; left and right change the provider; enter picks. Picking a model or a provider moves the conversation there. Picking the model the session is on shows the device it runs on, where its weights are kept, and how much room it has. |
| `/provider` | Open a list of the providers — this machine, and then Cerebras, OpenRouter and Vercel's AI Gateway — each with a tick box, and whether a model can run there: ready, or what it wants. Space or enter disables one or enables it again. A disabled provider is passed over when dwim starts and is not shown in `/model` until enabled again. |
| `/login` | Open a picker of the providers to sign in to — Cerebras, OpenRouter, Vercel's AI Gateway and your own server. Enter signs in, d signs out, esc cancels. The key is kept for the sessions to come. Signing out of your own server forgets both its address and its key. |
| `/stats` | Show where the session's time has gone, as `--stats` does. |
| `/transcript` | Show where the session's transcript is. |
| `/details` | Expand or collapse the work. `/steps` is an alias. |
| `/verbose` | Show or hide thinking, and start new calls expanded while enabled. |
| `/compact` | Compact the conversation now, as happens on its own near the end of the context window. |
| `/thinking-budget [N]` | Cap the model's thinking at `N` tokens; 0 for no cap. Alone, show it. |
| `/auto [on\|off]` | Turn auto mode on or off; alone, show which it is. Auto mode goes on by itself until it says it is done, as it does when answering a prompt on the command line. It is off in the shell unless turned on. |
| `/server [stop\|start\|restart]` | Show the dwim server the model runs in — its process, how many sessions it has open, and its log. `stop` gives its memory back and the next message starts it again; `start` starts it now; `restart` stops and starts it from the dwim installed now. The session goes on where it was. A server with other sessions open is not stopped. |
| `/help` | List the commands and the keys. |

## The command line

```
dwim [OPTIONS] [PROMPT]
```

With no arguments, dwim starts the interactive shell in the current
directory. With a prompt, it answers it without the shell and exits.

| Flag | What it does |
| --- | --- |
| `--model <model>` | `inkling2-mini` (default), `inkling2-small`, `qwen4-35b-a3b` or `qwen4-max`. `medium` and `large` also name the Inkling 2 models. All four run at OpenRouter and at Vercel's AI Gateway; `inkling2-small` (a preview) also at Cerebras. |
| `--provider <provider>` | `local` (this machine), `openrouter`, `vercel`, `cerebras` or `endpoint` (your own server). Without the flag, the model runs where the server's address is kept, else locally where it can, else at a host there is a key to. A provider disabled in `config.json` is passed over unless the flag names it. |
| `--device <device>` | `gpu` (default, through whichever API opens it, CUDA before Vulkan), `cpu`, or the GPU through one API: `cuda`, `vulkan` or `metal`. |
| `--context <tokens>` | Maximum conversation length of each session. Defaults to as many tokens as fit in the device's free memory, shared among the sessions it has room for, and no fewer than 16384. Cannot exceed the model's supported context length. |
| `--sessions <n>` | Most sessions the server has room for at once (default 2). More sessions leave each one less context. |
| `--reasoning-effort <effort>` | How much the model reasons before it replies: `xhigh`, `high`, `medium` or `low` (default `medium` for inkling2-mini, `low` otherwise). |
| `--temperature <t>` | Sample at temperature `t` instead of the one the model file recommends; 0 always picks the likeliest token. |
| `--speculate <n>` | Tokens the model drafts ahead and verifies in one pass (default 4); 0 decodes a token at a time. |
| `--thinking-budget <tokens>` | Most tokens the model may think at a time before it is made to act (default 2048); 0 for no limit. |
| `--shell <program>` | Run the model's shell commands through `<program>` instead of `sh`, as `<program> -c <command>`. |
| `--thinking` | Show the model's thinking and start new tool entries expanded in the shell, as `/verbose` does. |
| `--stats` | When answering a prompt on the command line, print where the time went once the reply ends: loading the model, prompt tokens, thinking tokens, reply tokens and their rates, tools run, and what a provider charged. |
| `--time-limit <seconds>` | The time the work has. The model is told of it, and told how much is left once half, three quarters and nine tenths of it have gone by. Whoever runs dwim stops it when time is up. |
| `--tools <set>` | The tools the model is given: `separate` (default), a tool each for the shell, reading, editing and the rest; or `python`, one tool whose code runs in a Python process kept for the session. |
| `--transcript <file>` | Write the session's transcript to `<file>` instead of a new file under `~/.local/state/dwim/projects/`. `/dev/null` keeps none. |
| `--bench` | Instead of a session, time the model at several depths of context and print tokens a second for each. |
| `--download` | Download the model if it is not yet, print the path of its weights, and exit. |
| `--serve` | Run the server that has the model, in the foreground, until it has gone ten minutes without a session. A session starts one itself when none is listening. |
| `--version` | Print the version and exit. |
| `--help` | Show usage information. |

Flags not shown here (`--steering-off`) are for debugging, and are not
documented.

## Models and providers

Two model families, each with a model for your machine and a larger one
that needs more memory than a machine has and runs only at a host:

| Model | On this machine | At a host |
| --- | --- | --- |
| `inkling2-mini` (default) | Metal, CUDA and Vulkan, with its drafter | OpenRouter, Vercel's AI Gateway |
| `inkling2-small` | — | OpenRouter, Vercel's AI Gateway, Cerebras (preview) |
| `qwen4-35b-a3b` | Metal, CUDA and Vulkan | OpenRouter, Vercel's AI Gateway |
| `qwen4-max` | — | OpenRouter, Vercel's AI Gateway |

Where the model runs and how it is reached is set with `--provider`, with
`/login` and `/provider` in the shell, or by the key in the environment:

| Provider | Key |
| --- | --- |
| `local` | — (on this machine) |
| `openrouter` | `OPENROUTER_API_KEY` |
| `vercel` | `AI_GATEWAY_API_KEY` |
| `cerebras` | `CEREBRAS_API_KEY` |
| `endpoint` | `/login` for the address, and optionally a key |

Keys kept by `/login` are used when the environment variable is not set.

A session at a host loads no model, has room for 131072 tokens of
conversation unless `--context` says, and sends the conversation there:
what the agent reads of your project leaves your machine, and each
request is charged for. Your own server is asked which model it serves,
which runs unless `--model` names another, and how much room it has,
which `--context` cannot exceed.

## The server

The model runs in a server that the first session starts, detached, with
its standard error in a log — so any number of sessions share one copy of
the weights. Run `dwim` in another terminal and it connects to the same
server. `/server` in the shell shows the server, and stops or restarts
it; `--serve` runs it in the foreground until it has gone ten minutes
without a session. The server's own flags are `--model`, `--device`,
`--context` and `--sessions`. A session that asks for others than the
server has gets the server replaced if it has no sessions, and an error
if it has.

## Files

| File | What it is |
| --- | --- |
| `AGENTS.md` (in the working directory) | The project instructions, given to the agent. |
| `~/.cache/huggingface/hub/models--unsloth--Inkling-2-Mini-GGUF/` | The model, downloaded on first use, keyed off the Hugging Face cache. Remove the directory to free the space; dwim downloads it again on the next run. |
| `~/.config/dwim/config.json` | Providers disabled with `/provider`, and where your own server is, kept by `/login`. (On macOS: `~/Library/Application Support/dwim/config.json`.) |
| `~/.config/dwim/openrouter.key`, `vercel.key`, `cerebras.key`, `endpoint.key` | Keys kept from signing in with `/login`, readable by the user alone. (On macOS: under `~/Library/Application Support/dwim/`.) |
| `~/.cache/dwim/states/` | The model's state after the system prompt, saved when a prompt is first read and taken up by later runs with the same model and prompt. Newest four kept. (On macOS: `~/Library/Caches/dwim/states/`.) |
| `~/.local/state/dwim/projects/` | A transcript of each session, unless `--transcript` names another file, readable by the user alone. On macOS: `~/Library/Application Support/dwim/projects/`. |
| `$XDG_RUNTIME_DIR/dwim-<uid>.sock` | The socket the server listens on; in the temporary directory where there is no runtime directory. |
| `~/.local/state/dwim/server.log` | Where a server a session started writes what it reports. On macOS: `~/Library/Application Support/dwim/server.log`. |
| `$TMPDIR/dwim-<pid>-<n>/` | Where the whole output of a command that printed more than the model is shown is kept. Removed when dwim exits. |

## Environment

| Variable | What it does |
| --- | --- |
| `OPENROUTER_API_KEY` | The key to OpenRouter, used instead of the one kept from `/login`. |
| `AI_GATEWAY_API_KEY` | The key to Vercel's AI Gateway, used instead of the one kept from `/login`. |
| `CEREBRAS_API_KEY` | The key to Cerebras, used instead of the one kept from `/login`. |
| `HF_HUB_CACHE` | Where the Hugging Face cache is, instead of `~/.cache/huggingface/hub`. |
| `HF_HOME` | Where Hugging Face keeps its files, instead of `~/.cache/huggingface`. |
| `HF_HUB_OFFLINE` | If set to 1, never download: a model that is not in the cache is an error. |
| `HF_ENDPOINT` | The server to download from, instead of `https://huggingface.co`. |
| `DWIM_PYTHON` | The Python that `--tools python` runs, instead of `python3` on the path. |

## Exit status

- **0** — success.
- **1** — an error occurred.
