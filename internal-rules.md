# Internal rules

Internal rules are rules that can be fired by naxsi.
You can whitelist those, but you should never have to do so.
TBD: disclaimer


## weird_request
 * id: 1
 * action: block

## big_request
 * id: 2
 * action: block

## uncommon_hex_encoding
 * id: 10
 * action: block


## uncommon_content_type
 * id: 11
 * action: block

## uncommon_url
 * id: 12
 * action: block

# uncommon_post_format
 * id: 13
 * action: block


## uncommon_post_boundary
 * id: 14
 * action: block

## invalid_json
 * id: 15
 * action: block



## empty_body
 * id: 16
 * action: block


## libinjection_sql
 * id: 17
 * action: ??

## libinjection_xss
 * id: 18
 * action: ??

