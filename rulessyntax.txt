**Match pattern** can be a regular expression or a string match :
  * "rx:foo|bar" : will match foo or bar
  * "str:foo|bar" : will match "foo|bar"
Using plain string match when possible is recommended, as it's faster.
All strings must be lowercase, naxsi's matches are case insensitive.

**msg** is a string describing the pattern, and is used by [[nxutil]] to help comprehension of matches, ie "msg:sql keywords".

**s** is the score section.
You can create "named" counters : "s:$FOOBAR:4" will increase counter $FOOBAR value by 4. One rule can increase several scores: "s:$FOO:8,$BAR:8" will increase both $FOO and $BAR by 8.

**mz** is the match zone, defining which part of the request will be inspected with the rule.

"mz:BODY|URL|ARGS|$HEADERS_VAR:Cookie" means that pattern will be searched in the whole body (content and name of each var), as well as in URL (before the '?') and in the get ARGS (content and name of each var). 
$HEADERS_VAR:Cookie means that the pattern will be as well applied to the HTTP header named "Cookie". Filenames of file uploads can be check as well with zone "FILE_EXT". 
See [[whitelists|Whitelists generation]], as same "mz:" usage applies. ie. "mz:$URL:/foo|$ARGS_VAR:arg42" will create a rule that will only be looked against GET argument "arg42" of request to URL "/foo".


**id** is the ID of the rule, that will be used in NAXSI_FMT or to whitelist it.
IDs < 1000 are reserved for naxsi internal rules (protocol mismatch etc.)

**negative** is a keyword that can be used to make a negative rule.
Score is applied when the rule doesn't match :

<code>
MainRule negative "rx:multipart/form-data|application/x-www-form-urlencoded" "msg:Content is neither mulipart/x-www-form.." "mz:$HEADERS_VAR:Content-type" "s:$EVADE:4" id:1402;
</code>

naxsi_core.rules contains examples of rules. See as well mex's [[https://bitbucket.org/lazy_dogtown/doxi-rules|Doxi rules]] for more rules examples (doxi is third party rules that will focus on emerging threats).