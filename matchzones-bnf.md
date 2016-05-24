## Match Zones

Match Zones are present in rules and whitelists. It is used to specify where a pattern should be searched (rules) or where it should be allowed (whitelist).

[[Images/mz.png|MatchZone-schema]]

[[Images/mz.png | width=1320]]

<img src="Images/mz.png" width="1320">


A match zone must specify a zone :

- `ARGS`: GET args
- `$ARGS_VAR:string`: named GET argument 
- `$ARGS_VAR_X:regex`: regex matching the name of a GET argument (>= 0.52)
- `HEADERS `: HTTP Headers 
- `$HEADERS_VAR:string` : named HTTP header 
- `$HEADERS_VAR_X:regex`: regex matching a named HTTP header (>= 0.52)
- `BODY `: POST args (and RAW_BODY)
- `$BODY_VAR:string`: named POST argument 
- `$BODY_VAR_X:regex`: regex matching the name of a POST argument (>= 0.52)
- `URL`: The URL itself (before '?') 
- `$URL:string`: restricted to this url
- `$URL_X:regex`: restricted to url matching regex (>= 0.52)
- `FILE_EXT`: Filename (in a multipart POST containing a file)
- `RAW_BODY`: A raw, unparsed representation of the BODY of a http request (>= 0.55rc0)

*$URL* and *$URL_X* are only used to restrict the scope of a matchzone, and are not specifying the zone.

### Whitelists matchzones

In whitelist context, *all* conditions must be satisfied :

`BasicRule wl:X "mz:$ARGS_VAR:foo|$URL:/bar;` \
_id X is whitelisted in GET variable 'foo' on URL '/bar'_

### Rules matchzones

In rules context, `$URL` or `$URL_X` *must* be satisfied if present. Any other condition is treated as *OR* (opposite to whitelists).

`BasicRule str:Y id:X "mz:ARGS|BODY";`
_pattern 'Y' will be matched against *any* GET and POST arguements_

`BasicRule str:Y id:X "mz:ARGS|BODY|$URL:/foo";`
_pattern 'Y' will be matched against *any* GET and POST arguements as long as URL is /foo_

### Regex vs String

Matchzones composed of static (`$*_VAR:` `$URL:`) matchzones are stored in hashtables, and thus optimal. Regex matchzones (`$*_VAR_X:` `$URL_X:`) require more runtime processing. It is *not* possible to mix static and regex matchzone in a same rule/whitelist : `mz:$ARGS_VAR_X:^foo$|$URL:/x` or `mz:$URL_X:/foo|$ARGS_VAR:x` are wrong.
