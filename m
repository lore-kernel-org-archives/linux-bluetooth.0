Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269613;
	b=4moclIG/OzNYfrKABfQdVcf5iVYd+lKdjcR08i9CC9oNFY0DJ0oFEoh+qQmQAhDvtHaa
	 XSp4bHjrptLhe6qwgKj1wIYdNOMDV6R48tnF4AHuZvTaoObwiuXBX0Qf0XT38iu5gXqlb
	 LsKztfM+wMNnkVM2p436Uyc7mEbkQKP/H/vJkVjrrtujObMvAtKQpOyqQq1UECDCykYt3
	 SPtx7RThTBbXb/js9CIg0f1DtO+VpPKwRBFcJt9PD1rkfRvv2L981vTH1DWFfy4b0B/ek
	 Te7Nmu+qF5ZPr6JjmNlswno0Bg8js57gFX061pNu1kcOkikALj5TQ/Kzw3qdCf03z6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
	b=cBI2gqLRFsbd2aEzKqQJOj/Ucn3M3EgUCX8sblaPowepnClqb0uRRfubcMQsQAJiN+On
	 cZLiUg9rK5U9h6kL4ikGaL3Jl4K4hx6zzrTgKtgEpI9NOBXTgEGZm+bGKHTpwu0NTbZ16
	 mwREwybNvGl8kEvlG//xFLlEGjoF+oDF+FxBp/OMZvoV1ZkdxQUqVclCmsRlTO7nHbjke
	 s0ybjmyRYA/qZSBmPBz2hlf8P4nwULiIymITOMlXaGOim0j+Kw+7r442r/v1Ilg3P+ndE
	 FuOUMcBPPUHwLno4OoufyoQsJE2txiHAtkwcCMOo/a0IqvsORJQBz0X8mJ8PBpceiFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="M8H2/YU8";
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E309606A68C
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E309606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M8H2/YU8
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7cc2bb73cd9so1184168137.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269610; x=1797874410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
        b=M8H2/YU8ecS51nzNfFwP6mq2ip5XMitHveHcxptF7hXDXPFN0chTTsjMxLPJf2Ko9N
         oXrkph9q3/slRfdK7UHh6VfwZ4pxufYOwXRE/4QoNf+DrEnTvczdA21DnQ0JZBDw7fLV
         1ud/AphNw1/LhWD5p7tQsxOX5TUMgcYdtT4qHe6g8rYSosFk/LgJRWwzw+HWRZgpEzYK
         sCHpm8TySXw4i38dClVeWyetCp+rdhAbAKDe5+SniQUS0jWLOnlG2Y2jfeFbgGxf57EL
         FNRF7lJd+N+fQP0RWlFHIUkYxuh9C0X5WgiAlGYPCHQ6IUzeVje+ap7KmotVXEqia4MB
         llAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269610; x=1797874410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Rxpk+wM8XR6LVZYc4WZq6pu/Npch4UNjpSzE0ZbGTN0=;
        b=SvkGFxBpxu8mxB3pEm+kulYvavlakz57xOxht9NNceCpU6Y93ArwFyLMWADV7ZIkN1
         jfU9LsG5LFTzc2BtHXPHRqOV4xzPQF7UrgU3BwKtIHvEztKeQHdHNAk4AxQMqVCRbiID
         xxHYp2C2YuJDwaVa3J2XdUq7+qpvMXnEm0fIKVQQ2wmTTuAfVZubm8zenMV7ex0eXkes
         YE1OnIXEaMAO9VuZamIDRm3wGE+SB0MqEsD2P+ecasjoBccbuur3WyYCR3kP1UN13d3t
         sTjTfXM3G11oewXvraw/LeuhUsfB542hGv7h8CNf1hO8CiLVQ0LEefQSogw0NX3+AhcO
         po5w==
X-Gm-Message-State: AB4q+uHUK3WI78GjyfReMiDgnCDZEWwOGwPepv/0RdiCqwL5LAyuAmaL
	90RxeZXU3PjNCsX6RrvknijjdAdz79CUheHiUF0dteWWhJ9se8YqPAYIR2aNRz66
X-Gm-Gg: AZFdTZds9Pah5Qliy1QBJ/Yz0NC2Ym4bstIsyq84uvqO/gAvuIEH82dNF72DJahr4lX
	apUIWQUXeBzCPrfrfxis2n3yR64JRac2QYpGuO5QcrKco7eJ032SJy0kW9RywldOYbUYVqomP+E
	lPKyXVWw7tdT6bnGpSUrsWi33cCnB7lzFVjfgeBM0/Bdc09S6lqRogFNSTobkX1gTgT2Ad4ycP5
	0CVot1uhMDaPUwatq7wR/sE8XcjN29W+84N+Sn3xHU9o/1w5aiYiz9m4nWvVQT+9qgy+TRZZY5z
	p/MDp/pTgB7gtWaAfgO+qMde4YKNPpjw2lLcIsub94rpRXJvjpK3+RpZdX3p7uaFy4QNMKI8nSe
	tItoq/4w06HrQxVQPOf+B+PAZwi51ol6lofCChIpIVUuf43yIW7ZJvpkpQtx/4rxMwC1zZhDzk7
	leoSwK8VzhfzpXiF9VdO/2hECIx5VMaC/qogyFM2hn4Pb/81NxoPAb4LuzsZIrHJPjGbfGis0ys
	Y+dVOB71hUEGeJ9aLBSsKcwO8GPXfMD9JyptcRbbA39exO/8uexp1szlpDrzA3FN0XuOJyPjUGq
	d1jRmJar5TCJ5KUJ+OiQIRiO/sk1I5FvG3PJWJiiA1O0CZQMtbLdZufSctoMuqRmcEW7I7yMH33
	k8IcwnB4pUwTdzoIcatUe3IOZN/Lzasn1kqhfHJnETyGhL0UTFxrBbEk=
X-Received: by 2002:a05:6102:390e:b0:7db:177e:826a with SMTP id ada2fe7eead31-7db8df42fa6mr3513064137.15.1797269610236;
        Mon, 14 Dec 2026 09:33:30 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.29
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:29 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 30/39] test: functional: add HoG restart test
Date: Mon, 14 Dec 2026 12:32:45 -0500
Message-ID: <20261214173255.1070867-31-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

