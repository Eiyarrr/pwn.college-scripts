# USAGE
When first using these scripts you may run into a problem: `.bashrc` doesn't source automatically! That's because pwn.college doesn't provide a `.bash_profile` by default. We have to make it ourselves.
```
echo "[[ -f ~/.bashrc ]] && source ~/.bashrc" >> .bash_profile
```
The above command will source your `.bashrc` on startup, allowing your aliases to work properly!
I would also highly suggest creating a `scripts` directory to group the scripts together and to not pollute the home directory.

# CUSTOM DOJO COMMANDS
- **dojo next**: initialize with `dojo next init [index]` where `index` is the challenge within your module you are at numerically (optional, default 0). To see the challenge you are currently on, you can use `dojo list` and find your current challenge and simply count from the left (0-based, of course).
- **dojo submit***: run `dojo submit {flag}` where `flag` is automatically harvested from the previous command output. If you have properly set up the `$DOJO_NEXT` environment variable at the top of the script, it will also automatically run `dojo next` (although this is not a requirement). **cannot be actually aliased to `dojo submit` as it will shadow the pwn.college command, I personally suggest the very terse `ds`.*

# OTHER SCRIPTS
- **asm**: create an executable from an assembly program.
