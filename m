Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002838;
	b=XOChxsiKqOy4fEnNsS7FhLIlWB7FaAAsQVluJ+a73ZFKCONfQ6RRikaM6FHc0hz59tBe
	 7LuA87UTiT/6lcE6vGE+SX854FgYCTAb/lrBIa2XDf2gvMBTnJmNJieXyGu+oFcTNXnLM
	 q7RGCQkZxm8LShfLDKG6/1CLBL8+ciAl/bU2gSdWDOe29GRDJ8BVjFa27SjhlTqQz9gBt
	 vZia2aBlgTxak3xqLvk2dIXtJGlbdx506JzaGJTG7rxnT1d/jy25EosDAqwcDvHdfiEa7
	 8JTvd1cSDPzrgnnFUfv68vMqp1Rilc6cGUqoyls7/eNrkZahlbk4XxEQUWHw7904Vfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002838;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=IMCrD2EUCfksX9iBYvbxfRIKxVYHxyRM1SAKCgXmwRI=;
	b=VK/slGpOgODmpbOQN1cx3VT+2kWUPPOnm1CyAHTq9XQzaj/sYGBCKLwY5tzQzXh8QOQc
	 Dhtj3DayvgK70kFPOL2N97B46Pu1vpwwUivRSy0uTNdznVVQDhnTmly5elYh0+mFowoWh
	 grUZ1RRzI3msjCjWhNjaosSLZJb44Y69Q2uhZZ5KXitpBp/GIoF9QVLkBL1frK8wf55Dd
	 4QQ+WI1oy4EgNBx9HuyBqtwn3vpPGFQ6aY8bcMZuVvu5gf0JBgbeAfgsHzCJqBJFyT5qV
	 VsRUjjmP4GiFQ1ByaDad3OY1Svk/MgcBPg7g1RtePp7/S0UdWRvfOZ8Mp93+gbwqjYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=i2labs.ca;
	spf=pass smtp.mailfrom=i2labs.ca;
	dkim=pass header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=fOKAMBWi;
	arc=none smtp.remote-ip=104.207.68.23
Received: from out-93wp-a23.jellyfish.systems (out-93wp-a23.jellyfish.systems [104.207.68.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF98606A31D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 15:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF98606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=i2labs.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=i2labs.ca header.i=@i2labs.ca header.a=rsa-sha256 header.s=spacemail header.b=fOKAMBWi
Received: from G533ZW.lan (d205-250-77-214.bchsia.telus.net [205.250.77.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jmD2N02nLz8sWQ;
	Fri, 11 Dec 2026 15:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=i2labs.ca;
	s=spacemail; t=1797002813;
	bh=IMCrD2EUCfksX9iBYvbxfRIKxVYHxyRM1SAKCgXmwRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=fOKAMBWiH/rTQU5lTacm9ehQ6bzBDRrN1xVgcuu9zSDbsJL1iu1XyWj6y/aVf2ACS
	 TnEEzWOSBKUEsaNZIkmB3s+gGPof50uo8awjLF4VCBXbwq4NeI/KT/fIphUSozvKZQ
	 tixksile9sNJ1IJSN6jQjX+hdXd2LP7tfMe3rEGeGxPd7Ise30U8eL2fc03K7P1i6k
	 4XrGNSi9qHL7O7cU2YPrgLPViZsq9g38bKOrcdInYgRiN+szurRa+6RVVXKGsewvEz
	 3flTP4KF54PVvdb3KQlmDw1Di1aqsjg2BJ8md7xtl6TE3usHjas7VDAI2qMhdVSf0o
	 shgN9ytPc6Hvw==
From: Nolan Woods <nolan@i2labs.ca>
To: linux-bluetooth@vger.kernel.org
Cc: Nolan Woods <nolan@i2labs.ca>
Subject: [PATCH BlueZ 4/4] test: functional: Cover HID auth of blocked device
Date: Fri, 11 Dec 2026 22:25:20 +0700
Message-ID: <20261211152520.12191-5-nolan@i2labs.ca>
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

Add test_input_authorize_blocked, where host0 blocks the HID device and
accepts its pending authorization, so that the authorized connection
has no input device anymore, then checks that a new HID connection of
the device is still authorized.

The block disconnects the device, which cancels a pending
authorization, so bluetoothd is stopped while the block and the reply
are sent, for it to dispatch both before the disconnection.

Assisted-by: Claude:claude-opus-5-5
---
 doc/functional-testing.rst    |  27 ++++++++
 test/functional/test_input.py | 120 ++++++++++++++++++++++++++++++++++
 2 files changed, 147 insertions(+)

diff --git a/doc/functional-testing.rst b/doc/functional-testing.rst
index 44856ef..41d7b45 100644
--- a/doc/functional-testing.rst
+++ b/doc/functional-testing.rst
@@ -313,6 +313,33 @@ test_input_authorize_browse_cancelled
 	connection pending while the link is up and refuses every other
 	HID connection with "setup in progress".
 
+test_input_authorize_blocked
+----------------------------
+
+:Setup: As above, with host0's agent able to block a device and accept
+	its pending authorization in one go.
+
+:Steps:
+	1. host0 discovers host1, pairs with it and waits for
+	   ``ServicesResolved``. host1 is not trusted.
+	2. host1 connects the HID channels, and host0's agent receives
+	   ``org.bluez.Agent1.AuthorizeService``.
+	3. With host0's `bluetoothd` stopped, host0's agent sets
+	   ``Blocked`` on host1 and accepts the authorization, then
+	   `bluetoothd` is resumed.
+	4. host0 unblocks host1, and host1 connects the HID channels again.
+
+:Expected: host0's agent receives ``org.bluez.Agent1.AuthorizeService``
+	for the second connection within 10 s.
+
+:Notes: Blocking removes the input device and disconnects host1. The
+	disconnection cancels a pending authorization, so the accept has to
+	be handled first: stopping `bluetoothd` makes it read the ``Set``
+	and the reply together, and dispatch both before the disconnection.
+	The authorized connection then has no input device, and has to be
+	rejected rather than left pending, which would refuse the second
+	connection with "setup in progress".
+
 test_kernel_testers.py
 ======================
 
diff --git a/test/functional/test_input.py b/test/functional/test_input.py
index 8b1d12a..17498f9 100644
--- a/test/functional/test_input.py
+++ b/test/functional/test_input.py
@@ -41,6 +41,9 @@ HID_INTR_PSM = 0x13
 # is left for it to wait for
 AUTHORIZE_TIMEOUT = 10
 
+# s, time for the D-Bus daemon to pass sent messages on to bluetoothd
+MESSAGE_DELIVERY_DELAY = 0.5
+
 # HID device record, enough for the HID UUID to be in the EIR and for
 # the HID host to find its channels
 HID_RECORD = """<?xml version="1.0" encoding="UTF-8" ?>
@@ -142,6 +145,47 @@ class HidDevice(HostPlugin):
         self.log.info("Interrupt channel connecting")
 
 
+class BlockingAgent(Agent):
+    """
+    Agent that can block a device and accept the pending authorization
+    in one go.
+    """
+
+    @mainloop_wrap
+    def block_and_accept(self, address):
+        """
+        Set Blocked on the device, and reply to the pending agent request
+        without waiting for the Set reply.
+
+        The block disconnects the device, which cancels the request once
+        bluetoothd sees the disconnection. bluetoothd is stopped while
+        both messages are sent, so that it reads them together and
+        dispatches both before it handles the disconnection.
+        """
+        device = self._find_device(address)
+        # No introspection, which would send the Set only after the reply
+        props = dbus.Interface(
+            self.bus.get_object("org.bluez", device.object_path, introspect=False),
+            "org.freedesktop.DBus.Properties",
+        )
+
+        vm_signal_bluetoothd(signal.SIGSTOP)
+        try:
+            self.object_method(
+                props,
+                "Set",
+                "org.bluez.Device1",
+                "Blocked",
+                dbus.Boolean(True, variant_level=1),
+                signature="ssv",
+            )
+            self.reply()
+            self.bus.flush()
+            time.sleep(MESSAGE_DELIVERY_DELAY)
+        finally:
+            vm_signal_bluetoothd(signal.SIGCONT)
+
+
 def vm_signal_bluetoothd(sig):
     subprocess.run(["pkill", f"-{sig}", "-x", "bluetoothd"], check=True)
 
@@ -155,6 +199,7 @@ def vm_device_props(address):
         dev = ifaces.get("org.bluez.Device1")
         if dev and str(dev["Address"]).upper() == address.upper():
             return {
+                "Blocked": bool(dev.get("Blocked", False)),
                 "Bonded": bool(dev.get("Bonded", False)),
                 "Paired": bool(dev.get("Paired", False)),
                 "ServicesResolved": bool(dev.get("ServicesResolved", False)),
@@ -163,6 +208,27 @@ def vm_device_props(address):
     return None
 
 
+def vm_set_blocked(address, blocked):
+    bus = dbus.SystemBus()
+    om = dbus.Interface(
+        bus.get_object("org.bluez", "/"), "org.freedesktop.DBus.ObjectManager"
+    )
+    for path, ifaces in om.GetManagedObjects().items():
+        dev = ifaces.get("org.bluez.Device1")
+        if dev and str(dev["Address"]).upper() == address.upper():
+            props = dbus.Interface(
+                bus.get_object("org.bluez", path), "org.freedesktop.DBus.Properties"
+            )
+            props.Set(
+                "org.bluez.Device1",
+                "Blocked",
+                dbus.Boolean(blocked, variant_level=1),
+                signature="ssv",
+            )
+            return
+    raise ValueError(f"Device {address} not found")
+
+
 def vm_start_pair(address):
     job = subprocess.Popen([sys.executable, "-c", PAIR_SCRIPT, address])
     return job.pid
@@ -177,6 +243,11 @@ def has_hid_uuid(host, address):
     return props is not None and HID_UUID in props["UUIDs"]
 
 
+def services_resolved(host, address):
+    props = host.call(vm_device_props, address)
+    return props is not None and props["ServicesResolved"]
+
+
 def is_bonded(host, address):
     props = host.call(vm_device_props, address)
     return props is not None and props["Bonded"]
@@ -238,3 +309,52 @@ def test_input_authorize_browse_cancelled(hosts):
         host0.agent.reply()
     finally:
         host1.call(vm_signal_bluetoothd, signal.SIGCONT)
+
+
+@host_config(
+    [BlockingAgent("NoInputNoOutput")],
+    # HidDevice first, so its bluetoothd is the one loaded
+    [HidDevice(), Agent("NoInputNoOutput")],
+)
+def test_input_authorize_blocked(hosts):
+    """
+    Blocking a device removes its input device. If an incoming HID
+    connection of the device is then authorized, it must be rejected and
+    not keep the HID host from accepting other connections.
+    """
+    host0, host1 = hosts
+
+    host1.agent.adapter_set("Pairable", True)
+    host1.agent.adapter_set("Discoverable", True)
+
+    host0.agent.adapter_method("StartDiscovery")
+    host0.agent.expect("org.bluez.Adapter1.StartDiscovery:reply")
+    wait_until(host0.agent.has_device, host1.bdaddr)
+    wait_until(has_hid_uuid, host0, host1.bdaddr)
+    host0.agent.adapter_method("StopDiscovery")
+    host0.agent.expect("org.bluez.Adapter1.StopDiscovery:reply")
+
+    host0.agent.device_method(host1.bdaddr, "Pair")
+    host0.agent.expect("org.bluez.Device1.Pair:reply")
+    wait_until(services_resolved, host0, host1.bdaddr)
+
+    # host1 is not trusted, so the interrupt channel is authorized
+    host1.hid_device.connect(host0.bdaddr)
+    event = host0.agent.expect("org.bluez.Agent1.AuthorizeService")
+    assert event.uuid.lower() == HID_UUID
+
+    host0.agent.block_and_accept(host1.bdaddr)
+    host0.agent.expect("org.freedesktop.DBus.Properties.Set:reply")
+
+    # Unblocking probes the input device again
+    host0.call(vm_set_blocked, host1.bdaddr, False)
+    wait_until(lambda: not host0.call(vm_device_props, host1.bdaddr)["Blocked"])
+
+    host1.hid_device.connect(host0.bdaddr)
+    wait_until(
+        lambda: host0.agent.get_event(block=False) is not None,
+        timeout=AUTHORIZE_TIMEOUT,
+    )
+    event = host0.agent.expect("org.bluez.Agent1.AuthorizeService")
+    assert event.uuid.lower() == HID_UUID
+    host0.agent.reply()
-- 
2.43.0

