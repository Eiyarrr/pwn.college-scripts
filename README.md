# USAGE
When first using these scripts you may run into a problem: `.bashrc` doesn't source automatically! That's because pwn.college doesn't provide a `.bash_profile` by default. We have to make it ourselves.
```
echo "[[ -f ~/.bashrc ]] && source ~/.bashrc" >> .bash_profile
```
The above command will source your `.bashrc` on startup, allowing your aliases to work properly!
I would also highly suggest creating a `scripts` directory to group the scripts together and to not pollute the home directory.

# CUSTOM DOJO COMMANDS
- **dojo next**: initialize with `dojo next init [index]` where `index` is the challenge within your module you are at numerically (0 based). To see where you are at, you can use `dojo list` and find your current challenge and simply count from the left.
- **dojo submit***: run `dojo submit {flag}` where `flag` is automatically harvested from the previous command output. If you have properly set it up, the script will also automatically run dojo next. To configure it to use the correct script file, change the $DOJO_NEXT environment variable. **cannot be actually aliased to `dojo submit` as it will shadow the pwn.college command, I personally suggest the very terse `ds`.*

# OTHER SCRIPTS
- **asm**: create an executable from an assembly program.
