Go to [Rules Explanation](rules-bnf)


[generic rule](rules-examples#generic-rule)
practice : blocking specific file access
practice : detecting skids
vpatch : specific arg on specific url
vpatch : specific arg on wide url
vpatch : blocking SQL with libinjection
vpatch : blocking XSS with libinjection



## 'generic' rules

Search for string `0x` in any POST/PUT arg, any part of the URL, any GET arg, or the HTTP header named `cookie` (extracted from naxsi_core.rules). If rule matches, `$SQL` score is increased by 2. Rule can be whitelisted via id `1002`.

```
MainRule "str:0x" "msg:0x, possible hex encoding" "mz:BODY|URL|ARGS|$HEADERS_VAR:Cookie" "s:$SQL:2" id:1002;
```

## Vpatching Examples

Virtual patching usually aims at protecting a vulnerable software from exploitation. 

### Simple XSS

There is a reflected XSS in GET variable "foo" on URL "/target" :

```
MainRule id:4242 "str:<" "msg:xss #1" "mz:$ARGS_VAR:foo|$URL:/target" s:DROP;
```

This rule will stop any request containing the character '<' at the targeted location.


### Simple (wider) XSS

There is a reflected XSS in GET variable "foo" on all product URLs :

```
MainRule id:4242 "str:<" "msg:xss #1" "mz:$ARGS_VAR_X:^foo$|$URL_X:^/product/[0-9]+/product$" s:DROP;
```




