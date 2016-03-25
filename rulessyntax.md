== Match Pattern (str:... rx:...) ==

**Match pattern** can be a regular expression or a string match:

* "rx:foo|bar" : will match `foo` or `bar`
* "str:foo|bar" : will match `foo|bar`

Using plain string match when possible is recommended, as it's faster.
All strings *must* be lowercase, since naxsi's matches are case insensitive.


== Human readable message (msg:...) ==

**msg** is a string describing the pattern, and is used when doing whitelists.


== Score section (s:...) ==

**s** is the score section. You can create "named" counters: `s:$FOOBAR:4` will increase counter `$FOOBAR` value by 4. One rule can increase several scores: `s:$FOO:4,$BAR:8` will increase both `$FOO` by `4` and `$BAR` by `8`.

== Match Zone (mz:...) ==

**mz** is the match zone, defining which part of the request will be inspected by the rule (or the whitelist, it works in the same way).

`mz:BODY|URL|ARGS|$HEADERS_VAR:Cookie` means that pattern will be searched in the whole *body* (content and name of each var), as well as in **url** (before the '?') and in the get **arguments** (content and name of each var).

`$HEADERS_VAR:Cookie` means that the pattern will be as well applied to the HTTP header named `Cookie`. Filenames of file uploads can be check as well with the `FILE_EXT` zone. 

See [[whitelists|Whitelists generation]], as same `mz:` usage applies. ie. `mz:$URL:/foo|$ARGS_VAR:arg42` will create a rule that will only be looked against GET argument `arg42` of request to URL `/foo`.

You can as well use the `_X` (>= 0.52) equivalents, that allows you to create matchzone matching regular expressions, for example: `mz:$URL_X:^/foobar[0-9]+$` to match URLs such as `foobar1`, `foobar000`, etc. However, because of a known limitation, you can't use `|` character in your `_X` regular expressions, because it is used as a field separator by naxsi rule parsing.

Starting from naxsi *0.55*, for unknown content-types, you can use the `RAW_BODY` match-zone. `RAW_BODY` rules looks like that:

```
MainRule id:4241 s:DROP str:RANDOMTHINGS mz:RAW_BODY;
```

Rules in the `RAW_BODY` zone will only applied when:
 - The *Content-type* is unknown (which means naxsi doesn't know how to properly parse the request)
 - `id 11` (which is the internal blocking rule for 'unknown content-type') is whitelisted.

Then, the full body (url decoded and with null-bytes replaced by '0') is passed to this set of rules.
The full body is matched again the regexes or string matches.

Whitelists for `RAW_BODY` rules are actually written just like normal body rules, such as:

```
BasicRule wl:4241 "mz:$URL:/rata|BODY";
```


== ID (id:...) ==

**id** is the ID of the rule, that will be used in `NAXSI_FMT` or to whitelist it.

IDs inferior to `1000` are reserved for naxsi internal rules (protocol mismatch etc.)

== Negative Keyword (negative) ==

**negative** is a keyword that can be used to make a negative rule.
Score is applied when the rule doesn't match :

```
MainRule negative "rx:multipart/form-data|application/x-www-form-urlencoded" "msg:Content is neither mulipart/x-www-form.." "mz:$HEADERS_VAR:Content-type" "s:$EVADE:4" id:1402;
```


naxsi_core.rules contains examples of rules. See as well mex's [[Doxi rules | https://bitbucket.org/lazy_dogtown/doxi-rules]] for more rules examples (doxi is third party rules that will focus on emerging threats).  
