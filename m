Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614717;
	b=flXgirF6IzH3J4rnvno6MJGcgen8J0VSvnxICEGq9/fGLTV+5kVlT7tFV61jB7uh1qnq
	 lA+3lIcFe/TNYLR67i4yAiIr6o4RM8/YD+OPlfAelIDJtbPNSr3ZqugjhTxlSrJSJMXr8
	 cbTu6duSniLLKj5FdJonGVbL298DtRhUc9q+m3k8a3MyLuJWygvfGDEfnQD/jm96mT1BF
	 IK12BbcJkgLG5GJAQlTKeK/UK4lU7F9pYy5Uq9Qn6Fhrw9loKbsSiss4P0GP0hNF6MfY0
	 /5Ky8al9XQuiVMCPYRoH1fo0f6V+DKK5mKf2i8aCGMjNnQmzQ66hwAwsVLI1bvuss5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V/9H+D/hFERp9k3jmMcwmEAgTopSjUdxQzQ7BArA/Ek=;
	b=jtWwRZFrc4WV2RUTjhZkpmo/8MLzCvA2H3kixFxteo3BUGUjYExZEDZWGdiYYiFfdoQu
	 +e5ioPE6KL5LvxcvSekOsieL0Ss83U9seeH0du9AUEbw/NSWpemtR0ONFCg23e8YI5D26
	 BljeS7a7nKRa73sdGeLt4xpdEGVhglYjz82iPViaZkgtJsmDar3upl/slwl3DubfL+uez
	 yaRMp6YOJDB4yWqq89TrZa08v403zsLfbkAH6ZyE9pdF49QlcvEw0iixugyVmwJncwj7W
	 8rRKWLRFZdofrd9HzjL+TsO4+7MiOoOb2ckXcQbw0yz8rldo0n/ATxhx5SllK7ZMsPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+0V8pd7;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABCC2606A332
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 17:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABCC2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w+0V8pd7
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-77bf892b496so617204137.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 09:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614716; x=1798219516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V/9H+D/hFERp9k3jmMcwmEAgTopSjUdxQzQ7BArA/Ek=;
        b=w+0V8pd7kPngY85rh0dLKOe/O+DsjXYvwb5ljrdWHduSMgedyoIFCAwlvoAdblBF5z
         HDFkvyAbqSKOTCELl5Z4SK9JEaBIyB7Z3gqmyVhCTfT0Dlg04h8QRMHeZZRkldGy/z3A
         zBdhOSHCsDNFlNIt9t0JYSwrKBemU4aIiU7iEqbpqGBOLp2nkOA23YO9kDvqOXEcoYG4
         cddl9okEhiFTY0GnYQ0EEfBN0/gylC/09V6DUiWmYW43271uq2V2KsETW83F5QFpD6wq
         0CdGsCdonbJxlgfyAaKK6QggC5+4ekvmCpNEi/JoOEGEIg0ATFvj1fnEMtekTQGR6Y0l
         sOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614716; x=1798219516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/9H+D/hFERp9k3jmMcwmEAgTopSjUdxQzQ7BArA/Ek=;
        b=IdvrnJ4FZ2O7HnjZsYv1317BhC92KFYDuDlBEw+apLwDdPjGp6ve+dTpOw4zN1v4r5
         0pNEIJyqdaIGelGQhb5lrQu5olkCM4uoouvS3Jbi6YYU28rvoDlhlykDjkIRNrd3KIAY
         C8+116D82ALdR+GCiykfk02CbbQv8WgOWG3+PuGTt+xpMl5GcK99v+6tESSR6EgtTovp
         1UjrvDZHaPSk5k1+42Jp9917krrVGJfza9VZMnNxDNn4dHyNQxmUJ+/nYKGHM8z+WsQW
         SlOXRpVSBuGaf2grEayMmfLP0seOqbjzsKhx3vdsBsPnlTkS83AYU5nDrDcJNSoVqt03
         ymaA==
X-Gm-Message-State: AB4q+uFxlhFhxkahdeRGze/2a5KxHycQAoPA2S/JhA1ojD2HppBa3Jr5
	wuPk5rBlAiPrHYms4V49hzPyYG6KIW8RSdBY1AboLY6+mpYN87gUwbkRW7U34FVG2vI=
X-Gm-Gg: AZFdTZfFDrJtqp5b67ehVB17dWWNfCIPJ7fzRnaTmdhBUClDOoTOHYOOlBotweJoLOr
	QrchtFUheX6c+MmF5jRn9/yHKN3PvrcFlemnFFmgMtxfLg7pz1jtzLceDau0FpbBmWvuyKdyk9q
	82h/lMPcON7NDgfzgoLYA3vSWYsVmWNFVD+H1CvFXzwD+qmPpb8PxwH7ZNEiguNKzqUSWAwrTCR
	F5dNX2gkD1ZAvjUVHt8IaDl1FW5qkyc8JIk15vBHI4SnphJogSWUJdscwbriCXNjhMFGap3iU2c
	IBBwZCRwEqwKBXcBt6aJVaJzXr+yiOjnTYqsqvFDU81yyGNvoaUrTT1l99PEzSZp1tNcbq2ild6
	yA5bqtHk8FM+srmAUPQZ1inlEYyqjHAISVK1AYxTrcFETS7aRuHUbJ9vJmqjonj6fWomEwJJYq5
	x4Cayr0MjAEQRVaR8DddCsfMlt0dMq5dJyI0REKlbwq238ZaS6MWVkfVAqdt/xmhKTbnb1KNbhU
	KoGyMnq4S7f7UM+7JwwQewfjgYp+yywCACtzYwnmyidvHRP/R9kVbwFi5Tq5EhCUurY5Gw+M4e0
	d19RNzGJePH6vHQ7RK0IPNuZwrkH26yUKhsjfyPun8kPwaRghdSXEpEYP0EbFXV5UY+Titz4xQm
	EVdq1q7AWu6Ao4PbVPHeR/hOO/AVSfkupOH72vxlrRp++WZ+4NgwA4OSz22Ku6HH8191pSXAInC
	2tyo0Nj1ByS+gdk20RQxgK/Uc=
X-Received: by 2002:a05:6102:26c7:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7dd6c2ffd7emr2816984137.16.1797614715455;
        Fri, 18 Dec 2026 09:25:15 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm3858860137.7.2026.12.18.09.25.14
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:25:14 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 4/5] test: functional: add unicast to broadcast transitions
Date: Fri, 18 Dec 2026 12:25:01 -0500
Message-ID: <20261218172502.2092634-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218172502.2092634-1-luiz.dentz@gmail.com>
References: <20261218172502.2092634-1-luiz.dentz@gmail.com>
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

Exercise 48_4_2 on three or four CIS, then disconnect without
removing the bonds and select the same channels on two BIS. Use
distinct SIRKs for the two earbud pairs and check that every
receiver remains bonded after switching.

Assisted-by: OpenCode:gpt-6.3-astra
---
 client/scripts/bap-share-broadcast.bt |  23 ++++++
 client/scripts/bap-share-headband.bt  |  14 ++++
 client/scripts/bap-share-source.bt    |  15 ++++
 test/functional/test_bap.py           | 113 ++++++++++++++++++++++++--
 4 files changed, 159 insertions(+), 6 deletions(-)
 create mode 100644 client/scripts/bap-share-broadcast.bt
 create mode 100644 client/scripts/bap-share-headband.bt
 create mode 100644 client/scripts/bap-share-source.bt

diff --git a/client/scripts/bap-share-broadcast.bt b/client/scripts/bap-share-broadcast.bt
new file mode 100644
index 000000000000..1a469f0fdb72
--- /dev/null
+++ b/client/scripts/bap-share-broadcast.bt
@@ -0,0 +1,23 @@
+power on
+# Configure both BIS of an AC 13 broadcast after unicast playback.
+endpoint.register 00001852-0000-1000-8000-00805f9b34fb 0x06
+y
+a
+3
+4
+# BIG 1, automatic BIS and sync factor, Front Left, Media
+endpoint.config /org/bluez/hci0/pac_bcast0 /local/endpoint/ep0 48_4_2
+1
+a
+a
+1
+0x03 0x02 0x04 0x00
+# Front Right in the same BIG
+endpoint.config /org/bluez/hci0/pac_bcast0 /local/endpoint/ep0 48_4_2
+1
+a
+a
+2
+0x03 0x02 0x04 0x00
+# transport.acquire <left> <right> using the two SetConfiguration paths.
+# Earlier unicast transport allocations determine their fd numbers.
diff --git a/client/scripts/bap-share-headband.bt b/client/scripts/bap-share-headband.bt
new file mode 100644
index 000000000000..fa18c990f095
--- /dev/null
+++ b/client/scripts/bap-share-headband.bt
@@ -0,0 +1,14 @@
+power on
+# LC3: 48 kHz, 10 ms, stereo, 120 octets per channel
+endpoint.register 00002bc9-0000-1000-8000-00805f9b34fb 0x06 custom
+3 1 128 0 2 2 2 2 3 2 5 4 120 0 120 0
+# No metadata, auto accept, one transport, Front Left and Right
+n
+y
+1
+3
+# Supported and available contexts, automatic CIG and CIS
+0x0fff
+0x0fff
+a
+a
diff --git a/client/scripts/bap-share-source.bt b/client/scripts/bap-share-source.bt
new file mode 100644
index 000000000000..1d194714c617
--- /dev/null
+++ b/client/scripts/bap-share-source.bt
@@ -0,0 +1,15 @@
+power on
+# LC3: 48 kHz, 10 ms, one or two channels, 120 octets per channel
+endpoint.register 00002bcb-0000-1000-8000-00805f9b34fb 0x06 custom
+3 1 128 0 2 2 2 2 3 3 5 4 120 0 120 0
+# No metadata, auto accept, unlimited transports, Front Left and Right
+n
+y
+a
+3
+# Supported and available contexts, automatic CIG and CIS
+0x0fff
+0x0fff
+a
+a
+endpoint.presets /local/endpoint/ep0 48_4_2
diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index e07c98a9a6b7..89e154f1a600 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1388,11 +1388,13 @@ def test_bass_past_transport_acquire(hosts):
 # Key shared by the members of the set, see [CSIS] in main.conf
 SIRK = "861FAE703ED681F0C50B34155B6434FB"
 
-# A set is exposed under the SIRK of its members, in reverse byte order
-SET_PATH = "set_" + bytes.fromhex(SIRK)[::-1].hex()
 
+def set_path(sirk):
+    """A set is exposed under its members' SIRK in reverse byte order."""
+    return "set_" + bytes.fromhex(sirk)[::-1].hex()
 
-def csip_conf(rank):
+
+def csip_conf(rank, sirk=SIRK):
     """
     Configuration of a member of a coordinated set: the key and the size
     describe the set, so they are the same for every member, while the
@@ -1400,7 +1402,7 @@ def csip_conf(rank):
     """
     return BAP_CONF + f"""
 [CSIS]
-SIRK = {SIRK}
+SIRK = {sirk}
 Encryption = true
 Size = 2
 Rank = {rank}
@@ -1505,6 +1507,7 @@ def pair_set(
     extra=(),
     failures=FAILURES,
     others=(),
+    sirk=SIRK,
 ):
     """
     Pair the members of a coordinated set, host1 and host2, from a clean
@@ -1564,7 +1567,7 @@ def pair_set(
         initiator,
         [
             "Pairing successful",
-            f"DeviceSet /org/bluez/hci0/{SET_PATH}",
+            f"DeviceSet /org/bluez/hci0/{set_path(sirk)}",
             f"Device {host2.bdaddr.upper()} Bonded: yes",
             CONFIGURED + TRANSPORT.format(dev_addr(host1)),
             CONFIGURED + TRANSPORT.format(dev_addr(host2)),
@@ -1717,7 +1720,7 @@ def test_bap_unicast_set_disconnect(set_hosts):
     )
 
     # The member that came back is still part of the set
-    info(initiator, host2, [rf"\tSets.Key: /org/bluez/hci0/{SET_PATH}"])
+    info(initiator, host2, [rf"\tSets.Key: /org/bluez/hci0/{set_path(SIRK)}"])
 
 
 @set_host_config
@@ -2381,6 +2384,104 @@ def test_bap_broadcast_two_earbud_pairs(hosts, restart_bluetoothd):
     broadcast_sets(hosts, restart_bluetoothd, EARBUDS, EARBUDS)
 
 
+SECOND_SIRK = "F89C121D8F1B3A946F71E42AC5742086"
+
+
+def pair_earbuds(host0, initiator, peers, sirk):
+    left = start_bluetoothctl(peers[0], "bap-sink-lc3-left.bt")
+    right = start_bluetoothctl(peers[1], "bap-sink-lc3-right.bt")
+    for member in (left, right):
+        member.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
+    groups = pair_set(host0, *peers, initiator, left, right, sirk=sirk)
+    return [m[0].decode("utf-8") for m in groups[3:]]
+
+
+def share_audio(hosts):
+    host0, *peers = hosts
+    initiator = start_bluetoothctl(host0, "bap-share-source.bt")
+    first = pair_earbuds(host0, initiator, peers[:2], SIRK)
+    if len(peers) == 3:
+        headband = start_bluetoothctl(peers[2], "bap-share-headband.bt")
+        pair_le(host0, initiator, peers[2], headband)
+        pattern = CONFIGURED + TRANSPORT.format(dev_addr(peers[2]))
+        second = [expect_all(initiator, [pattern])[0][0].decode("utf-8")]
+        receivers = EARBUDS + HEADBAND
+    else:
+        second = pair_earbuds(host0, initiator, peers[2:], SECOND_SIRK)
+        receivers = EARBUDS + EARBUDS
+
+    paths = first + second
+    assert sorted(all_transport_paths(initiator)) == sorted(paths)
+    cis = set()
+    for path, (_, channels) in zip(paths, receivers, strict=True):
+        props = show_transport(initiator, path)
+        cis.add((props["QoS.CIG"], props["QoS.CIS"]))
+        assert location(props) == sum(channels), props
+        assert props["Configuration.Sampling Frequency"].startswith("48 Khz")
+        assert props["Configuration.Frame Length"].startswith("120 ")
+        expected = {
+            "QoS.Interval": 10000,
+            "QoS.SDU": 120 * len(channels),
+            "QoS.Latency": 100,
+            "QoS.Retransmissions": 13,
+        }
+        assert qos_values(props, expected) == expected, props
+
+    assert len(cis) == len(paths)
+    acquire_all(initiator, paths, cis=len(paths))
+    initiator.send(f"transport.release {' '.join(paths)}\n")
+    idle = [f"Transport {p} State: idle" for p in paths]
+    expect_all(initiator, ["Release successful"] * len(paths) + idle)
+
+    # Keep the bonds, but drop the ACLs so the receivers synchronize
+    # autonomously rather than waiting for a sync transfer.
+    for peer in peers:
+        initiator.send(f"disconnect {peer.bdaddr.upper()}\n")
+        expect_all(initiator, [f"Device {peer.bdaddr.upper()} Connected: no"])
+
+    source = start_bluetoothctl(host0, "bap-share-broadcast.bt")
+    # Unicast has already allocated transport numbers on this adapter.
+    pattern = CONFIGURED + r"Transport (/org/bluez/hci0/pac_bcast0/fd\d+)"
+    bis = [m[0].decode("utf-8") for m in expect_all(source, [pattern] * 2)]
+    source.send(f"transport.acquire {' '.join(bis)}\n")
+    expect_all(source, [ACQUIRED, ACQUIRED])
+    for path in bis:
+        props = show_transport(source, path)
+        expected = BCAST_48_4_2_SOURCE_QOS
+        assert qos_values(props, expected) == expected, props
+
+    streams = []
+    for peer, (name, channels) in zip(peers, receivers, strict=True):
+        sink = start_bluetoothctl(peer, name)
+        streams.append((sink, channels, select_channels(sink, channels)))
+
+    for stream in streams:
+        check_channels(*stream)
+    for peer in peers:
+        info(initiator, peer, [r"\tBonded: yes"])
+
+
+@host_config(
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=csip_conf(1)), Pexpect()],
+    [Bluetoothd(conf=csip_conf(2)), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+def test_bap_share_headband_earbuds(hosts):
+    share_audio(hosts)
+
+
+@host_config(
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=csip_conf(1)), Pexpect()],
+    [Bluetoothd(conf=csip_conf(2)), Pexpect()],
+    [Bluetoothd(conf=csip_conf(1, SECOND_SIRK)), Pexpect()],
+    [Bluetoothd(conf=csip_conf(2, SECOND_SIRK)), Pexpect()],
+)
+def test_bap_share_two_earbud_pairs(hosts):
+    share_audio(hosts)
+
+
 # The initiator also uses BR/EDR, e.g. a phone or computer streaming to
 # earbuds while discovering or being discovered by other devices
 DUAL_BAP_CONF = BAP_CONF.replace("ControllerMode = le\n", "")
-- 
2.56.1

