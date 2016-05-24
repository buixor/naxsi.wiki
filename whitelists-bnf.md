### Whitelists

Whitelists are meant to instruct naxsi to ignore specific patterns in specific context(s) to avoid false positives.
ie. Allow the ' character in the field named `term` at url /search :
`BasicRule wl:1013 "mz:$ARGS_VAR:term|$URL:/search";`

Whitelists can be present at `location` level (BasicRule) or at `http` level (MainRule). 
Whitelists have the following syntax :

[[Images/Whitelist.png|whitelist-diagram]]

Everything must be quoted with double quotes, except the wl part.

#### **wl:ID** (WhiteList)

Which rule ID(s) are whitelisted. Possible syntax are:

[[Images/wl.png|wl-diagram]]

* `wl:0` : Whitelist all rules
* `wl:42` : Whitelist rule `#42`
* `wl:42,41,43` : Whitelist rules `42`, `41` and `43`
* `wl:-42` : Whitelist all user rules (`>= 1000`), excepting rule `42`

#### **mz:** (MatchZones)

[[Images/mz.png|mz-diagram]]

Specify the [[zones|zones]] in which the exception is allowed. 

*note:* In whitelist context, each matchzone item must be satisfied for the whitelist to be applied.


### Whitelist Example

Totally disable rule #1000 for this location, matchzone is empty, so the whitelist always matches.

```
BasicRule wl:1000; 
```

Disable rule #1000 on all url in GET argument named `foo`:

```
BasicRule wl:1000 "mz:$ARGS_VAR:foo";
```

Disable rule `#1000` in GET argument named `foo` for url `/bar`:
 
```
BasicRule wl:1000 "mz:$ARGS_VAR:foo|$URL:/bar";
```

Disable rule `#1000` in all GET arguments for url `/bar`:
 
```
BasicRule wl:1000 "mz:$URL:/bar|ARGS";
```

Disable rule `#1000` in all GET argument NAMES (only name, not content):
 
```
BasicRule wl:1000 "mz:ARGS|NAME";
```

### Notes

- A zone (ARGS,BODY,HEADERS) can be suffixed with `|NAME`, meaning the rule matched in the name of the variable, but not its content.
- Both matchzone content and patterns (`rx:`/`str:`) must be in lower-case, as naxsi is case insensitive
- `RAW_BODY` whitelists are written just as any `BODY` whitelist, see [[rulessyntax]] 
- A whitelist can't mix `_X` elements with `_VAR` or `$URL` items. ie:

```
$URL_X:/foo|$ARGS_VAR:bar : WRONG
$URL_X:^/foo$|$ARGS_VAR_X:^bar$ : GOOD
```

### Regex Whitelist Examples

Available only in [naxsi 0.52]( https://github.com/nbs-system/naxsi/releases/tag/0.52 ) and later.

Disable rule `#1000` in all GET arguments containing `meh`:

```
BasicRule wl:1000 "mz:$ARGS_VAR_X:meh";
```

Disable rule `#1000` in GET argument named `meh`:

```
BasicRule wl:1000 "mz:$ARGS_VAR_X:^meh";
```

Disable rule `#1000` in all GET arguments matching `meh_<number>`:

```
BasicRule wl:1000 "mz:$ARGS_VAR_X:^meh_[0-9]+$"
```
