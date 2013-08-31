====== BasicRule ======

BasicRule(s) are present at the location's configuration level. It is (most of the time) used to create whitelists. BasicRule syntax is :
<code>
BasicRule wl:ID [mz:[$URL:target_url]|[match_zone]|[$ARGS_VAR:varname]|[$BODY_VARS:varname]|[$HEADERS_VAR:varname]|[NAME]]
</code>


**wl:ID** (WhiteList): Which rule ID(s) are whitelisted. Possible syntaxes :
  * wl:0 : Whitelist all rules
  * wl:42 : Whitelist rule #42
  * wl:42,41,43 : Whitelist rules 42, 41 and 43

**mz:** (MatchZones): Specify the zones (see below) in which the exception is allowed


Existing Zones are the following :
^      ^          ^
| ARGS | GET args |
| $ARGS_VAR | named GET argument |
| HEADERS | HTTP Headers |
| $HEADERS_VAR | named HTTP header |
| BODY | POST args |
| $BODY_VAR | named POST argument |
| URL | The URL (before '?') |
| FILE_EXT | Filename (in a multipart POST containing a file) |

A zone can be suffixed with "|NAME", meaning the rule matched in the name of the variable, but not its content.

====== Whitelist Examples ======

Totally disable rule #1000 for this location.
Matchzone is empty, so whitelist always match.
<code>
BasicRule wl:1000; 
</code>

Disable rule #1000 on all url in GET argument named 'foo' :
<code>
BasicRule wl:1000 "mz:$ARGS_VAR:foo";
</code>

Disable rule #1000 in GET argument named 'foo' for url '/bar' :
<code>
BasicRule wl:1000 "mz:$ARGS_VAR:foo|$URL:/bar";
</code>

Disable rule #1000 in all GET arguments for url '/bar' :
<code>
BasicRule wl:1000 "mz:$URL:/bar|ARGS";
</code>

Disable rule #1000 in all GET argument NAMES (only name, not content) :
<code>
BasicRule wl:1000 "mz:ARGS|NAME";
</code>
