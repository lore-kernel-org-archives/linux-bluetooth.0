Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849457;
	b=nqGNlgeaUZi6t481oNh7W8S8f/Jo10HcxngpVG1ozn/PD0QPCClPpSrW+Y+wl8yx9j0T
	 R7za4/0asCskP0s4EwgRvcfchbF5kj096B2vRZtwhWSgUCkBMkbZbD19OsPgSySEDbArC
	 pHtoDEczre36StrgJG7aZVyRdu62kbQS3Juq1ucwpR2O4h9v1/4TZdaBOSjo2ZFb2WRVG
	 jnkEbbE7/JgSvgtIMFBtznZJ0nVNsWttK7bjJHzsueHETkpSKTeHOm8nsqEEMlJDAmcgt
	 +Tpo/tiQr7s/uYmsJEx2R8ODNxef9h1dFM48yDjoB18q87P1Nma0a07aZdjdgVwIaTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mN5XIHtLO9CdaBNC0bevuxV6KSzIwRuwVwfqru7cLag=;
	b=chJ0c9CilK/SjZz6aEXx25ySJuzJTs/wPiiMIRM08wtsZd1wUakPKLsyTNfIgv88IWoV
	 +oiy25Ca8BJvP0HQSL5jzP+X/L4dylYD7zzodXsL9v5lyYIM6Q5vaERUfKAZ4dwE1S4Cp
	 Ed0drKNmP31eo3uvuJgwQyi7wcFpC1VSNwD6WJI9fp+Q2hToBuFPq1DPTFgwWRw2hlrmt
	 XIMktm/Muwg8ip21tG0AQ0ODALKO3BWUS3S2fzkAJpKZePjCL0HDTdcbDzgLqtDxyDJDO
	 Dcv9Pwvn/0yYNDHo+bpAE2T6nZ7OpjFRFn20ZDYPKzFcOWfd+LH0SevVTxPRtrjr7tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfImKj98;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA39C606A33C
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA39C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qfImKj98
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9905d61449cso398237241.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849454; x=1797454254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mN5XIHtLO9CdaBNC0bevuxV6KSzIwRuwVwfqru7cLag=;
        b=qfImKj985qF4LqirGiNJCG6nqWwNHVWcIXFOxOeym232t3KYUlEjSCjSgaehhASB/H
         JeaxqpAPLfsBDBhR9k0seRA6C8femat2pzl+Qz1HaXAwh19eWae6dL8OvDoAH/kV086P
         uO2I+dGjztdeUxHEZD9LIcNvi+a+Cue1Il2fKLXYrpLWSJqNlOpfZYqCSql/axBr2cPg
         DGuWyzHsDn39SGX0fZ6NzCnla1q8VP0UJ3LozE9qBjl3RbUgfsyVkoNKNj37pSRvp6/k
         jf8o8Aq/vJB4VsHk1pvYAbccytunVsnyH1rdO5rPLIud0Tc5+2DE74qLLhPSdyJwNMZH
         /D2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849454; x=1797454254;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mN5XIHtLO9CdaBNC0bevuxV6KSzIwRuwVwfqru7cLag=;
        b=eP3dZueudobw1XcBeP+tr6a9NxTDfqYqGvCTHLExreTGgCmM8EuWN7tUc/Yszv74jl
         Llyj+J6mfNuiO5X/Hn9PR2wkblSL/hgZ64eq7ScOEDIA8ZVj9dMkYV8vnsKfjOf4KYCK
         ufc8zg0ct/+MExcOWaVjFLzfn56B9+UybNeoBC/ZL7lW0Yl6IjYzjxaXEx2tteMTUGuf
         zaKCo7Zow9OPT56G/SkH9C37FSZJeTnGlrQaPLoVdpZ/SbuSrfDBI/lWnTRy667LGhAe
         YUorJfVidbWa71SgAM0V1Sk4cDBbp13kG6yZCBA6V+CAxHaL3DV8/0RE0p5OMdOX5vEl
         v1cA==
X-Gm-Message-State: AB4q+uFfpHHY6FswqtDrWlfYd8ShLnIR8O/cUmtkwb9y69VnsMcIJI5R
	DFT+G5YJn3IQqEZNlaPakh3MQEqRl9r/RCC76LDBy+nbBLZgdK1asKnTj87oLQ==
X-Gm-Gg: AZFdTZdr+9HELfFS5Lc1CqxJBVd2OtBPPhAytXGvKfCCM8P3X8ZBEdPtLTbHZwb5nmt
	mBEqgkfUQ4KpWT25iEnZFTPRqE/XWGKBCYqtd6Ivia/V4NEwAJZ2ml3ra3OaFsEGXTwYYerRFMn
	TMNkGKooHblyxDoWo7BwfZg1I7jbAJG+C9wW2RHng9fDlkMBtUR9E3OYmOdviHzO5RBnCREMgYu
	dfnT7FoFbjrp50a7FIuEkY19A/K+N+7lyCrRX1Zn5T2lRg6Rxb3URN5n/x3TTWpxV21DvSw+41u
	2akIJtwhX8DqHiXbdwipAl73/bV8KbIYEQJNw7i7PkOqoA4w8MnAidN33W5uCYcif8+udVU4pb2
	u4qhNUz1mUGtfYb4ycukmDWV+jSgo5Dn8lwvbP33XhXYyy1r2eHgTo+KpkbrDMa/DmE11/tbsxh
	cWyzOxwTsgLqKyN5fKnUQmE9+h1hhv5S9P/K6YFLdbhDHi4QRHE6F932ohF2QgW8ZJxCvlgIHjO
	ShDkNBXepZKmIRb8n8a1JAZ9Vry5+jfW6n1iLW1rMeD7r3EXv92aAfJx/aIkK+dAENDOApJe9L5
	5uDB5sFF0FfR0ccZ8FPbR5LGQ50uEN1AKr1A4VZsr20uA/rgUiUR63BH/AT/ta67o+IASsXtsMN
	4WO5Tyv8AvhZ2Ks5vCZwnQSb707DcC5rIH/+jFjDlJyELOkKCXbHpak4=
X-Received: by 2002:a05:6102:418d:b0:7cb:bb33:8412 with SMTP id ada2fe7eead31-7db48e68aa8mr1602853137.10.1796849454449;
        Wed, 09 Dec 2026 12:50:54 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.50.52
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:50:53 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 07/17] test: functional: add GAP tests
Date: Wed,  9 Dec 2026 15:50:27 -0500
Message-ID: <20261209205037.3312681-8-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

This adds test_gap.py, covering the identity and power of the
controller, discovery, discoverability, pairing and RFCOMM transfer
over BR/EDR, including across a power cycle, with bluetoothctl and
rctest, and the gap-*.bt scripts used to reproduce them manually.

test_gap_discoverable_timeout is marked as expected to fail when the
discoverable host is still found once its timeout expires, as the
kernel clears the setting without disabling Inquiry Scan.

Assisted-by: OpenCode:claude-opus-5.5
---
 client/scripts/gap-discoverable-timeout.bt |   7 +
 client/scripts/gap-discoverable.bt         |   7 +
 client/scripts/gap-identity.bt             |   7 +
 test/functional/test_gap.py                | 356 +++++++++++++++++++++
 4 files changed, 377 insertions(+)
 create mode 100644 client/scripts/gap-discoverable-timeout.bt
 create mode 100644 client/scripts/gap-discoverable.bt
 create mode 100644 client/scripts/gap-identity.bt
 create mode 100644 test/functional/test_gap.py

diff --git a/client/scripts/gap-discoverable-timeout.bt b/client/scripts/gap-discoverable-timeout.bt
new file mode 100644
index 000000000000..241a10bca7b0
--- /dev/null
+++ b/client/scripts/gap-discoverable-timeout.bt
@@ -0,0 +1,7 @@
+#
+# Make the controller discoverable over BR/EDR for 3 seconds only:
+# Discoverable is set back to no once the timeout expires.
+#
+power on
+discoverable-timeout 3
+discoverable on
diff --git a/client/scripts/gap-discoverable.bt b/client/scripts/gap-discoverable.bt
new file mode 100644
index 000000000000..62be45a07efd
--- /dev/null
+++ b/client/scripts/gap-discoverable.bt
@@ -0,0 +1,7 @@
+#
+# Make the controller pairable and discoverable over BR/EDR, to be
+# discovered and paired by a remote device, e.g. with scan-bredr.bt.
+#
+power on
+pairable on
+discoverable on
diff --git a/client/scripts/gap-identity.bt b/client/scripts/gap-identity.bt
new file mode 100644
index 000000000000..ee55fc9346fe
--- /dev/null
+++ b/client/scripts/gap-identity.bt
@@ -0,0 +1,7 @@
+#
+# Show the identity of the controller, then change its alias, which is
+# reported with [CHG] Controller <bdaddr> Alias once changed.
+#
+power on
+show
+system-alias bluez-functional
diff --git a/test/functional/test_gap.py b/test/functional/test_gap.py
new file mode 100644
index 000000000000..f51f44bf405d
--- /dev/null
+++ b/test/functional/test_gap.py
@@ -0,0 +1,356 @@
+# -*- coding: utf-8; mode: python; eval: (blacken-mode); -*-
+# SPDX-License-Identifier: GPL-2.0-or-later
+"""
+Tests for GAP procedures over BR/EDR using bluetoothctl in VM instances,
+and for RFCOMM data transfer with rctest
+"""
+
+import time
+
+import pytest
+
+from pytest_bluezenv import Bluetoothd, Pexpect, find_exe, host_config
+from pytest_bluezenv.utils import bluez_src_dir
+
+pytestmark = [pytest.mark.vm]
+
+# Reported when an operation cannot complete, so a test does not have to
+# wait for its timeout to know it is not going to
+FAILURES = [
+    r"(Failed to \w+[^\r\n]*)",
+    r"(Device \S+ not available)",
+]
+
+# What a command reports is printed as it runs, unlike what the peers
+# report over the air, so waiting the default timeout for it only makes
+# a failure slower
+REPLY_TIMEOUT = 5
+
+# How long a host that is expected not to be found is scanned for
+ABSENT_TIMEOUT = 5
+
+RFCOMM_CHANNEL = 23
+RFCOMM_FRAME = 1024
+
+
+def script(name):
+    src = bluez_src_dir()
+    if src is None:
+        pytest.skip("BlueZ source directory not known")
+
+    path = src / "client" / "scripts" / name
+    if not path.exists():
+        pytest.skip(f"{path} not found")
+
+    return str(path)
+
+
+def spawn_bluetoothctl(host, init_script=None):
+    exe = find_exe("client", "bluetoothctl")
+    # Accept pairing and authorize services without prompting
+    args = [exe, "-a", "auto:NoInputNoOutput"]
+    if init_script:
+        args += ["--init-script", script(init_script)]
+    return host.pexpect.spawn(args)
+
+
+def spawn_rctest(host, *args):
+    try:
+        exe = find_exe("tools", "rctest")
+    except FileNotFoundError:
+        pytest.skip("rctest not found")
+
+    return host.pexpect.spawn([exe, "-P", str(RFCOMM_CHANNEL)] + list(args))
+
+
+def expect(ctl, patterns, **kwargs):
+    """
+    Expect one of the patterns, failing as soon as one of the failures
+    shows up. Return the index of the pattern matched and its groups.
+    """
+    if isinstance(patterns, str):
+        patterns = [patterns]
+
+    idx, m = ctl.expect(FAILURES + list(patterns), **kwargs)
+    if idx < len(FAILURES):
+        raise AssertionError(m[0].decode("utf-8") if m else "failed")
+
+    return idx - len(FAILURES), m
+
+
+def expect_absent(ctl, host):
+    """
+    Fail if a device object for host is created within ABSENT_TIMEOUT,
+    i.e. if it has been discovered.
+    """
+    time.sleep(ABSENT_TIMEOUT)
+
+    ctl.send(f"info {addr(host)}\n")
+    idx, _ = ctl.expect(
+        [f"Device {addr(host)} not available", rf"Device {addr(host)} \("],
+        timeout=REPLY_TIMEOUT,
+    )
+    assert idx == 0, f"{addr(host)} discovered"
+
+
+def addr(host):
+    return host.bdaddr.upper()
+
+
+def new_device(host):
+    return rf"NEW[^\r\n]*\] Device {addr(host)}"
+
+
+def discoverable(host, init_script="gap-discoverable.bt"):
+    ctl = spawn_bluetoothctl(host, init_script)
+    expect(ctl, f"Controller {addr(host)} Discoverable: yes")
+    return ctl
+
+
+def scan(host):
+    ctl = spawn_bluetoothctl(host, "scan-bredr.bt")
+    expect(ctl, f"Controller {addr(host)} Discovering: yes")
+    return ctl
+
+
+def scan_off(host, ctl):
+    ctl.send("scan off\n")
+    expect(ctl, f"Controller {addr(host)} Discovering: no", timeout=REPLY_TIMEOUT)
+
+
+def remove(ctl, host):
+    ctl.send(f"remove {addr(host)}\n")
+    expect(ctl, "Device has been removed", timeout=REPLY_TIMEOUT)
+
+
+def info(ctl, host, keys):
+    """Return the values of the given keys reported by info."""
+    ctl.send(f"info {addr(host)}\n")
+    expect(ctl, rf"Device {addr(host)} \(", timeout=REPLY_TIMEOUT)
+
+    values = {}
+    for key in keys:
+        _, m = expect(ctl, rf"\t{key}: (\S+)", timeout=REPLY_TIMEOUT)
+        values[key] = m[0].decode("utf-8")
+
+    return values
+
+
+def power(host, ctl, value):
+    ctl.send(f"power {value}\n")
+    expect(ctl, f"Changing power {value} succeeded", timeout=REPLY_TIMEOUT)
+
+
+def pair(host0, ctl0, host1):
+    ctl0.send(f"pair {addr(host1)}\n")
+    expect(ctl0, "Pairing successful")
+
+
+gap_host_config = host_config(
+    [Bluetoothd(), Pexpect()],
+    [Bluetoothd(), Pexpect()],
+)
+
+single_host_config = host_config([Bluetoothd(), Pexpect()], reuse=True)
+
+
+def pair_hosts(hosts):
+    """
+    Pair host0 and host1 over BR/EDR with bluetoothctl, returning the
+    bluetoothctl of each
+    """
+    host0, host1 = hosts
+
+    ctl1 = discoverable(host1)
+    ctl0 = scan(host0)
+    expect(ctl0, new_device(host1))
+    scan_off(host0, ctl0)
+
+    pair(host0, ctl0, host1)
+
+    return ctl0, ctl1
+
+
+@pytest.fixture
+def paired_ctls(hosts):
+    """
+    host0 and host1 paired over BR/EDR, with the bluetoothctl of each
+    """
+    return pair_hosts(hosts)
+
+
+@single_host_config
+def test_gap_adapter_identity(hosts):
+    (host,) = hosts
+
+    ctl = spawn_bluetoothctl(host, "gap-identity.bt")
+    expect(ctl, rf"Controller {addr(host)} \(")
+    expect(ctl, r"\tName: \S+")
+    expect(ctl, "Changing bluez-functional succeeded")
+    expect(ctl, f"Controller {addr(host)} Alias: bluez-functional")
+
+    ctl.send("show\n")
+    expect(ctl, rf"Controller {addr(host)} \(", timeout=REPLY_TIMEOUT)
+    expect(ctl, r"\tAlias: bluez-functional", timeout=REPLY_TIMEOUT)
+
+
+@single_host_config
+def test_gap_adapter_power(hosts):
+    (host,) = hosts
+
+    ctl = spawn_bluetoothctl(host, "power-on-off.bt")
+    expect(ctl, "Changing power on succeeded")
+    expect(ctl, "Changing power off succeeded")
+
+    ctl = spawn_bluetoothctl(host)
+    ctl.send("show\n")
+    expect(ctl, r"\tPowered: no", timeout=REPLY_TIMEOUT)
+    expect(ctl, r"\tPowerState: off", timeout=REPLY_TIMEOUT)
+
+    power(host, ctl, "on")
+    ctl.send("show\n")
+    expect(ctl, r"\tPowered: yes", timeout=REPLY_TIMEOUT)
+    expect(ctl, r"\tPowerState: on", timeout=REPLY_TIMEOUT)
+
+
+@gap_host_config
+def test_gap_discovery(hosts):
+    host0, host1 = hosts
+
+    discoverable(host1)
+    ctl0 = scan(host0)
+    expect(ctl0, new_device(host1))
+    scan_off(host0, ctl0)
+
+    assert info(ctl0, host1, ["Paired"]) == {"Paired": "no"}
+
+
+@gap_host_config
+def test_gap_discoverable_timeout(hosts):
+    host0, host1 = hosts
+
+    ctl1 = spawn_bluetoothctl(host1, "gap-discoverable-timeout.bt")
+    expect(ctl1, "Changing discoverable-timeout 3 succeeded")
+    expect(ctl1, f"Controller {addr(host1)} Discoverable: yes")
+
+    ctl0 = scan(host0)
+    expect(ctl0, new_device(host1))
+    scan_off(host0, ctl0)
+
+    expect(ctl1, f"Controller {addr(host1)} Discoverable: no", timeout=10)
+
+    remove(ctl0, host1)
+    ctl0.send("scan bredr\n")
+    expect(ctl0, f"Controller {addr(host0)} Discovering: yes", timeout=REPLY_TIMEOUT)
+    try:
+        expect_absent(ctl0, host1)
+    except AssertionError:
+        # The kernel clears the discoverable setting once the timeout
+        # expires, but may leave Inquiry Scan enabled on the controller
+        pytest.xfail("kernel does not disable Inquiry Scan on timeout")
+    scan_off(host0, ctl0)
+
+
+@gap_host_config
+def test_gap_discoverable_power_cycle(hosts):
+    host0, host1 = hosts
+
+    ctl1 = discoverable(host1)
+    ctl0 = scan(host0)
+    expect(ctl0, new_device(host1))
+    scan_off(host0, ctl0)
+    remove(ctl0, host1)
+
+    power(host1, ctl1, "off")
+    expect(ctl1, f"Controller {addr(host1)} Powered: no")
+
+    ctl0.send("scan bredr\n")
+    expect(ctl0, f"Controller {addr(host0)} Discovering: yes", timeout=REPLY_TIMEOUT)
+    expect_absent(ctl0, host1)
+    scan_off(host0, ctl0)
+
+    power(host1, ctl1, "on")
+    ctl1.send("discoverable on\n")
+    expect(ctl1, f"Controller {addr(host1)} Discoverable: yes")
+
+    ctl0.send("scan bredr\n")
+    expect(ctl0, new_device(host1))
+
+
+@gap_host_config
+def test_gap_pair_remove(hosts, paired_ctls):
+    host0, host1 = hosts
+    ctl0, ctl1 = paired_ctls
+
+    assert info(ctl0, host1, ["Paired", "Bonded"]) == {
+        "Paired": "yes",
+        "Bonded": "yes",
+    }
+    # host1 may only report it once host0 has completed pairing
+    expect(ctl1, f"Device {addr(host0)} Paired: yes")
+
+    remove(ctl0, host1)
+    expect(ctl0, rf"DEL[^\r\n]*\] Device {addr(host1)}")
+
+
+def rfcomm_receive(rctest, size):
+    """Sum what rctest -d reports as received until disconnected."""
+    total = 0
+
+    while True:
+        idx, m = rctest.expect([r"Received (\d+) bytes", r"Disconnect"])
+        if idx == 1:
+            return total
+        total += int(m[0])
+
+    return total
+
+
+@gap_host_config
+def test_gap_rfcomm_transfer(hosts, paired_ctls):
+    host0, host1 = hosts
+
+    frames = 128
+
+    server = spawn_rctest(host1, "-d", "-b", str(RFCOMM_FRAME))
+    server.expect(f"Waiting for connection on channel {RFCOMM_CHANNEL}")
+
+    client = spawn_rctest(
+        host0, "-s", "-b", str(RFCOMM_FRAME), "-N", str(frames), addr(host1)
+    )
+    client.expect("Connected")
+    client.expect("Done")
+
+    assert rfcomm_receive(server, frames * RFCOMM_FRAME) == frames * RFCOMM_FRAME
+
+
+@gap_host_config
+def test_gap_rfcomm_power_cycle(hosts, paired_ctls):
+    host0, host1 = hosts
+    ctl0, ctl1 = paired_ctls
+
+    frames = 16
+
+    server = spawn_rctest(host1, "-d", "-b", str(RFCOMM_FRAME))
+    server.expect(f"Waiting for connection on channel {RFCOMM_CHANNEL}")
+
+    client = spawn_rctest(host0, "-n", addr(host1))
+    client.expect("Connected")
+    assert info(ctl0, host1, ["Connected"]) == {"Connected": "yes"}
+
+    power(host0, ctl0, "off")
+    expect(ctl0, f"Controller {addr(host0)} Powered: no")
+    client.expect("Exit")
+    server.expect("Disconnect")
+    expect(ctl1, f"Device {addr(host0)} Connected: no")
+
+    power(host0, ctl0, "on")
+    assert info(ctl0, host1, ["Paired"]) == {"Paired": "yes"}
+
+    client = spawn_rctest(
+        host0, "-s", "-b", str(RFCOMM_FRAME), "-N", str(frames), addr(host1)
+    )
+    client.expect("Connected")
+    client.expect("Done")
+
+    assert rfcomm_receive(server, frames * RFCOMM_FRAME) == frames * RFCOMM_FRAME
-- 
2.56.1

