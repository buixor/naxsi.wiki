====== A quick note on whitelist generation ======


Whitelist generation process should be iterative.

The first step is usually to generate a bit of legitimate traffic, to raise all the obvious exceptions, then generate a first set of whitelists. Once you put these whitelists in production, the concerned exceptions will not be raised/logged anymore.

Once this is done, learning can continue from your usual traffic. You should then again generate whitelist from this traffic, and repeat until you are satisfied and/or the only exceptions raised are not false positives.

It is a good idea, for the initial learning, to setup naxsi as a reverse proxy to the existing website, and generate legitimate traffic with your browser on it (http://127.0.0.1), and/or edit your /etc/hosts to make your site point to 127.0.0.1. It will allow to test naxsi on the real site, while generating a first set of whitelists.

====== Generating whitelists from logs ======

Whitelists are generated from logs, using [[nxutil]].


I am the only one generating traffic for the website, and did just a very quick navigation.
We can generate whitelists from log files, with -o option :

<code>
$ nx_util.py  -l /tmp/*.log -o
05/30/2013 09:22:16 Deleting old database :naxsi_sig
05/30/2013 09:22:16 List of files :['/tmp/access_main.log', '/tmp/error.log', '/tmp/error_main.log', '/tmp/ngx_access.log', '/tmp/ngx_error.log']
########### Optimized Rules Suggestion ##################
# total_count:2 (16.67%), peer_count:1 (100.0%) | parenthesis, probable sql/xss
BasicRule wl:1011 "mz:$URL:/|$HEADERS_VAR:cookie";
# total_count:2 (16.67%), peer_count:1 (100.0%) | parenthesis, probable sql/xss
BasicRule wl:1010 "mz:$URL:/|$HEADERS_VAR:cookie";
# total_count:2 (16.67%), peer_count:1 (100.0%) | mysql keyword (|)
BasicRule wl:1005 "mz:$URL:/|$HEADERS_VAR:cookie";
# total_count:1 (8.33%), peer_count:1 (100.0%) | parenthesis, probable sql/xss
BasicRule wl:1011 "mz:$URL:/wp-content/uploads/nbs-system-new-logo.png|$HEADERS_VAR:cookie";
# total_count:1 (8.33%), peer_count:1 (100.0%) | parenthesis, probable sql/xss
BasicRule wl:1010 "mz:$URL:/wp-content/uploads/nbs-system-new-logo.png|$HEADERS_VAR:cookie";
# total_count:1 (8.33%), peer_count:1 (100.0%) | mysql keyword (|)
BasicRule wl:1005 "mz:$URL:/wp-content/uploads/nbs-system-new-logo.png|$HEADERS_VAR:cookie";
# total_count:1 (8.33%), peer_count:1 (100.0%) | parenthesis, probable sql/xss
BasicRule wl:1011 "mz:$URL:/wp-content/themes/nautica/images/nbs-header-cerberhost.png|$HEADERS_VAR:cookie";
# total_count:1 (8.33%), peer_count:1 (100.0%) | parenthesis, probable sql/xss
BasicRule wl:1010 "mz:$URL:/wp-content/themes/nautica/images/nbs-header-cerberhost.png|$HEADERS_VAR:cookie";
# total_count:1 (8.33%), peer_count:1 (100.0%) | mysql keyword (|)
BasicRule wl:1005 "mz:$URL:/wp-content/themes/nautica/images/nbs-header-cerberhost.png|$HEADERS_VAR:cookie";
</code>


You can see that so far, all the exceptions are located in the cookies ($HEADERS_VAR:cookie), on various pages. [[nxutil]] will usually try to factorize rules, but here is not enough traffic to do so.

With -p option, we can force the number of pages to be hit before a rule is factorized :
<code>
nx_util.py  -l /tmp/*.log -o -p 1
05/30/2013 11:03:06 Deleting old database :naxsi_sig
05/30/2013 11:03:06 List of files :['/tmp/access_main.log', '/tmp/error.log', '/tmp/error_main.log', '/tmp/ngx_access.log', '/tmp/ngx_error.log']
########### Optimized Rules Suggestion ##################
# total_count:4 (33.33%), peer_count:1 (100.0%) | parenthesis, probable sql/xss
BasicRule wl:1011 "mz:$HEADERS_VAR:cookie";
# total_count:4 (33.33%), peer_count:1 (100.0%) | parenthesis, probable sql/xss
BasicRule wl:1010 "mz:$HEADERS_VAR:cookie";
# total_count:4 (33.33%), peer_count:1 (100.0%) | mysql keyword (|)
BasicRule wl:1005 "mz:$HEADERS_VAR:cookie";
</code>

As the match was always in the cookies, and cookies are transmitted at every request, it's safe to assume that we can whitelist those exceptions on the whole site.

Those three rules can be even be written like this :
<code>
BasicRule wl:1011 "mz:$HEADERS_VAR:cookie";
</code>

If you enabled naxsi extensive log [[naxsilogs#NAXSI_EXLOG]], you will have more detailed output, including sample data that triggered the exception :

<code>
# total_count:18 (33.33%), peer_count:1 (100.0%) | parenthesis, probable sql/xss
#exemple (from exlog) : 'csrftoken=...; __utma=96...; __utmb=969...; __utmc=96992031;
__utmz=96992031.1369940344.3.1.utmcsr=(direct)|utmccn=(direct)|utmcmd=(none)'
BasicRule wl:1011 "mz:$HEADERS_VAR:cookie";
</code>

The percentages that appear in the comments above the exception correspond to :
 * The ratio of this exception among all the exceptions triggered
 * The ratio of the number of peers that triggered this exception among all peers

Those two indicators are of great help to differentiate false positives from real attacks.
Usually, an exception with a very low percentage indicates a real exception.
On the other hand, if your website doesn't drive much traffic and is publicly exposed, the learning might be biased by the fact that, even if the sea is full of fishes, the ratio of malevolent bots versus legitimate users is so low that hack attempts would be classified as false positives.

One can as well filter events used to generate whitelists :

<code>
 nx_util.py -f "country = FR"  -l /var/log/nginx/nginx-blog.memze.ro_error.log -o
</code>

This will imports and generate whitelists only from events coming from French IPS. (Requires python-geoip)


====== Applying whitelists ======

Once generated, you can directly include them in your location, and reload nginx.

If you repeat the same navigation scenario, you will not see exceptions appear anymore.

Naxsi whitelist (along with naxsi configuration), is always **location** specific. As well, naxsi will not handle internal requests.