Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937144;
	b=LoHg9hLkzLfbvDQT/sgqqJStZCCnIPEI6uay8pN+vNEyRvk6xmIdYjy4zneAwBIzkL6i
	 6t5IoEpTGv/84diIRAHZ/ad1joEDnIme3qvDv75XpBye6ac3iho27N6oapKlvO+BRGSTt
	 fzYw3v3HO5zmQYV5anzRBk7AihnvadN6zUorlsdym8GClDFGHRMyl2zBcUSKp9vkBUbPZ
	 S2HCmDRWa0T8qXzMVPBGPh4jZwWKynVBHWcHK7ZLj2QlBZE3lP0LL+oprVYnrp7BeoHYK
	 jEELQ0kNHweAXqwvB6IKXNDbsM2jhro5hAWTV2YM38RMRhwYM74sOuGKillnwEHA5kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
	b=KjytjWxXndbnf/4x7nzZVy++tXtsmEHQju4td1HcN3rk+mygI1QLBSbd7uQ6eE+9yEj+
	 xPbgYl8uEhT9yR08KblzHG2Vg7akqh87Aqa5cZGcWPLvTMHQuIh4NlMj3GIzOTK5GUvPd
	 333xTejztNbtWn1TaAUmTr7arULITMQiFC00at1sXfkyM+ha92y3KSGtpysoS57yD8zOO
	 BplZhIh1OiZDpm3bIxOJEgSOT4fz8Gyl9kgZw4V/v3qXrEZolGfWG5NAuKDbNdRalOUoc
	 m5+olhoCTmbSN2Bf4YSsvOAHWpoHC+i2kAcWCjSyfG7DDxpYvvN9IYhoEDZd78NRyjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOPZaX8X;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32FA606A327
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F32FA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GOPZaX8X
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f0390b0faeso139398e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937143; x=1797541943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
        b=GOPZaX8XIVzt1BC0T/CvduVyfSHODI2Cb9JQVIxfqpLSqbbKWSHg2tvk/mwyN/D4zc
         fTYbLFnsemZH2v6bleO/UnCapdSE3GvILywxaOgfePCfElQN4/Wo7TILdJOJPu9c1z+/
         kUV+m9YMEMNBV0GGGgQopPE1+X0rU9scw9cVLlk7ccYGpgs96LjUYrMBrH2MRMwA4Gge
         RBYoeOu6aLA/iEJYsYk9rljT7CBD5FN4LGo56T0HcPGF9vyUXtsB/iPP+d4Qv6D98H1w
         dg2tDvxkQAjBO1muO/y9miNvme6d4M1sgvtrL4ZCzXlGWnSfPcdzrCwq24aA0WKETvxY
         Eusg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937143; x=1797541943;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
        b=pdDclXgZlfuVIgMVornoajk1ca3k06yNUkYZg2qur22E7JpCOkzs1Tnk/l5VyZIlcl
         Ufl5+sVk8KKU0a4iJ6+u5RUCR+JAG44uDcKc+ZxO7RfIvdV3c0W6dps2PK/+7s/g9h7J
         Qt5oIdENkK+TEbMDlez1s8uYNBgDnUqwk0mZaoZzAcyVQkbYZV3K01oh4Ob0aUTDKXib
         +T3mTRyuc38oNwUO/ldk8krSKEB/SCAozMIow+3WscpwfI8Ihpi1jEZ08rWNstrUkHZo
         kVkHap3rFoy3fFuJBOiLz7pfIasTASaX9KBg9Fuwo0Pi40l5C0xYsKwmd8GY+5/eVaVE
         C6Vw==
X-Gm-Message-State: AB4q+uHvJEN7Wr++HbQCJbA5OcRcXd35K4A2/OuYtz12ikJ9qrwK2ijg
	q3GZNaCmUcSjMWPyeFss2GD43mrB0yUvziG/cy7NAXEntcXmcyyjX1qHCD1SdwzU
X-Gm-Gg: AZFdTZc1h84lek4XThNzAGpS7XsTpsJutex9bJ/kYqzS5DvQd99q9SKpKO3nD5Q/NIJ
	MdrgWVWuQDcBpDp5PDj5eRtBRQep8bB6RHTz70iLWVYYk78j+o+H6AR95SDMzQV/SZ0+VQE6BXP
	oev6VogyH3utq+ICzVgV5k3hQ6t2UwNB0yoICROIsKfT7QXugpGIOWQWkKG399vVfkTyhFFfYxI
	SsjpcvqMdkET35kOk7kWUtbxacvX9eQ+cCWf+nxLAGxKHdpWCsgLHnv4/3V9yhDqMShInPzJ0Qv
	7tKxzJiOOiEF696GUnO5AzdB1YD0CP+9fkF6Cwzuyz7strtDxTYpo1NQn9gm21z0cl7RwL+jd4r
	07mXDIlYjnE0ijRzEjf6Ky517yl/5ofMWofY3WIDlhkEM3z/WrmdKnZTDHlfkySd18gW3olAGRR
	uhNGHdUTqpwlH63K5xHQAMmMzvjKwjOXAnM/Tt+h1yUQzIIKk8jl0AXb5uc+YOYhH4/kUKIinuj
	HfAdbziP65vAp1gnUiD844fsoYVw1/zqD0ALm+LddznZH2S1scIrejbtZFaeXNQJU34vrLI15Hm
	UvNN9obJdWr94j1wh9hxYWz0jWj+a8prNl/X8QKkDhrVHrOUJiRD4KzyCxR+De9lm2W2etnXDvt
	tiRFGgemZxry4XjJDe9in/tOehhhTQzBgff8qQyx6g+D4pssvw0xiku4=
X-Received: by 2002:a05:6122:3a12:b0:5f0:18c7:6dff with SMTP id 71dfb90a1353d-5f06760087dmr665963e0c.13.1796937142988;
        Thu, 10 Dec 2026 13:12:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.22
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:22 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 30/39] test: functional: add HoG restart test
Date: Thu, 10 Dec 2026 16:11:38 -0500
Message-ID: <20261210211148.3821870-31-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

