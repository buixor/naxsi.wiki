
====== NAXSI_FMT ======

<code>
3/05/30 20:09:43 [error] 8404#0: *3 NAXSI_FMT: ip=127.0.0.1&server=127.0.0.1&uri=/&learning=0&vers=0.50&total_processed=3&total_blocked=1&zone0=ARGS&id0=1302&var_name0=a, client: 127.0.0.1, server: , request: "GET /?a=< HTTP/1.0", host: "127.0.0.1"
</code>


NAXSI_FMT is composed of different items :
^                     ^             ^
| ip                  | Client's ip |
| server              | Requested Hostname (as seen in http header "Host") |
| uri | Requested URI (without arguments, stops at '?') |
| learning | tells if naxsi was in learning mode (0/1) |
| vers | Naxsi version. Only appears in naxsi >= 0.51 |
| total_processed | Total number of requests processed by nginx's worker |
| total_blocked | Total number of requests blocked by (naxsi) nginx's worker |
| zoneN | Zone in which match happened (see "Zones" in the table below) |
| idN | The rule id that matched |
| var_name | (optional) Variable name in which match happened |

Several groups of zone, id, var_name can be present in a single line.



Existing Zones are the following :
^      ^          ^
| ARGS | GET args |
| HEADERS | HTTP Headers |
| BODY | POST args |
| URL | The URL (before '?') |
| FILE_EXT | Filename (in a multipart POST containing a file) |

A zone can be suffixed with "|NAME", meaning the rule matched in the name of the variable, not its content.

<code>
3/05/30 20:09:43 [error] 8404#0: *3 NAXSI_FMT: ip=127.0.0.1&server=127.0.0.1&uri=/&learning=0&vers=0.50&total_processed=3&total_blocked=1&zone0=ARGS&id0=1302&var_name0=a, client: 127.0.0.1, server: , request: "GET /?a=< HTTP/1.0", host: "127.0.0.1"
</code>

Client 127.0.0.1 request to server 127.0.0.1 did trigger the rule 1302 in the var named 'a' of zone ARGS.
"id 1302" seems obscure, but you can see the meaning in naxsi_core.rules, or when using [[nxutil]].

<code>
MainRule "str:<" "msg:html open tag" "mz:ARGS|URL|BODY|$HEADERS_VAR:Cookie" "s:$XSS:8" id:1302;
</code>

====== NAXSI_EXLOG ======
NAXSI_EXLOG is a complement to [[naxsilogs#NAXSI_FMT]]. Along with exceptions, it contains actual content of the matched request.

While NAXSI_FMT only contains IDs and location of exception, NAXSI_EXLOG provides actual content, allowing you to easily decide if it's a false positive or not. [[nxutil]] uses this at his advantage.

Extensive log is enabled by adding the following line in your server {} section but **out** of your location.
<code>
set $naxsi_extensive_log 1;
</code>
This feature is provided by [[DynamicModifiers]].

<code>
2013/05/30 20:47:05 [debug] 10804#0: *1 NAXSI_EXLOG: ip=127.0.0.1&server=127.0.0.1&uri=/&id=1302&zone=ARGS&var_name=a&content=a<>bcd
2013/05/30 20:47:05 [error] 10804#0: *1 NAXSI_FMT: ip=127.0.0.1&server=127.0.0.1&uri=/&learning=0&vers=0.50&total_processed=1&total_blocked=1&zone0=ARGS&id0=1302&var_name0=a, client: 127.0.0.1, server: , request: "GET /?a=a<>bcd HTTP/1.0", host: "127.0.0.1"
</code>
