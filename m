Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269593;
	b=Z0NN4rGKprsXOrs+KGpxeI7t/Y49Jr4Ba4s8qke0hx+PHYFZIpyEgEuHuORL9uGbB1SG
	 3TLjg9GsI65jmOdhJRKVgzFbj6MnEv5mto2yNcydyKwsgPM8WIOB6w5EtmVyzurAhm4bO
	 XULpqhKR1izfQdDac53AYZwF3mJDEglSr8oyvUtO+UrbtwSKqoxpdLdMFYG/0/ON8etJM
	 MSvlg7aQXY08rAkvrKBvf5m8hhtfDQz6z4/9JQ2OZYtNG+K985cplO2HyCcHahZpIrSEy
	 AvvkkpgllDvYfCCHgYYJcv456/3Rp6xxCRJm0CjefbUbUeHTFUxf5Ti8qIcA2WyfA8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tXAoklRpXd+TQQWqx9D4krC1dfyB2bJSpkQB3Ino8L0=;
	b=0nuNF4r6dNLNug22EPrEF1VQJ3Edl9Xx8au2WfurmAUCx1vbVgjbkRL8lTzJdvduiuCU
	 WCobcxinpQ5VeNxWhfPbPE167oYRUbWdyv2Nv4ZODTqX7ZJEUpU0xF/epbGRBhXN1niGQ
	 lfpIDKJHGG3zPA6XiyqTiyMLW3b5qd4/powoVr+1Tnq9pExul9W7NEU8KJy2j4GBX3zA3
	 pNNsLnUy76hWK1Nwh+eG9uIDncwLkvYARgssXKbQg5GAIVXta0nel7PvgpO+yqTGnHK8x
	 Sh5Rpa0nS6EHrEBfAlyPs0Y/375w2Ud0T/W5WoeMEwT17FzcaTtfr5RcrNPyKbgndWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePcj1kCs;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F56606A33E
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40F56606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ePcj1kCs
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso2063479137.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269591; x=1797874391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tXAoklRpXd+TQQWqx9D4krC1dfyB2bJSpkQB3Ino8L0=;
        b=ePcj1kCsEcoCCuuE0VtpwPOHcm+cKInJVXYQlFNBkx9nuYqTDj+Z8Vwwn3ZSIwzUuW
         TwHkcFHfCWIkPXI/TRpimFftMbVk1Twho9HUOvhvr6rLL1Y6waX80DUmy6f8j2VRjFEh
         RAc/nor2URbWyVJjyf7rkPjpTO5jaR0rLQdXkh6X+kSqhYYkYLgAfUzWRelKYQ2YPH4O
         rS6XzBLKLnUfxt+5rfuV72cD7J9CNX1ga9v8Ve7bjCh+tmyORy/uxpxyCzyX6QGmepHt
         t8Mbm62A2ugS21WOdWprtjeXXxkvp1vQXAwblmuxYf+wIW6ymO8c3xAeKrda/6yWneVd
         OhfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269591; x=1797874391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tXAoklRpXd+TQQWqx9D4krC1dfyB2bJSpkQB3Ino8L0=;
        b=a1RoTm1Va7EFw8bH0Ibr3W4mQ11saBw+wdU4f3LiUj1XtZpj+kxVfWI57WHlDTxg7O
         PDCnRphD5C0lEOQ3dG2mASrjb/GZencoxwBKa8DE/Tf5sfV6XXDZDeIVRCAWs6j+p8px
         NhRb58WIEOOavRoFik8Fq4ly0SzYzzmsx/q6y+cWgJQoFVcpcEKfobHbka2IdkK08Hwp
         GYZ8LTcWr1MD92kDeLgYyLLVQZmGY9QW7NhzYBW1epFITuMNKdp+AFx43rIv/a/zDJg8
         QBz9QAR6Arwvybss3P5R4dKmf4eLzEsPw4cyHaWlDRYEXkwm57e5JimmB6Q/D+c1S9Cc
         PCWg==
X-Gm-Message-State: AB4q+uELdqt0Xj9oieaQPlHxGU7t/L0lAbkLroGDCQYVgU8Rkr/OxlTj
	ipfAMk0bq2c145ijt3Iilqj+o2Vy5HIaWvGFJSHNrOZaNl4941603Pcn/sHtOzX6
X-Gm-Gg: AZFdTZcqjstdg8csswhCBGSlt/tEuf4AljSE2ZTwzZCq0OE1XG61D3DfjIyu8uXN1oX
	XgbTDPgatkVnBUrhYEQdBpCbK+PdkE4Vz9IcYDRgKO2Z3vj6+KoBE/g2oc3EVTeX0x1kvjAwgXK
	FwmvhzAX6OfDyzaEwVnDDgyS9+s4jkmcIvN7gpKGWrrETXRueBAuI4Y9iaqQAeQuXiADvmpDcc6
	Ssc3HxARCkZdFOUyELD+o+TcG/TUyVcbrtVfB8y9aqDqALa+3or+fvNedCo+WrvWjpU8QGH7lV8
	t9RnB3YBSbZ0j/INISptjuMNiR0/n8xXxVeGSnYsVQFN/S5Ylqpc25wD8PIycPpqY5AftLDMysC
	LqaUspwP5lZQY5JZUiLCMTv/uayybAl5BMo2AaBLglUo9z1NhXsBvMniVFcK7TVBPbPq3DDMrY5
	UkGoSZgv5+tJ2D5OeYWe98SRAwqFpNOYKoWXrk919VGMpiL/sAVPxoOafqsB2xubu4suBsHrbLV
	wwNZhh0egHJEq2tDtHG9Cwbxvz/h2BXtV2omEyFpKYIjyheqZ3FsERIQ/S7qGMaLJhU6++iFB8Y
	bC7/3GqjqgSrDz6p1MmulIbobraStQLXKlFEcirSyYemiMaBLhk5AQONsQ1ssbJ7Q312kKIzHx9
	4+Tdw0J0ncVp6JRx1u7XZVXzbgvrVBJNwB1smJ7E9qO55AWk4a3kK1Fg=
X-Received: by 2002:a05:6102:1614:b0:7db:38fb:9f38 with SMTP id ada2fe7eead31-7db8df3659dmr3858298137.10.1797269590955;
        Mon, 14 Dec 2026 09:33:10 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.10
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:10 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 07/39] test: functional: add GAP tests
Date: Mon, 14 Dec 2026 12:32:22 -0500
Message-ID: <20261214173255.1070867-8-luiz.dentz@gmail.com>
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
 test/functional/test_gap.py                | 360 +++++++++++++++++++++
 4 files changed, 381 insertions(+)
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
index 000000000000..24c5cddcfa43
--- /dev/null
+++ b/test/functional/test_gap.py
@@ -0,0 +1,360 @@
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
+    """Remove the device, whose deletion may be reported before the reply."""
+    patterns = ["Device has been removed", rf"DEL[^\r\n]*\] Device {addr(host)}"]
+
+    ctl.send(f"remove {addr(host)}\n")
+    while patterns:
+        idx, _ = expect(ctl, patterns, timeout=REPLY_TIMEOUT)
+        del patterns[idx]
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

