
* cp mytest.init       -> /etc/init.d/
* cp mytest_service.sh -> /usr/local/sbin/mytest_service.sh

```
# touch /tmp/mytest.log
# tail -f /tmp/mytest.log

(When: /etc/init.d/mytest start)
Service started at 20:21:46, PID: 23300

(When: /etc/init.d/mytest stop)
========= [TRAP] Received signal: arg-TERM =========
```
