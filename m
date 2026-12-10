Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921442;
	b=hhDSKoGRkevWSG3IiNvU9iG/WCJIy6/S7DRckfOn7zo1UBdNu9Qha61ItbPugPvhqSHC
	 xyFyGFAmusHwEoWe6zDS4znibL5xTshSWQBJIg3uySNzfV06W0RedBczl2FUwuAJb512e
	 VILLtBzCnes494QtEiHqtn5A89C5HtaQ5loYMduGPWuwalh1G0DU0OWFLU9lfSfM5YXU5
	 d6aOjJaw+tSu1kmYAy3hHnCi70S85EX/32nghvqsr/XiIa8Zo3/MFAP5FqSlc6r4Yv1Pv
	 cCZrTALlIEOZhg16D+WluY4ZOMFDJMZnju7hopo244FRlkKbkENGUkMODlPzlU7X1PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
	b=AE76B46tzuR/Ip+S5I5r83syjN+RfeeQDUM6ZkFbFXvn+uxBQf7nPIu1//UcR+l2KVoP
	 iTapZUDoPjcrsedPXCr53fAZu4sI1xkUzePS1ketGDC2XSl5/dNJpGNoSNl52OfJTliom
	 bZRzaTbRz2Lstxh5rEgRWcuFABwiG1ek1r0cjoqDeg/TTgMtCYGCiMKk0ZHx8sBxzfnvZ
	 6Gj6K0lCVlBVZJsQ/vWS3Vq3t7F1NoDAs9+SX7nr/z/Th09xla1NO6z1OdvkdiV63IIO5
	 /MOpSf8SAUf2xunu41ztTCvwOy7h6oeCt19zCXZ1O9wEIbLjROebr0W6wm/Kv15GGBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghpEOBtA;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6534606A339
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6534606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghpEOBtA
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-99071945aa7so1078000241.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921441; x=1797526241; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
        b=ghpEOBtAv6PtbsUyCPXma/49DqmP4rcImjWZmDIbaoGsTEzdNIiOOyjUsS+v9uO+1L
         Vw/zb32cGv12rpFrEPsH+3CFoQdy4ivc8sZF7aymCw/GR1t4gUCbW0MWx89qXQXW2+bn
         Urt0VVyG78aG2fLcq4kUJmom6/BAqb/T50y5L/atWWqYT+2e9qad1drvUg4tenmoU2Vv
         kUnvF8bMPZ0ibgWT7FLQaOgeqDymFZlFXOynW2wbNY6re8Sf0ACUSkIatmGMvMX+qI0Q
         QJMHPKcr18HqI1euic7xJhGxMSZBFhF5uIJaB0Ot8VK+X2FbImWqX5KABM2I3Tg5X6NW
         M4QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921441; x=1797526241;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
        b=zwY2Rl9WEVgaxzar3yzp0EkgDvwFSQ6lhAgQcANU8Sg6sOxYa9ervs4/Fycz0n5StK
         lFiIajusPq2QnMD0J+x0TdHJCBevhYHCfuSYwTAw8s9WX2983oZijdCkZqcb7iH6Sl41
         L5a3NaBCDBRs8n+y/XzUWeuTGRCJHOCIns1tQU6ZHzgnfqrJPCiOgSBHN+eVs/ogYl5b
         JC4Qgsy74gomK9DWA0NDTrYj9oGUSDFrvLNJdvbacgxJY7WZTDaKFcOab92rxeaKLBJy
         TiP7espbUwnD2dbC0ROqe4A9JofODKs2fG/0OR29/x0YjOSIqRO1AduvQA1HndgLFvGy
         AgaA==
X-Gm-Message-State: AB4q+uFePeM0dF57GTrTsqvBg4qzxF+eawrZpZQdhGCpPJcK8wsyxwLa
	F3XzOS7mdEu+9Ge9BSlyYPkmH0o2eTqcPh8zC1v6XM3Jk2uFgCMcqxcsP4p9n4OZ
X-Gm-Gg: AZFdTZfvJ3PmiGHahYxuy+McAycAmJMqNF2PH0g0GcX7Vg+6R4z59b9LdBfkrjamcjr
	xjC6SFt0eWNob5dkwaa981sz+s/YLDak5pfwx737OdqA+9Ql6rUTMHaCJclaq7lvYCtZnipK1LF
	8y1vI1KQszf8BvyHJwJ5WvRM80WTS2cePNzFcy/gdjiWwn5ZjTk7iB4ekufTa53c/EofgJ/MiKu
	1ssEP0IwEgXGnboDGGFJbWxiCv0yDbFhuvQsO3E9y4f+hvYZ5FKpzshkKr4e7cA6BDnp1wLGi3Z
	uBSZESUSqQ5dnL5DLdKKzvk/FLjQLf/V+Rb34lAYJ/MsFhXTZeHNJgfFFDP+n8onmGHnVJVzTZK
	gCY9zbJ6fmA5p8EnNIIzGN5qLYtnQPQ9by9FNgSgU9I56ajt1Lg3R2XBM3L1Qj99V+LOH/ZWoo9
	54KO0HisbjytjhATWQsiXklpKIsDmIn1oeZ02/JXElmXSPexOkG2JfTuOlioE7Vk6YJg0YO9nkB
	9U1Xv6/lm/hoBerEq5EfpEvOXUHRudagwmphR8Wa4M231qLvj5bAJGz1+2BcU6MgVLTOFSFZp4Y
	18WhrIibkUwymRMKHwHPuh6h7PIlNjddSSlZxnJRyG6bDtgOz5IQ8I6aGcWUPOjtKfAxIB67Fb1
	YkYRHno1Hr+V3uBLAIpzUWPaXUKugY8PAF9p5vQw+Uttzvo6Mw/fgwFw=
X-Received: by 2002:a05:6102:6058:b0:7d6:49a9:fa61 with SMTP id ada2fe7eead31-7db48f16fa4mr3871341137.15.1796921440619;
        Thu, 10 Dec 2026 08:50:40 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.39
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:40 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 30/39] test: functional: add HoG restart test
Date: Thu, 10 Dec 2026 11:49:54 -0500
Message-ID: <20261210165003.3579200-31-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

This adds test_hog_restart, restarting bluetoothd of the HID host while
a HoG keyboard or mouse is connected and checking it reconnects and its
reports are received, and the restart_bluetoothd fixture restarting
bluetoothd with the same configuration and state directory, stopping the
restarted daemon once the test is done.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/conftest.py | 91 ++++++++++++++++++++++++++++++++++++-
 test/functional/test_hog.py | 36 +++++++++++++++
 2 files changed, 126 insertions(+), 1 deletion(-)

diff --git a/test/functional/conftest.py b/test/functional/conftest.py
index 5ee3e15e43ea..33cae16f87b5 100644
--- a/test/functional/conftest.py
+++ b/test/functional/conftest.py
@@ -2,13 +2,15 @@
 # SPDX-License-Identifier: GPL-2.0-or-later
 import os
 import re
+import signal
+import subprocess
 import sys
 import threading
 import time
 from pathlib import Path
 import pytest
 
-from pytest_bluezenv import rpc, utils
+from pytest_bluezenv import rpc, utils, wait_until
 
 from .le_utils import host_setup_is_le, pair_le
 
@@ -350,3 +352,90 @@ def paired_hosts(hosts, is_le):
         test_agent_pair_bredr([host0, host1], True)
 
     return hosts
+
+
+def vm_restart_bluetoothd():
+    """
+    Restart bluetoothd, keeping its configuration, state directory and
+    log, as a daemon restart of the system would, e.g. systemctl restart
+    bluetooth.
+    """
+    pid = int(subprocess.check_output(["pidof", "-s", "bluetoothd"]))
+
+    with open(f"/proc/{pid}/cmdline", "rb") as f:
+        cmd = [arg for arg in f.read().split(b"\0") if arg]
+    with open(f"/proc/{pid}/environ", "rb") as f:
+        env = dict(var.split(b"=", 1) for var in f.read().split(b"\0") if b"=" in var)
+
+    # Keep writing to the same log: the output of bluetoothd goes to the
+    # host plugin that started it, in this process
+    target = os.readlink(f"/proc/{pid}/fd/1")
+    log = next(
+        int(fd)
+        for fd in os.listdir("/proc/self/fd")
+        if os.readlink(f"/proc/self/fd/{fd}") == target
+    )
+
+    os.kill(pid, signal.SIGTERM)
+
+    def stopped():
+        try:
+            with open(f"/proc/{pid}/stat") as f:
+                return f.read().split(")")[-1].split()[0] == "Z"
+        except FileNotFoundError:
+            return True
+
+    wait_until(stopped)
+
+    job = subprocess.Popen(
+        cmd,
+        env=env,
+        stdin=subprocess.DEVNULL,
+        stdout=log,
+        stderr=subprocess.STDOUT,
+        start_new_session=True,
+    )
+
+    return job.pid
+
+
+def vm_stop_bluetoothd(pid):
+    """Stop a bluetoothd started by vm_restart_bluetoothd."""
+    try:
+        os.kill(pid, signal.SIGTERM)
+    except ProcessLookupError:
+        return
+
+    def stopped():
+        try:
+            os.kill(pid, 0)
+        except ProcessLookupError:
+            return True
+
+        # Reap it if it is a child of this process
+        try:
+            os.waitpid(pid, os.WNOHANG)
+        except ChildProcessError:
+            pass
+
+        return False
+
+    wait_until(stopped)
+
+
+@pytest.fixture
+def restart_bluetoothd():
+    """
+    Restart bluetoothd on a host, as systemctl restart bluetooth would,
+    stopping the restarted daemons once the test is done, as the host
+    plugin that started the first one does not know about them.
+    """
+    restarted = []
+
+    def restart(host):
+        restarted.append((host, host.call(vm_restart_bluetoothd)))
+
+    yield restart
+
+    for host, pid in reversed(restarted):
+        host.call(vm_stop_bluetoothd, pid)
diff --git a/test/functional/test_hog.py b/test/functional/test_hog.py
index a8559f1b59b8..cb18abdf374f 100644
--- a/test/functional/test_hog.py
+++ b/test/functional/test_hog.py
@@ -383,3 +383,39 @@ def test_hog_idle(hosts):
     for report in REPORTS:
         notify(device, LOCAL_REPORT, report)
         assert expect_notification(ctl) == report
+
+
+@host_config(
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+    [Bluetoothd(conf=HOG_CONF), Pexpect()],
+)
+@pytest.mark.parametrize("hid", ["keyboard", "mouse"])
+def test_hog_restart(hosts, hid, restart_bluetoothd):
+    host0, host1 = hosts
+
+    if hid == "mouse":
+        script_name, reports = "hog-mouse.bt", MOUSE_REPORTS
+    else:
+        script_name, reports = "hog-device.bt", REPORTS
+
+    ctl, device = hog_connect(host0, host1, script_name)
+
+    for report in reports:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(ctl) == report
+
+    # Restart the stack of the HID host: the link is dropped, and the HID
+    # device, bonded and still advertising, is connected again
+    restart_bluetoothd(host0)
+    expect(ctl, f"Device {host1.bdaddr.upper()} Connected: no")
+    expect(ctl, f"Device {host1.bdaddr.upper()} ServicesResolved: yes")
+
+    # The HID device keeps the notifications enabled for its bonded host,
+    # so they only have to be started on bluetoothctl to be printed
+    ctl.send("gatt.select-attribute 2a4d\n")
+    ctl.send("gatt.notify on\n")
+    expect(ctl, r"Notify started", timeout=REPLY_TIMEOUT)
+
+    for report in reports:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(ctl) == report
-- 
2.56.1

