Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002820;
	b=z/PCBWyHMilVHkhybFOL8+f0cYE7TsH+4BpuysLGMPNXkyikPfj8J0Ta6JULY3Y036qZ
	 KRj6U7HpS5SCB1ZZVXR93QX9Cz4NQ3qbJzVbvenSOBMh7Su+UL++MTC9RqD1t4GOPO3Y8
	 jwDIXLkQ6RbHQSt4+8MDqMSlI9Tg7KDAgFYeKyWBhgWu7M3tAM3BWOryYaIM0FPXP2Gnm
	 ESPsadZq1TEAi+4ql3JvWOxh5/G3FXl3sQxPuxx0pMKUpXLEclW0WUgHYhRyYSVKvAXXc
	 5LUr7AJSP9iR9SvDbN3CKzZlvql6yMEWmCcKQS3HW6Lng5MzwZcls9vRD1VGbrrf+Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002820;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=CFoCjo7lhchKOuhBoxM8tY+ZKqZjD1WnnSymrkQ/rKM=;
	b=G2KJSoJaq0KNiexPiyj6nNypwnRdrgZjotKgb4FOJPDHc5SdNgNWwqJck1lEBLCv254C
	 NtZEJWVL9Rv6VUjMIxqv//jmrUtTVl9iYwQ1WbiBxaFjntf8V2odCAZjhXvJzRATj/1Df
	 ZVBx5ABdP0F8lVLIQ3nNzrSGdxDD1fsUVDBD68M3p8JlgMk9udaNBPyl3pDoMjM/dYBDX
	 pwjzdqe/35vBB13NIacISHmKZXHvbJPIKDJ0fA1SRseWxmbLWgXa7IxfNVmixA9dn9Qyg
	 szT5+Hf+WnWxc6Uk+OHwjEb7ZcUOqJeK8FqDzkasg4jZL+rLePEf8qNqv/y6cFvevTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=i2labs.ca;
	spf=pass smtp.mailfrom=i2labs.ca;
	dkim=pass header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=BIwf39Wx;
	arc=none smtp.remote-ip=198.54.127.71
Received: from out-zbxj-a71.jellyfish.systems (out-zbxj-a71.jellyfish.systems [198.54.127.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB69606A325
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:26:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB69606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=BIwf39Wx
Received: from G533ZW.lan (d205-250-77-214.bchsia.telus.net [205.250.77.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmD2K3GmGz8sWP;
	Fri, 11 Dec 2026 15:26:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=i2labs.ca;
	s=spacemail; t=1797002811;
	bh=CFoCjo7lhchKOuhBoxM8tY+ZKqZjD1WnnSymrkQ/rKM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BIwf39WxYQvyorm7P0T2Hj5FcDnetKlZ6jfdBWEbVbG7WpMJDSU4PoDvBkXRWdN7q
	 hOlOdFYGznbkWI9SmzL51/LFtnpCHGQwURdrKIgr7eGL7fabO32K1fCLTY3ZRLDWfx
	 Ll6xZCmaIEzB2Ae7QcQEoeEUle43hqP8Y6u17HIvc+C+vPCUb1/ZPPPwNUnAGZmcpc
	 yDWxPBKlPXFmzGCi9MlJx5cb4rmThN2SsvD34m4A104K762sTWaOhq4yTQKdF97VHr
	 3LH/VlaKqBQb5ScVDLw6MQVvfXWCYqO2KoktvIIfbP7Gt2yP5uLszJvT6bv1FoLZYM
	 ZMt0jtFDVSo2A==
From: Nolan Woods <nolan@i2labs.ca>
To: linux-bluetooth@vger.kernel.org
Cc: Nolan Woods <nolan@i2labs.ca>
Subject: [PATCH BlueZ 3/4] test: functional: Cover HID auth on browse cancel
Date: Fri, 11 Dec 2026 22:25:19 +0700
Message-ID: <20261211152520.12191-4-nolan@i2labs.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211152520.12191-1-nolan@i2labs.ca>
References: <20261211152520.12191-1-nolan@i2labs.ca>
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
X-Envelope-From: nolan@i2labs.ca

Add test_input.py with a HidDevice plugin acting as a BR/EDR HID
device, and test_input_authorize_browse_cancelled, where the process
that called Pair exits while the authorization of an incoming HID
connection waits for the service discovery, so that the discovery is
cancelled and the authorization was never requested.

Assisted-by: Claude:claude-opus-5-5
---
 doc/functional-testing.rst    |  45 +++++++
 test/functional/test_input.py | 240 ++++++++++++++++++++++++++++++++++
 2 files changed, 285 insertions(+)
 create mode 100644 test/functional/test_input.py

diff --git a/doc/functional-testing.rst b/doc/functional-testing.rst
index 3712582..44856ef 100644
--- a/doc/functional-testing.rst
+++ b/doc/functional-testing.rst
@@ -268,6 +268,51 @@ test_adv_monitor_GHSA_hhgc_hfgf_8m4x
 	happens during the ``ADD_ADV_PATTERNS_MONITOR`` mgmt call, before
 	the monitor is activated. Marked ``sa``.
 
+test_input.py
+=============
+
+HID host (`profiles/input`) over BR/EDR. host1 acts as the HID device
+with the `HidDevice` plugin: it runs `bluetoothd` without the input
+plugin, registers a HID SDP record through
+``org.bluez.ProfileManager1.RegisterProfile`` and opens the HID
+channels with L2CAP sockets.
+
+test_input_authorize_browse_cancelled
+-------------------------------------
+
+:Setup: Two hosts, each with a ``NoInputNoOutput`` agent.
+
+	.. code-block::
+
+		+--------------------+                 +--------------------+
+		| host0              |      BR/EDR     | host1              |
+		| bluetoothd, agent  | --------------> | bluetoothd, agent  |
+		| HID host           |                 | HidDevice          |
+		|                    | <-------------- | HID record         |
+		+--------------------+   HID channels  +--------------------+
+
+:Steps:
+	1. host0 discovers host1 until it has the HID UUID from the EIR,
+	   which creates the input device.
+	2. host1's `bluetoothd` is stopped with ``SIGSTOP``.
+	3. A separate process on host0 calls ``org.bluez.Device1.Pair``.
+	   The kernels pair on their own, and host0's service discovery
+	   stays pending as host1 does not answer SDP.
+	4. host1 connects the HID control channel and starts connecting the
+	   interrupt channel, whose authorization waits for the service
+	   discovery.
+	5. The process that called ``Pair`` is killed, which cancels the
+	   service discovery.
+
+:Expected:
+	1. No agent request before step 5.
+	2. host0's agent receives ``org.bluez.Agent1.AuthorizeService`` for
+	   the HID UUID within 10 s of step 5.
+
+:Notes: Without the authorization, host0's input server keeps the
+	connection pending while the link is up and refuses every other
+	HID connection with "setup in progress".
+
 test_kernel_testers.py
 ======================
 
diff --git a/test/functional/test_input.py b/test/functional/test_input.py
new file mode 100644
index 0000000..8b1d12a
--- /dev/null
+++ b/test/functional/test_input.py
@@ -0,0 +1,240 @@
+# -*- coding: utf-8; mode: python; eval: (blacken-mode); -*-
+# SPDX-License-Identifier: GPL-2.0-or-later
+"""
+Tests for the HID host (profiles/input) over BR/EDR in VM instances
+
+The HID device (host1) registers a HID SDP record as an external profile
+and opens the HID control and interrupt channels to the HID host (host0)
+with L2CAP sockets, bluetoothd having no HID device role.
+"""
+
+import errno
+import logging
+import select
+import signal
+import socket
+import subprocess
+import sys
+import time
+
+import dbus
+import pytest
+
+from pytest_bluezenv import (
+    Agent,
+    Bluetoothd,
+    HostPlugin,
+    get_dbus,
+    host_config,
+    mainloop_wrap,
+    wait_until,
+)
+
+pytestmark = [pytest.mark.vm]
+
+HID_UUID = "00001124-0000-1000-8000-00805f9b34fb"
+
+HID_CTRL_PSM = 0x11
+HID_INTR_PSM = 0x13
+
+# s, how long an authorization is given to reach the agent once nothing
+# is left for it to wait for
+AUTHORIZE_TIMEOUT = 10
+
+# HID device record, enough for the HID UUID to be in the EIR and for
+# the HID host to find its channels
+HID_RECORD = """<?xml version="1.0" encoding="UTF-8" ?>
+<record>
+  <attribute id="0x0001">
+    <sequence><uuid value="0x1124"/></sequence>
+  </attribute>
+  <attribute id="0x0004">
+    <sequence>
+      <sequence><uuid value="0x0100"/><uint16 value="0x0011"/></sequence>
+      <sequence><uuid value="0x0011"/></sequence>
+    </sequence>
+  </attribute>
+  <attribute id="0x0005">
+    <sequence><uuid value="0x1002"/></sequence>
+  </attribute>
+  <attribute id="0x000d">
+    <sequence>
+      <sequence>
+        <sequence><uuid value="0x0100"/><uint16 value="0x0013"/></sequence>
+        <sequence><uuid value="0x0011"/></sequence>
+      </sequence>
+    </sequence>
+  </attribute>
+</record>
+"""
+
+# Pairs with the device given as argument and waits for the reply, so
+# that the post-pairing service discovery is tracked to this process
+PAIR_SCRIPT = """
+import sys, dbus
+bus = dbus.SystemBus()
+om = dbus.Interface(bus.get_object("org.bluez", "/"),
+                    "org.freedesktop.DBus.ObjectManager")
+for path, ifaces in om.GetManagedObjects().items():
+    dev = ifaces.get("org.bluez.Device1")
+    if dev and str(dev["Address"]).upper() == sys.argv[1].upper():
+        break
+else:
+    sys.exit("device not found")
+dbus.Interface(bus.get_object("org.bluez", path),
+               "org.bluez.Device1").Pair(timeout=600)
+"""
+
+
+class HidDevice(HostPlugin):
+    """
+    Host plugin acting as a BR/EDR HID device: registers the HID record
+    and connects the HID channels with L2CAP sockets.
+    """
+
+    name = "hid_device"
+    # The input plugin registers the HID UUID for the HID host role
+    depends = [Bluetoothd(args=("--noplugin=input",))]
+
+    def presetup(self, config):
+        if not hasattr(socket, "BTPROTO_L2CAP"):
+            pytest.skip(reason="Python has no support for Bluetooth sockets")
+
+    @mainloop_wrap
+    def setup(self, impl):
+        self.log = logging.getLogger(self.name)
+        self.socks = []
+
+        self.bus = get_dbus(private=True)
+        manager = dbus.Interface(
+            self.bus.get_object("org.bluez", "/org/bluez"),
+            "org.bluez.ProfileManager1",
+        )
+        manager.RegisterProfile(
+            dbus.ObjectPath("/hid_device"),
+            HID_UUID,
+            {"Role": "server", "ServiceRecord": HID_RECORD},
+        )
+
+    def teardown(self):
+        for sock in self.socks:
+            sock.close()
+
+    def connect(self, address):
+        """
+        Connect the control channel, and start connecting the interrupt
+        channel, which the HID host accepts only once authorized.
+        """
+        ctrl = socket.socket(
+            socket.AF_BLUETOOTH, socket.SOCK_SEQPACKET, socket.BTPROTO_L2CAP
+        )
+        self.socks.append(ctrl)
+        ctrl.connect((address, HID_CTRL_PSM))
+        self.log.info("Control channel connected")
+
+        intr = socket.socket(
+            socket.AF_BLUETOOTH, socket.SOCK_SEQPACKET, socket.BTPROTO_L2CAP
+        )
+        self.socks.append(intr)
+        intr.setblocking(False)
+        err = intr.connect_ex((address, HID_INTR_PSM))
+        assert err in (0, errno.EINPROGRESS), errno.errorcode.get(err, err)
+        self.log.info("Interrupt channel connecting")
+
+
+def vm_signal_bluetoothd(sig):
+    subprocess.run(["pkill", f"-{sig}", "-x", "bluetoothd"], check=True)
+
+
+def vm_device_props(address):
+    bus = dbus.SystemBus()
+    om = dbus.Interface(
+        bus.get_object("org.bluez", "/"), "org.freedesktop.DBus.ObjectManager"
+    )
+    for path, ifaces in om.GetManagedObjects().items():
+        dev = ifaces.get("org.bluez.Device1")
+        if dev and str(dev["Address"]).upper() == address.upper():
+            return {
+                "Bonded": bool(dev.get("Bonded", False)),
+                "Paired": bool(dev.get("Paired", False)),
+                "ServicesResolved": bool(dev.get("ServicesResolved", False)),
+                "UUIDs": [str(u) for u in dev.get("UUIDs", [])],
+            }
+    return None
+
+
+def vm_start_pair(address):
+    job = subprocess.Popen([sys.executable, "-c", PAIR_SCRIPT, address])
+    return job.pid
+
+
+def vm_kill(pid):
+    subprocess.run(["kill", "-KILL", str(pid)], check=True)
+
+
+def has_hid_uuid(host, address):
+    props = host.call(vm_device_props, address)
+    return props is not None and HID_UUID in props["UUIDs"]
+
+
+def is_bonded(host, address):
+    props = host.call(vm_device_props, address)
+    return props is not None and props["Bonded"]
+
+
+@host_config(
+    [Agent("NoInputNoOutput")],
+    # HidDevice first, so its bluetoothd is the one loaded
+    [HidDevice(), Agent("NoInputNoOutput")],
+)
+def test_input_authorize_browse_cancelled(hosts):
+    """
+    An incoming HID connection waits for service discovery before its
+    authorization is requested. If the discovery is cancelled while it
+    waits, because the process that started it with Pair exits, the
+    authorization must still go ahead.
+    """
+    host0, host1 = hosts
+
+    host1.agent.adapter_set("Pairable", True)
+    host1.agent.adapter_set("Discoverable", True)
+
+    host0.agent.adapter_method("StartDiscovery")
+    host0.agent.expect("org.bluez.Adapter1.StartDiscovery:reply")
+    wait_until(host0.agent.has_device, host1.bdaddr)
+
+    # The input device is created from the HID UUID in the EIR
+    wait_until(has_hid_uuid, host0, host1.bdaddr)
+
+    host0.agent.adapter_method("StopDiscovery")
+    host0.agent.expect("org.bluez.Adapter1.StopDiscovery:reply")
+
+    # Stop the HID device's bluetoothd, so that the SDP requests of the
+    # HID host are left unanswered and its service discovery stays
+    # pending. The kernels pair on their own, as both sides are
+    # NoInputNoOutput.
+    host1.call(vm_signal_bluetoothd, signal.SIGSTOP)
+    try:
+        pair_pid = host0.call(vm_start_pair, host1.bdaddr)
+        wait_until(is_bonded, host0, host1.bdaddr)
+
+        # Service discovery is now pending. Connect the HID channels: the
+        # authorization of the interrupt channel waits for it.
+        time.sleep(1)
+        host1.hid_device.connect(host0.bdaddr)
+        time.sleep(1)
+
+        assert host0.agent.get_event(block=False) is None
+
+        # Cancel the service discovery
+        host0.call(vm_kill, pair_pid)
+
+        wait_until(
+            lambda: host0.agent.get_event(block=False) is not None,
+            timeout=AUTHORIZE_TIMEOUT,
+        )
+        event = host0.agent.expect("org.bluez.Agent1.AuthorizeService")
+        assert event.uuid.lower() == HID_UUID
+        host0.agent.reply()
+    finally:
+        host1.call(vm_signal_bluetoothd, signal.SIGCONT)
-- 
2.43.0

