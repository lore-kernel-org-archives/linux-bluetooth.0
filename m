Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921421;
	b=nGPq4w5ykOlULbFku3DrJFRiF8gPUqXw+egbO29NHfOo8fJloVml+gfOOznZrEx4Egib
	 dfVgzZTEcV7f0bVOHq8x9qK3LTfAVeHi8kmuxIRr4mE8sltcV04j5o1iz6f8PWxji+QGn
	 /2/5PfCzT8E/c1TZpNB8MAZkQKHFeOK724/SWYK3ixASZjUQF6Kf20FomFndqZ/ZVyoWd
	 6Y9a/df810sjDMeVAqKQDGv1EsC+TQC44IgmyygEHl5F1cowuHmHpJ3OKLYB02tVEcGB5
	 Rjo1LURBj4gX0k4ksR9dXw5gUEzpR8TKSbqy3BTZnLeE/mgH18P6eoQUXNJufHRR4nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mN5XIHtLO9CdaBNC0bevuxV6KSzIwRuwVwfqru7cLag=;
	b=JHQgFqCVjsh+NSYK21NUcvXbMApcGrKcg0NlOKnsjuyxQP8C3rhMxVu61yem8WwIZFcv
	 2DT4qlBm7f0bOeY2oc3ymjK/5850jS38eJAPqfq3KaHV42uq2icQHQiZy2qd8Cd8c1URf
	 2gf1zs0NMFe2uhkev/DIWbVYysjw761CNvsTy/ksaY7s8Sh/yZuY1U1QAVwfCYJoXC7VP
	 K0XTDxRBT4RYvZygY5kWweXutnHr2BA80tMK9dXeVEtjpAM2KD6ZtYhODgVqL+UoG1UL2
	 B6TXLlG3M7di3a/ssreDgVMpqfMb389Mlz5gUutRgFwkKpXmnXgHeo8Q410D0BA7C8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpAQC6Xs;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A674606A33E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A674606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DpAQC6Xs
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7cc0ccc2fddso32971137.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921420; x=1797526220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mN5XIHtLO9CdaBNC0bevuxV6KSzIwRuwVwfqru7cLag=;
        b=DpAQC6Xs9289lCXZHVwkYIRhiZLG4nsc20LnQAaO4rd/pkimxHQ3KOJ1fxfytzFhou
         JTtmVIwMtQqSalgqsmyOpKShNGCcAYUiYbOsQHmIq7/YBrBxpG3R0X2Zw8y8hqpA0Pex
         PVXQsCYvNBwP4sCNZdQYTZywb1pf5HdOcDl4Fih2kV5IhH1f83oJb15902ugJidXC3vj
         FKCCPL7b5znzFA2k/0zoAA31Ja7lnjQK140LiKMXirDMMfRo1HsA3s6TAelPSYTw95m1
         OG5jlaqbWTVsjWF9ms0fLi3r5zgcTKgy3d87GwRbp8gTlbO5etEJ6J0rC4TESy1INcAi
         TCVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921420; x=1797526220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mN5XIHtLO9CdaBNC0bevuxV6KSzIwRuwVwfqru7cLag=;
        b=B1IgfY8D+kMxj9i12tG8201EXEkmu323Wkx6c4Pizldn5uX+qYc9tPraNXF46vKrg2
         kWdbLiICrj+CZbHu/I58T/lg/mKar97IkbdwaED7lcmtPmWPZtBVnIOIvHwZRythnP5n
         t2PK8RjJhVnPhyvI8SKcXuKRK/LkHSKY8uUR2PSax9LXtRVer+0WknW+/YgZEgMp+8Vd
         zgq12ncn6fxqPdGDYc1XeRSVJ/YTXfYh/ZH7PuXwWs3GKtM6BHYfaZWcBM/tTzzNAAkV
         m4I0OvM+Wdun6xn7onAZKfWMtOJPRW1kG7zrJFdPDhgDZhipNjZdMLRfoNEAvSbf5bzr
         khLA==
X-Gm-Message-State: AB4q+uFUhDl8e82JZsIySOgFM233duSrpwE6WLsldCf1Gg3ACv00T66c
	IEDaQusRLPovQjTt+x0XQzMqDIQOiq+7kteHAbqIJha9LD4wWYS1oo3r+eQkzBqh
X-Gm-Gg: AZFdTZdqcQZCy64i6CPOJ5DO166Df2TINkCVu+5eCXRvRujtR/BnURY0ANj8GByNE6H
	fd9PlzX8dCped9PKf8PhwAlekhRwb1LMOM81OK0RxmRK/KegiwDqvTQPXHTJTf3raIp3yO7TnuW
	NpojexUd8OpQa4nrVk6OmlZ/7nebSKbnsXFHJt+3mxu82AuWtuFo/5+67NFMnUXCDkB2SbYCNuD
	95PUKDrcZDziQjzNkhy7r8/4IXF/SnaDdx0EgvyQ9S/dkb1bPdzamHB3fL+99OUJeSFkm6uALfs
	Qx2w6th1UqZHPQ9ge9NXA3MTp7YukLsShNkcSGD6ty0zWWeqpqtugmI+GHmZ4FEgNwVmjESl+7O
	eX3okYJIGiIYIrArb/rVLKl4jmhoft1w7JvGh55iM4YDO9xqLOH+fNSqvNkywmyPLhO8eT1itiW
	2g7ELi1BnSF1YZHaw2xWBprayXNBHnzlur6GIWeO00cuAw3/OlIFqjTwHcGl01H4hmVFQ+zVQnK
	f/0AbwaL4UIKz6jgIfT0duLVWK9xG/vVWAuWTfZ1Sx8WU8qOUJjZAmcFmeGqTgkrZ/k4cbd3Mkb
	vAVLBEa6Gp8zq2V/axD+eS6VhYbTL9mUMbHbuDpOhKtAVnEDGFG0NDf0RP5fsC+ECZ+TPpLZRWc
	j/t3NFomlxzX41K2ktjXA8h6+j727F62vdV8d7KvtsRahHdr6sV2u+uA=
X-Received: by 2002:a05:6102:3707:b0:7d6:56d3:f179 with SMTP id ada2fe7eead31-7db48adb720mr3975805137.5.1796921420119;
        Thu, 10 Dec 2026 08:50:20 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.19
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:19 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 07/39] test: functional: add GAP tests
Date: Thu, 10 Dec 2026 11:49:31 -0500
Message-ID: <20261210165003.3579200-8-luiz.dentz@gmail.com>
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

