Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005897;
	b=ZNZSwMBVAcaOBA0HR0dEy6ov0ZlAS0CNeIwH50oYRyM00Jl9MXgYyTdRCtkfWCBEd+w1
	 +KasF3w17Eoc3Ocz5cxTTwZbio3SNrFuMVcwa4wA6lQSk/eSnJIJoIma6i8GhpU2QVFSp
	 bZhxxKwU9MAMTc5uTD0p51oDagnaN7WY7B3A6cbswrPbeG3mjtetTIc2mCL0+tQetFcH0
	 xnpft9r1fONYCSkPyGRNJ46mjVz1PeKRPZ4RrFS7cFcZ93XrYlMeUXU54VZ6MMZ91MrNR
	 W4GHTI4arxWxdaIDkL72oPCRKVLHxGzl72eQFozIEdwtus7hrc5e6EXREw5qZReD/Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
	b=JAkqwwR/8u7fCxCSl89cQ5KFBhGA6x6zuZWLy0eZmacw9bT27z04yQt6nNX+wu703Ple
	 K8xcXteCNl7V0HK0qOMW8ffRP9LEaeeMnUB6XObTgqMHLfChGsSFcQO05ft8HD4ptGSTI
	 dYbM5GSypPHgYVoiIfpoikDLVeaoOlnJuzdN+iHoUJ7bktMYHlqOIjervSiFc9p8cKv5p
	 zqxb4c9dbUMI7r9pYkRaXR6dJD84EPj08ba2VqOp4y3BbAm8wHveQEZOGD0zTXE3vgDGX
	 zvqQ6nkZbknN5OBVWh14FqbUZOATj/XI4hdvjJksgqT6+XRfDwT5sOgjmYNgUzx4OEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyhAzfpm;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92E8C606A680
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92E8C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GyhAzfpm
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db2031924dso684875137.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005896; x=1797610696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
        b=GyhAzfpmFc1Mq6YM425hlFiT42I6IEJ2j4jWiPCA4z8/j36nytL8nlZGZzga5lie/4
         eFTb+wtqHjCBlr+DPvAL9mrPP1XIRSFGnmkU24qqSu6qyZFNuGRiuyMs64+qowswBtDC
         HbXrx4+7EoW6lBSOO7WwT0FlEHYRgW3r1/j6xUKy3+7M6UjgAP2DMEiAH6yWlupTjtbo
         Rhbe72behE+SklqfQx12XuU/NQZkrh09UDWv1BkI7YfAa8ANpceT9NzthWBJVkzEPluv
         PQooBKWldzGt2SRd0/KYAIcr1rXrd5lBx2x/W3MRyV56GffVps8qH7v7qEOC7/ysQQd6
         K8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005896; x=1797610696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
        b=YDkTRes1FqHx6cTadVZ7ZErgA7SKrWWuDSd1mZCsaP7TQz/06I19VPg9yQagBu9Ad2
         pUHAQbvY6LHv9r1EDsUJ77+tfBqC+4/HKD6JJyGPhGCHL9gup6GiunEg1EYuTE38uOw6
         klCE53kaV9IHs+n4M0j65yq3Btzy608H9ljIMvsRgkMunH/9lA7DRYDvms4y0o6i6sQs
         2Gzd2m7amL5FTAlrrebvhA3DlXTYfwl4xrB7DphSeDpVuNGWrnwFME6OFfnmirh3Q1zT
         D5DGkF+vvvqT5HqFaaDsZWLdXnYu1HMiR4nMkj0dDRbK9+HC/Z52fnbTUFw7ZGIIs8f/
         piQg==
X-Gm-Message-State: AB4q+uGFoMj+n4/1NG2ZpnmRdKceQZ285p5Abhq8Pmq38U9FlO7O88E0
	KUInXMB/ijNaL/vicmdUY2JdO3jwRLGmc7ZJ9t8o/aD4XeQjSZ61xyoOuc3h1fbm
X-Gm-Gg: AZFdTZdJi7KVZOGljOWrWN1AJWHE7yjrjw5pb1v3xcLMHs3TNp+zEiJ7PBCKZ+q1kGu
	9WTACxS9vk/kt3jAPXYnLjPCabdaSnQPfSrLuS9qXl5WDe8/nkfrdVlJnNTMv9/2r9VKODueEhJ
	VmItO4+56bD8yq9qIIBaruKQEo5vkwjbj7UDA/dcXKR2UBHcUurRZWLG3ZKT/fKVkltTpceYvfs
	sq9yZ6EkT6twfxADSEstli1ldBh5SxaWZtHiVnEG+XyB0EENS6m6AcXTEbmpdaH1dFfmnQ6hM9s
	Mp6DgkXCWIxTR3HPf1nmNrt+kAgIfAXBL6rb/s+6t+jHWxHfIRt6xhqhDyzQ6vbBl7SuaxQgTzn
	C9b3qYmn79PxODtTPi051w4TRk2vSobz8OpTMqyGQyeO/nIAgk4T63AuK+RVyWoBomUlAc8LDwb
	CIWeeHIQlBFn27+YF9L3qyzPyt5mljb4jvPso1GROT8bluKJEE5MnaKLkl+bXXUgYB/2bkJU+At
	c3kOXOK3I9mtzF+DuMbFRZrepkaDdEKdRW/cSFvSuRYhQii0F/Yz8QDFiG2LFbA+OCwi2SjXyiW
	YTsf/8WV32Pe//fnkQTfxm+pUEx92ZyPq1bU/RDwIjzro20j9FES84eEy3DFMNoGxOGZ/eqh1Hu
	ThJvL2blwOwiBPUfI6I1o3HzXydNJ+EfT9i52Ae+1xw/BRJd17yBKqEQ=
X-Received: by 2002:a05:6102:943:b0:7db:2663:2640 with SMTP id ada2fe7eead31-7db732168b0mr2856747137.18.1797005896285;
        Fri, 11 Dec 2026 08:18:16 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.15
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:15 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 30/39] test: functional: add HoG restart test
Date: Fri, 11 Dec 2026 11:17:34 -0500
Message-ID: <20261211161743.4125097-31-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

