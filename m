Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921434;
	b=zKnHQFaaVsPO8oLQXIhlocQ9SOkEzJ+W2TRP6O2IVxrQSJGL73xnpOgyY6AdqdFziP8m
	 Ky7+C7WtwVhgc6I6InNhSQ12ACTTttp4YBlJFKujs+zD7Wf4CdqE9y+Qelob5XnUPKyK5
	 D6/bvHX1618AIr3+N73JgK0gyVQZ5sKeOK2Ky3+f6zzu1ysQ2xp27cvtOdrhcA+7p0kgq
	 1niRwQlQkEa4kvfgqEKsnCuEAW+qHfVRN59V198cOERPPhYP8YkMF6AcXT/df4ZNKicw0
	 AeKBQ7KpVlj8D7Hoy8YjzC1pOxAzeoWsWqP699L8j73JPr2s0gHF96SbyAcSOkwrpTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8sl+gPhIIM2xb9u9XAKifc9Do3iifmObY2DBhcXuQNY=;
	b=PkaWnWkNWi58xw14VlEOAUo4MNAsCFWPyXWqq7gD9xhjW26XYe1qK+6hJL5efjUjFeOI
	 33m4XQc/BlpbcZ0a9o6Y9wbDVm+smMIF1ZvsVcnOtOzHrffYGSiWN0yHGmTJWOG0xfm2x
	 GQr8RleLG/eRbbBzVae7a+498ntUBJITe1thEBjheGgojkSZ5Bz+8+whdLIkL17Ig4F/b
	 JcYgAU3ZUn/7+PQPAmZI1MqeNoi7SSML1tn5ADBaaXJQT1H70i17SgVMe8VRJVf74McX6
	 q+kkJqgly8PXxEgw/tQBnubPn2OgcL0DbAk/Ut4hVSF3vGqwnhocvjyyJ2j50uBvS2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxBo1+IK;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61829606A335
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61829606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxBo1+IK
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7cc91ddf447so28391137.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921432; x=1797526232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8sl+gPhIIM2xb9u9XAKifc9Do3iifmObY2DBhcXuQNY=;
        b=NxBo1+IKLK8UMrKjrdPK5yaEP7Ridkd+6aLSt6KH7LqxMyhyS9nYZZJcpK/EJnSY5a
         8IF8QZdivzc35+G5c+9aVfxShivwLnzxsv8cNlc2I2sap34PDxHpXYR8ukzu8SLBE5I/
         7A4xIA5Ftcc7BeY45eYC5D4755n9nM7lIg+CWtAHHyjlRYfl3yBwPopbpRLLnunxsOu4
         d+jwlM5YYhm1poB3+KhoZ+PdW8EWk0AuvhSNOZrZa/A+N4UP/GNkqcgiX+hYWVNosFR1
         DzFbGEx5FEoQX9weCKIS8VHQ/XptPh9W3CxlTdaoNV83S4TFX/5MobythmiF2z79wdBS
         wMmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921432; x=1797526232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8sl+gPhIIM2xb9u9XAKifc9Do3iifmObY2DBhcXuQNY=;
        b=tEqrCg+1GhPQG2UwY9dhBakfZ7mgA0x4tNPqXzpBntBvr2PGvCFfAPxWOH/oMOCENa
         HkJ9tQiXNPoqiCs003JfqNiKox+DvqmiKIiGR3uQfrKGOxFIJqCqNDe/ONLAEVR6kI9R
         e2md7FCWLs1xyvH5XyNxg/dh4A1Oag5wDRyHwcfQp2v+jQjczZjJEvgjq13ECSnYBXkO
         BNkqdRJhjH4tn50ZqHVgMXMOB1ITI9GmPd/YPUG3Aj2S5lp9jeYtxu3E5CEKni568hYY
         0sjxO0r3nb+KGnIwrNMzWsmZ5b6kVfunRotqShazOLkaT4nZbaXFXsTFNO1iTinvPBIF
         wg8g==
X-Gm-Message-State: AB4q+uGW6a1W+aFxwJbz6/BwJIIQg+NxGtrP+c/LDxO8MXdZK/zbWm/w
	areif0SJa9jdB+j4rtsNDmzO4WYTVpJl1qHF38wQn2sIEvsI0+vRaUMYAgX6hnVJ
X-Gm-Gg: AZFdTZf0asC0oP0VzAk2lZh3gZxNftJt0T4t6GhdZHP5YQ0DSrikX3tFSexhBR+Za+A
	Vd8HMDJaLHo61WbdVEQN9YsHBg1gmPoE1Moeu7miQVSqT8QndVRcCQBnThLvU+NDiI+T15+u6ni
	h57FzFpwRqZrVMrK3tL3zDy5UNyIpIoz7r+r5hFd9/eXKNlMlMEaEF+VLSpaO/tCCqPvQn2GwXo
	6tjaCgNA3s/KvsxL3BPJFDiytM11oWvE+QRAV8yKyk89lsLQMIFmstonPIYaNfiHskXVDZH7AV0
	nw7HLVswrIiLj5qVb5GuA7N8GdpobM9C+MspTm4zWF/xN8xYu7MVoKmDxOqGYmTt0TkS9IFGvSg
	n2BDRt/HHiGgGQunDwRqi/8xTjayphbUsETvN8dGs2tJmfxId7+MKfUih4VXls8/UQkHZU/AMOk
	GqFjmNm9diI1x96guTqKQq8CmeoXXW5lx30YrrnTQRz9SvnZ+rwTRHd0OpEszVHfk4B3o2oMESB
	288MHJFe7RMPhhVqYdXw2b9l0S2OS1kmYqj3T802G3ZIxNSyxW4+uMbVuKGghkX649VtnKdKmmK
	WYWXg6tgS1JPdu2ExuCfDV8+kcWfGpMxd1i2KUtpk78vzOaDkPp7ShZckKBooPN9Svtg1maNKrh
	wBhIg/NnXXK29DNSiJDCL8GsQEBWkUiMQfD5Y4++LRPZVznff2mgSUuM=
X-Received: by 2002:a05:6102:3914:b0:7b5:7cd5:2a1b with SMTP id ada2fe7eead31-7db48e229fdmr3659349137.10.1796921431971;
        Thu, 10 Dec 2026 08:50:31 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.31
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:31 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 19/39] test: functional: add SMONO and broadcast AC 13/14 tests
Date: Thu, 10 Dec 2026 11:49:43 -0500
Message-ID: <20261210165003.3579200-20-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_smono_8i and test_bap_unicast_smono_8ii,
checking the CIS layout of stereo music sent while mono voice is
received, at 16 and 32 kHz, test_bap_broadcast_ac13_transport_acquire,
with a single sink syncing to both BIS of a broadcast, and an AC 14
broadcast with the 48_4_2 preset, along with the scripts used to
reproduce them manually.

Assisted-by: OpenCode:claude-opus-5.5
---
 client/scripts/bap-smono-8i.bt          |  41 +++
 client/scripts/bap-smono-8ii-left.bt    |  42 +++
 client/scripts/bap-smono-8ii-right.bt   |  26 ++
 client/scripts/bap-smono-initiator.bt   |  43 ++++
 client/scripts/broadcast-source-ac13.bt |  40 +++
 client/scripts/broadcast-source-ac14.bt |  31 +++
 test/functional/test_bap.py             | 325 +++++++++++++++++++++---
 7 files changed, 510 insertions(+), 38 deletions(-)
 create mode 100644 client/scripts/bap-smono-8i.bt
 create mode 100644 client/scripts/bap-smono-8ii-left.bt
 create mode 100644 client/scripts/bap-smono-8ii-right.bt
 create mode 100644 client/scripts/bap-smono-initiator.bt
 create mode 100644 client/scripts/broadcast-source-ac13.bt
 create mode 100644 client/scripts/broadcast-source-ac14.bt

diff --git a/client/scripts/bap-smono-8i.bt b/client/scripts/bap-smono-8i.bt
new file mode 100644
index 000000000000..d29abe49fc58
--- /dev/null
+++ b/client/scripts/bap-smono-8i.bt
@@ -0,0 +1,41 @@
+#
+# Acceptor of a SMONO stream, audio configuration 8(i): a single device,
+# e.g. a headset, receiving stereo music on two CIS while sending mono
+# voice on one of them.
+#
+# Register a PAC Sink endpoint for Front Left and Front Right, and a PAC
+# Source endpoint for Front Left, both with LC3, then advertise so the
+# initiator can connect.
+#
+power on
+endpoint.register 00002bc9-0000-1000-8000-00805f9b34fb 0x06
+# Auto Accept: accept the configuration chosen by the peer
+y
+# Max Transports: no limit
+a
+# Locations: Front Left and Front Right
+3
+# Supported Context: same as the contexts bluetoothctl registers with
+0x0fff
+# Context
+0x0fff
+# CIG: assigned automatically
+a
+# CIS: assigned automatically
+a
+endpoint.register 00002bcb-0000-1000-8000-00805f9b34fb 0x06
+# Auto Accept: accept the configuration chosen by the peer
+y
+# Max Transports: no limit
+a
+# Locations: Front Left
+1
+# Supported Context: same as the contexts bluetoothctl registers with
+0x0fff
+# Context
+0x0fff
+# CIG: assigned automatically
+a
+# CIS: assigned automatically
+a
+advertise on
diff --git a/client/scripts/bap-smono-8ii-left.bt b/client/scripts/bap-smono-8ii-left.bt
new file mode 100644
index 000000000000..c7edf6557e81
--- /dev/null
+++ b/client/scripts/bap-smono-8ii-left.bt
@@ -0,0 +1,42 @@
+#
+# Left member of a coordinated set acceptor of a SMONO stream, audio
+# configuration 8(ii): e.g. the left earbud, receiving music for Front
+# Left and sending mono voice over the same CIS.
+#
+# Register a PAC Sink and a PAC Source endpoint for Front Left, both with
+# LC3, then advertise with the RSI of the set so the initiator can find
+# the other member.
+#
+power on
+endpoint.register 00002bc9-0000-1000-8000-00805f9b34fb 0x06
+# Auto Accept: accept the configuration chosen by the peer
+y
+# Max Transports: no limit
+a
+# Locations: Front Left
+1
+# Supported Context: same as the contexts bluetoothctl registers with
+0x0fff
+# Context
+0x0fff
+# CIG: assigned automatically
+a
+# CIS: assigned automatically
+a
+endpoint.register 00002bcb-0000-1000-8000-00805f9b34fb 0x06
+# Auto Accept: accept the configuration chosen by the peer
+y
+# Max Transports: no limit
+a
+# Locations: Front Left
+1
+# Supported Context: same as the contexts bluetoothctl registers with
+0x0fff
+# Context
+0x0fff
+# CIG: assigned automatically
+a
+# CIS: assigned automatically
+a
+advertise.rsi on
+advertise on
diff --git a/client/scripts/bap-smono-8ii-right.bt b/client/scripts/bap-smono-8ii-right.bt
new file mode 100644
index 000000000000..0957a7653819
--- /dev/null
+++ b/client/scripts/bap-smono-8ii-right.bt
@@ -0,0 +1,26 @@
+#
+# Right member of a coordinated set acceptor of a SMONO stream, audio
+# configuration 8(ii): e.g. the right earbud, receiving music for Front
+# Right only.
+#
+# Register a PAC Sink endpoint for Front Right with LC3, then advertise
+# with the RSI of the set so the initiator can find the other member.
+#
+power on
+endpoint.register 00002bc9-0000-1000-8000-00805f9b34fb 0x06
+# Auto Accept: accept the configuration chosen by the peer
+y
+# Max Transports: no limit
+a
+# Locations: Front Right
+2
+# Supported Context: same as the contexts bluetoothctl registers with
+0x0fff
+# Context
+0x0fff
+# CIG: assigned automatically
+a
+# CIS: assigned automatically
+a
+advertise.rsi on
+advertise on
diff --git a/client/scripts/bap-smono-initiator.bt b/client/scripts/bap-smono-initiator.bt
new file mode 100644
index 000000000000..a572e0de5ebe
--- /dev/null
+++ b/client/scripts/bap-smono-initiator.bt
@@ -0,0 +1,43 @@
+#
+# Initiator of a SMONO stream, audio configuration 8(i) or 8(ii): send
+# stereo music to the acceptor while receiving mono voice from it, e.g.
+# a computer in a call with a headset or earbuds.
+#
+# Register a PAC Source endpoint for Front Left and Front Right, and a
+# PAC Sink endpoint for Front Left, both with LC3. The QoS preset can be
+# selected before pairing with endpoint.presets, e.g. for 16 kHz:
+#
+#	endpoint.presets /local/endpoint/ep0 16_2_1
+#	endpoint.presets /local/endpoint/ep1 16_2_1
+#
+power on
+endpoint.register 00002bcb-0000-1000-8000-00805f9b34fb 0x06
+# Auto Accept: accept the configuration chosen by the peer
+y
+# Max Transports: no limit
+a
+# Locations: Front Left and Front Right
+3
+# Supported Context: same as the contexts bluetoothctl registers with
+0x0fff
+# Context
+0x0fff
+# CIG: assigned automatically
+a
+# CIS: assigned automatically
+a
+endpoint.register 00002bc9-0000-1000-8000-00805f9b34fb 0x06
+# Auto Accept: accept the configuration chosen by the peer
+y
+# Max Transports: no limit
+a
+# Locations: Front Left
+1
+# Supported Context: same as the contexts bluetoothctl registers with
+0x0fff
+# Context
+0x0fff
+# CIG: assigned automatically
+a
+# CIS: assigned automatically
+a
diff --git a/client/scripts/broadcast-source-ac13.bt b/client/scripts/broadcast-source-ac13.bt
new file mode 100644
index 000000000000..7ef87cbbf2ec
--- /dev/null
+++ b/client/scripts/broadcast-source-ac13.bt
@@ -0,0 +1,40 @@
+power on
+#
+#
+# Broadcast Source, audio configuration 13: stereo music on two BIS, one
+# per channel, with the 48_4_2 preset, e.g. to a headband syncing to both
+# or to a pair of earbuds syncing to one each.
+#
+endpoint.register 00001852-0000-1000-8000-00805f9b34fb 0x06
+# Auto Accept: accept the configuration chosen by the peer
+y
+# Max Transports: no limit
+a
+# Locations: Front Left and Front Right
+3
+# Supported Context: Media
+4
+#
+# Front Left on BIS 1 of BIG 1
+endpoint.config /org/bluez/hci0/pac_bcast0 /local/endpoint/ep0 48_4_2
+# BIG
+1
+# BIS: assigned automatically
+a
+# Sync factor: automatic
+a
+# Channel location: Front Left
+1
+# Metadata: Streaming Audio Contexts, Media
+0x03 0x02 0x04 0x00
+#
+# Front Right on BIS 2 of the same BIG
+endpoint.config /org/bluez/hci0/pac_bcast0 /local/endpoint/ep0 48_4_2
+1
+a
+a
+2
+0x03 0x02 0x04 0x00
+#
+# Acquire both transports, which starts the broadcast
+transport.acquire /org/bluez/hci0/pac_bcast0/fd0 /org/bluez/hci0/pac_bcast0/fd1
diff --git a/client/scripts/broadcast-source-ac14.bt b/client/scripts/broadcast-source-ac14.bt
new file mode 100644
index 000000000000..561f1d1c2b82
--- /dev/null
+++ b/client/scripts/broadcast-source-ac14.bt
@@ -0,0 +1,31 @@
+power on
+#
+#
+# Broadcast Source, audio configuration 14: stereo music on a single BIS
+# carrying both channels, with the 48_4_2 preset.
+#
+endpoint.register 00001852-0000-1000-8000-00805f9b34fb 0x06
+# Auto Accept: accept the configuration chosen by the peer
+y
+# Max Transports: no limit
+a
+# Locations: Front Left and Front Right
+3
+# Supported Context: Media
+4
+#
+# Front Left and Front Right on BIS 1 of BIG 1
+endpoint.config /org/bluez/hci0/pac_bcast0 /local/endpoint/ep0 48_4_2
+# BIG
+1
+# BIS
+1
+# Sync factor: automatic
+a
+# Channel location: Front Left and Front Right
+3
+# Metadata: Streaming Audio Contexts, Media
+0x03 0x02 0x04 0x00
+#
+# Acquire the transport, which starts the broadcast
+transport.acquire /org/bluez/hci0/pac_bcast0/fd0
diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 447c616ce114..5d0cacff67f4 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -140,6 +140,9 @@ def pair_le(host0, ctl0, host1, ctl1, advertise=True, services=False):
 # Transport of the remote PAC Sink endpoint of a device
 TRANSPORT = r"Transport (/org/bluez/hci0/dev_{}/pac_sink\d+/fd\d+)"
 
+# Transport of the remote PAC Source endpoint of a device
+SOURCE_TRANSPORT = r"Transport (/org/bluez/hci0/dev_{}/pac_source\d+/fd\d+)"
+
 # What a command reports is printed as it runs, unlike what the peers
 # report over the air, so waiting the default timeout for it only makes
 # a failure slower
@@ -684,6 +687,10 @@ duplex_host_config = host_config(
 )
 
 
+# Properties reported by show_transport
+SHOW_PROPS = r"UUID|State|Desynchronized|QoS\.\w+|Configuration\.[\w ]+"
+
+
 def show_transport(ctl, path):
     """
     Properties transport.show reports for the given transport.
@@ -700,7 +707,7 @@ def show_transport(ctl, path):
     props = {}
     while True:
         idx, m = ctl.expect(
-            [r"Version \d", r"\t(UUID|State|Desynchronized): ([^\r\n]*)\r?\n"],
+            [r"Version \d", rf"\t({SHOW_PROPS}): ([^\r\n]*)\r?\n"],
             timeout=REPLY_TIMEOUT,
         )
         if idx == 0:
@@ -709,6 +716,11 @@ def show_transport(ctl, path):
         props[m[0].decode("utf-8")] = m[1].decode("utf-8")
 
 
+def location(props):
+    """Audio location of a transport, from show_transport."""
+    return int(props["Configuration.Location"].split("(")[-1].rstrip(")"), 0)
+
+
 def show_state(ctl, path):
     return show_transport(ctl, path)["State"]
 
@@ -1004,8 +1016,14 @@ BCAST_CODE = (
     "0x01 0x02 0x68 0x05 0x53 0xf1 0x41 0x5a " "0xa2 0x65 0xbb 0xaf 0xc6 0xea 0x03 0xb8"
 )
 
-BCAST_SOURCES = ["broadcast-source.bt", "broadcast-source-pbp.bt"]
-BCAST_IDS = ["lc3", "pbp"]
+# Audio configuration 14, a single BIS carrying both channels: with the
+# 16_2_1 preset, as a Public Broadcast, then with the 48_4_2 preset
+BCAST_SOURCES = [
+    "broadcast-source.bt",
+    "broadcast-source-pbp.bt",
+    "broadcast-source-ac14.bt",
+]
+BCAST_IDS = ["lc3", "pbp", "ac14-48_4_2"]
 
 broadcast_host_config = host_config(
     [Bluetoothd(conf=BAP_CONF), Pexpect()],
@@ -1156,6 +1174,83 @@ def test_bap_broadcast_earbuds_transport_acquire(hosts):
         )
 
 
+# QoS of the 48_4_2 broadcast preset, see LC3_QOS_48_4_2_B: 10 ms SDU
+# interval, 120 octets per channel, unframed, on LE 2M, 65 ms maximum
+# transport latency, 4 retransmissions and 40 ms presentation delay. The
+# broadcast is encrypted, see BCAST_CODE.
+BCAST_48_4_2_QOS = {
+    "QoS.Interval": 10000,
+    "QoS.SDU": 120,
+    "QoS.Framing": 0,
+    "QoS.PHY": 0x02,
+    "QoS.Encryption": 1,
+    "QoS.PresentationDelay": 40000,
+}
+BCAST_48_4_2_SOURCE_QOS = dict(
+    BCAST_48_4_2_QOS, **{"QoS.Latency": 65, "QoS.Retransmissions": 4}
+)
+
+
+def qos_values(props, keys):
+    """The given QoS properties of a transport, as integers."""
+    return {
+        key: int(props[key].split("(")[-1].rstrip(")"), 0) if key in props else None
+        for key in keys
+    }
+
+
+@broadcast_host_config
+def test_bap_broadcast_ac13_transport_acquire(hosts):
+    """
+    Audio configuration 13 to a single sink, e.g. a headband: the sink
+    takes both channels, so it syncs to both BIS of the BIG.
+    """
+    source, sink = start_broadcast(hosts, "broadcast-source-ac13.bt")
+
+    # The source configured each BIS with the preset
+    for bis in (0, 1):
+        props = show_transport(source, f"/org/bluez/hci0/pac_bcast0/fd{bis}")
+        assert qos_values(props, BCAST_48_4_2_SOURCE_QOS) == BCAST_48_4_2_SOURCE_QOS
+
+    _, m = sink.expect(CONFIGURED + BIS_TRANSPORT.format(1))
+    left = m[0].decode("utf-8")
+    _, m = sink.expect(CONFIGURED + BIS_TRANSPORT.format(2))
+    right = m[0].decode("utf-8")
+
+    # The sink reports the QoS of the broadcast it found, as given by the
+    # BIGInfo and the BASE: the maximum transport latency and number of
+    # retransmissions the source asked for are not advertised, so they
+    # are not checked
+    for path, loc in ((left, 1), (right, 2)):
+        props = show_transport(sink, path)
+        assert location(props) == loc, props
+        assert props["Configuration.Sampling Frequency"].startswith("48 Khz"), props
+        assert props["Configuration.Frame Length"].startswith("120 "), props
+        assert qos_values(props, BCAST_48_4_2_QOS) == BCAST_48_4_2_QOS
+
+    # Selecting the transports syncs to the BIG and starts acquiring them
+    sink.send(f"transport.select {left} {right}\n")
+    sink.expect(r"Enter bcode\[value/no\]:")
+    sink.send(f"{BCAST_CODE}\n")
+
+    # The sink only receives, SDUs of the size the source sends
+    acquired = r"Acquire successful: fd \d+ MTU 120:0\b"
+    expect_all(
+        sink,
+        [
+            acquired,
+            acquired,
+            f"Transport {left} State: active",
+            f"Transport {right} State: active",
+        ],
+    )
+
+    # The QoS is still the one of the broadcast once synchronized
+    for path in (left, right):
+        props = show_transport(sink, path)
+        assert qos_values(props, BCAST_48_4_2_QOS) == BCAST_48_4_2_QOS
+
+
 past_host_config = host_config(
     [Bluetoothd(conf=BAP_CONF), Pexpect()],
     [Bluetoothd(conf=BAP_CONF), Pexpect()],
@@ -1274,41 +1369,12 @@ def secure_connections(hosts, request):
         host.call(run, [btmgmt, "sc", request.param], check=True)
 
 
-@pytest.fixture
-def set_hosts(hosts, secure_connections):
+def pair_set(host0, host1, host2, initiator, left, right, extra=()):
     """
-    Initiator (host0) and two acceptors forming a coordinated set, one
-    taking the left channel (host1) and one the right (host2), paired
-    over LE.
+    Pair the members of a coordinated set, host1 and host2, from a clean
+    state, returning the groups matched by the pairing, by the transports
+    of the PAC Sink of each member, then by the extra patterns given.
     """
-    host0, host1, host2 = hosts
-
-    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
-    left = start_bluetoothctl(host1, "bap-sink-lc3-left.bt")
-    right = start_bluetoothctl(host2, "bap-sink-lc3-right.bt")
-
-    # Every member has to be advertising before connecting, so the set
-    # can be resolved and the remaining members found. The acceptors
-    # advertise themselves, as they have to include the RSI.
-    #
-    # Matched before anything else is read from them, as an expect
-    # discards everything before what it matches.
-    left.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
-    right.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
-
-    # A previous test may have left everything in place, in which case
-    # there is nothing to set up and the transports are used as they
-    # are
-    transports = list_transports(initiator, (host1, host2))
-
-    if all(transports):
-        yield host0, host1, host2, initiator, left, right, transports
-        return
-
-    # Otherwise the setup starts from a clean state: a device kept from
-    # a previous test would already be paired, connected and part of
-    # the set, so none of the events waited for below would be
-    # reported again
     remove_device(initiator, host1)
     remove_device(initiator, host2)
     remove_device(left, host0)
@@ -1365,10 +1431,51 @@ def set_hosts(hosts, secure_connections):
             f"Device {host2.bdaddr.upper()} Bonded: yes",
             CONFIGURED + TRANSPORT.format(dev_addr(host1)),
             CONFIGURED + TRANSPORT.format(dev_addr(host2)),
-        ],
+        ]
+        + list(extra),
     )
 
-    transports = [m[0].decode("utf-8") for m in groups[-2:]]
+    return groups
+
+
+@pytest.fixture
+def set_hosts(hosts, secure_connections):
+    """
+    Initiator (host0) and two acceptors forming a coordinated set, one
+    taking the left channel (host1) and one the right (host2), paired
+    over LE.
+    """
+    host0, host1, host2 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    left = start_bluetoothctl(host1, "bap-sink-lc3-left.bt")
+    right = start_bluetoothctl(host2, "bap-sink-lc3-right.bt")
+
+    # Every member has to be advertising before connecting, so the set
+    # can be resolved and the remaining members found. The acceptors
+    # advertise themselves, as they have to include the RSI.
+    #
+    # Matched before anything else is read from them, as an expect
+    # discards everything before what it matches.
+    left.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
+    right.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
+
+    # A previous test may have left everything in place, in which case
+    # there is nothing to set up and the transports are used as they
+    # are
+    transports = list_transports(initiator, (host1, host2))
+
+    if all(transports):
+        yield host0, host1, host2, initiator, left, right, transports
+        return
+
+    # Otherwise the setup starts from a clean state: a device kept from
+    # a previous test would already be paired, connected and part of
+    # the set, so none of the events waited for below would be
+    # reported again
+    groups = pair_set(host0, host1, host2, initiator, left, right)
+
+    transports = [m[0].decode("utf-8") for m in groups[3:5]]
 
     yield host0, host1, host2, initiator, left, right, transports
 
@@ -1529,3 +1636,145 @@ def test_bass_past_earbuds_transport_acquire(hosts):
                 f"Transport {transport} State: active",
             ],
         )
+
+
+#
+# SMONO, audio configurations 8(i) and 8(ii): stereo music from the
+# initiator and mono voice from the acceptor at the same time
+#
+
+# QoS presets of the SMONO tests, with the SDU size each of them uses
+SMONO_PRESETS = {"16_2_1": "40", "32_2_1": "80"}
+
+
+@pytest.fixture(params=list(SMONO_PRESETS), ids=["16khz", "32khz"])
+def smono_preset(request):
+    return request.param
+
+
+def start_smono_initiator(host, preset):
+    """
+    Start the initiator with a PAC Source endpoint (ep0) and a PAC Sink
+    endpoint (ep1), both configured with the given preset.
+    """
+    initiator = start_bluetoothctl(host, "bap-smono-initiator.bt")
+    initiator.expect("Endpoint /local/endpoint/ep1 registered", timeout=REPLY_TIMEOUT)
+
+    for ep in ("ep0", "ep1"):
+        initiator.send(f"endpoint.presets /local/endpoint/{ep} {preset}\n")
+
+    return initiator
+
+
+def check_smono(acceptors, preset):
+    """
+    Check the streams of the acceptors, given as (ctl, transports) pairs,
+    form audio configuration 8: Front Left and Front Right received on a
+    CIS each, and Front Left sent over the CIS receiving Front Left.
+
+    Return the CIS each stream uses, keyed by (UUID, location).
+    """
+    streams = {}
+
+    for ctl, paths in acceptors:
+        for path in paths:
+            props = show_transport(ctl, path)
+            assert props["QoS.SDU"].endswith(f"({SMONO_PRESETS[preset]})"), props
+            uuid = PAC_SINK_UUID if PAC_SINK_UUID in props["UUID"] else PAC_SOURCE_UUID
+            streams[(uuid, location(props))] = (ctl, props["QoS.CIS"])
+
+    assert sorted(streams) == sorted(
+        [(PAC_SINK_UUID, 1), (PAC_SINK_UUID, 2), (PAC_SOURCE_UUID, 1)]
+    ), streams
+
+    # The voice is sent over the CIS receiving Front Left, of the same
+    # acceptor, while Front Right has a CIS of its own
+    assert streams[(PAC_SOURCE_UUID, 1)] == streams[(PAC_SINK_UUID, 1)]
+    assert streams[(PAC_SINK_UUID, 2)] != streams[(PAC_SINK_UUID, 1)]
+
+
+def acquire_all(initiator, transports, cis):
+    """
+    Acquire all the transports of the initiator: the CIS of the CIG are
+    only created once every one of them is ready.
+
+    The transports sharing a CIS are linked, so acquiring one of them
+    acquires the other one as well: a single acquisition is reported for
+    each CIS.
+    """
+    initiator.send(f"transport.acquire {' '.join(transports)}\n")
+
+    acquired = r"Acquire successful: fd \d+ MTU \d+:\d+"
+    expect_all(
+        initiator,
+        [acquired] * cis + [f"Transport {path} State: active" for path in transports],
+    )
+
+
+def acceptor_transports(ctl, count):
+    """The first count transports reported by an acceptor."""
+    paths = []
+    while len(paths) < count:
+        path = expect_all(ctl, [TRANSPORT_RE])[0][0].decode("utf-8")
+        if path not in paths:
+            paths.append(path)
+
+    return paths
+
+
+@unicast_host_config
+def test_bap_unicast_smono_8i(hosts, smono_preset):
+    host0, host1 = hosts
+
+    initiator = start_smono_initiator(host0, smono_preset)
+    acceptor = start_bluetoothctl(host1, "bap-smono-8i.bt")
+    acceptor.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
+
+    pair_le(host0, initiator, host1, acceptor, advertise=False)
+
+    sink = TRANSPORT.format(dev_addr(host1))
+    source = SOURCE_TRANSPORT.format(dev_addr(host1))
+    groups = expect_all(
+        initiator, [CONFIGURED + sink, CONFIGURED + sink, CONFIGURED + source]
+    )
+    transports = [m[0].decode("utf-8") for m in groups]
+
+    check_smono([(acceptor, acceptor_transports(acceptor, 3))], smono_preset)
+
+    acquire_all(initiator, transports, cis=2)
+
+
+smono_set_host_config = host_config(
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=csip_conf(1)), Pexpect()],
+    [Bluetoothd(conf=csip_conf(2)), Pexpect()],
+)
+
+
+@smono_set_host_config
+def test_bap_unicast_smono_8ii(hosts, smono_preset):
+    host0, host1, host2 = hosts
+
+    initiator = start_smono_initiator(host0, smono_preset)
+    left = start_bluetoothctl(host1, "bap-smono-8ii-left.bt")
+    right = start_bluetoothctl(host2, "bap-smono-8ii-right.bt")
+    left.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
+    right.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
+
+    groups = pair_set(
+        host0,
+        host1,
+        host2,
+        initiator,
+        left,
+        right,
+        extra=[CONFIGURED + SOURCE_TRANSPORT.format(dev_addr(host1))],
+    )
+    transports = [m[0].decode("utf-8") for m in groups[3:]]
+
+    check_smono(
+        [(left, acceptor_transports(left, 2)), (right, acceptor_transports(right, 1))],
+        smono_preset,
+    )
+
+    acquire_all(initiator, transports, cis=2)
-- 
2.56.1

