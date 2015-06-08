Here are the things including in naxsi to allow testing and code coverage :)


## Unit Tests

Naxsi comes with unit tests. It is very usefull for people wanting to modify naxsi, build packages, test it on exotic setups. We try to keep on as high as possible code coverage !

1. Untar nginx code source in /tmp/nginx/.
2. Setup naxsi for unit testing (from naxsi_src).
 * make re  : This will compile naxsi for run from /tmp/
 * make deploy : Deploy a minimal naxsi in /tmp/naxsi_ut/ (running on high port)
 * make test : Run the unit tests
3. It will give you a pass/fail result.
4. Look at /tmp/naxsicov.html/, you will get a code coverage report.

## Coverity

Coverity is cool enough to allow open-source projects to use their cloud solutions for free.
We do submit builds for every release. If you want to have access to detail results (ie. doing security assessment on naxsi), get in touch with us !





