Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612270;
	b=0x81JgfVqY5xqSv7+pYgzLva5HVBohiUFOroASrhGXNAhASJA4U2ZhziQjaln561UiEL
	 7Bwarh4k2z0XPnVUevulAKZbILwHfjZqmlcI9AjEg2EqxofmOHO0uZFK68rktEZXnPbk7
	 s3ILxBRBMeHHTysr0DrxsGSKMMxLveyy62Mk0TyXqcSK4eCXOxdWHlk4Zmx7lvZg1I7KC
	 kTrjL4BKxOen7b9APUu4TdwbdzqgyE4vp8gVQhL0gz8vmZWHz80Qrp6ba6eBmrzJ4T9en
	 sMZpOKCHw8HzP7dZQEOsMXr3rz+a9aR+l/h3Ioo3S1ApAiOiSQgLvWMvv0Y7OBIo+QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V/9H+D/hFERp9k3jmMcwmEAgTopSjUdxQzQ7BArA/Ek=;
	b=2QtayA1Ptso1VfAScEW/XKH3oJtGTMrVIQkYyZrLY1QLE4mQxx6uQC6R8gDU3xL6Pepo
	 g5ol6nM2Zr5+7frUUoD+nulkovgsu44BR58uLrptMxw4wrzzVZEO/PocO7vtK5UifSWZo
	 8stKc1quc6hps/Nma1lmbWKYD5+RmddDmuBUGg0tdkQrDfoJvJLuoBXo2Al8c/xRZccq2
	 aLcP4H2HBjyeh9JzNl3rrHiY7WPIRfuG9Yo0R8XZ3ZR4WI1DxvY0Lt88Rqc0AFAWmsEfL
	 h9jKrh74/rIb4Teg3Q+sgoAoUA6NR1N2LErmfNxgf4pVB4Q1J/44YQDwRlcG14LtQ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuA2NDxf;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CA1606A681
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9CA1606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuA2NDxf
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9851592ada1so494581241.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 08:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612269; x=1798217069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V/9H+D/hFERp9k3jmMcwmEAgTopSjUdxQzQ7BArA/Ek=;
        b=QuA2NDxfy/mxjnP0WI0FfXDDSQC0nfpPZlETSleJVDsqU2JUYF+S+F5ud2xLgxcT1z
         4hTfx388Smv3zH2zJlaf1i2R7c1pglduYjsCYaYwApPcD2zDP0Yf8ZSsFNcCkH7R+zTq
         eNTuZT6ymZMxd2CCRqo2XOPjxdhoaiJHFHkr80ZbBb3jrexvZWpPzjXqyfm2GVHd/4M0
         IQTJkC28CGfvgNaT/NDi42Y4R8qIPfRThPDmISj2TnKcfuIMRbPFDV5RV4Kzxw3FzT5s
         1Lzz68CWc9mPAJKsjExwBvh8E8s8xT105/+7YKrQR+htB4GzzXxsBt6HDNVKLXWogSSh
         HGDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612269; x=1798217069;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=V/9H+D/hFERp9k3jmMcwmEAgTopSjUdxQzQ7BArA/Ek=;
        b=oJa/vK7Io+4eiA6zcvy2VLub2cbfha2yCepotM+fwD3VdcfhsOMSSi1/R1JeRcZGjC
         NOWbGU4kVpXqujXK9Qjiwfunk4xPNNRLHWRduuwcSUsFTyRUPsCxDaQuDUweP3fUay6G
         bzoPEsKUdPTVffpNp7ryClDGeYMZsDQy0t91m5NQ+RDy1CQfygEzm9oGehxc0SpCsKZX
         C/smU5LrOGa1yXjMRiK5Ttkaa4WW+QDFk8h3qdvJg9Vz2/F7fl53BJeghcGaWWjzgtnK
         UQGHSMRX9OA7NE90umfQZyginJyfIqrSRuVg9re2kpU+MCIOFq9wTnzDqPC4qXLMa+UM
         O3SA==
X-Gm-Message-State: AB4q+uEmLkr+eEgsFm+Cn6LdMlxa74cS43Tc9Y5hPwlUIiPP4KOcZFnY
	jNoxTsUDARl0ktqMjnwqXmiQftPC38Kb2rjuBVm5nya2gfm8wCJlK7LAG6AltsxMhc8=
X-Gm-Gg: AZFdTZfObrm57ezZdrU9VTN8pcdygzPDTklnQOZYY4wwRzZDbvLytIEBmwb0+idbPRi
	XMHukcqvR8HyOCJFne+8Zm9DwebHtBGL0LRi+tDDBuUoYpPyM9e8iSERiz1HLuBfQ04Fv/bVla4
	wYKiprJFXfBb9osWuKJTGKtiR4vYG6dpLkmku/TsTwccHFCCJIF4nHjcIV/tcX664YcLFwlQ/CE
	nRRlZ1GalufIW0CyhL4tpWVBWWocYile3lfiZiNp4irsFokQX0LNmdHK25ArQGiuFaa/gcPKFt8
	PSdQAC06De5cnEeH0Wmz5FkTwVuzyHXec99xmPoIkwf7g5hUQA1M8llF56U2UKtzffImNfp3eMw
	4yztot+goj1DJcY15+U7+PXieiMRUjrXzCuylEHipwwPCzqAPQR4EyNsdAhpA41ViXDNXizyykn
	amlLa1D+qy/phiaHUMyueBFQQw3YTN9kXVPevpEVh3KNIHPpko/Hlch3RVlN6WsHkhH/wDTQAmh
	1HhMDzLSbOTMRBV+AYSYDKNXqDM3OPtPUzC6OWLguGf6XkIvgh4Gl3v9ZgqgnGWl9CRk9/FWRJ9
	kmd+CcBlJD31zC7RaJwKWMdnrux52nMc0+Pl4KC4rN2W6OGHV19nWpM3T0ayFbKc1yT0s6V9wNm
	oY4+n18avPa7WE3Izk8icyT6VVfbA428BypOckmzs3pbp3x6ggWAwRH9EcU8X92y1rB8FO3m90Y
	4/
X-Received: by 2002:a05:6102:2d0a:b0:7d9:9d68:1bdf with SMTP id ada2fe7eead31-7dd6c30e15dmr2870636137.31.1797612268919;
        Fri, 18 Dec 2026 08:44:28 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd7b1be82csm950769137.1.2026.12.18.08.44.28
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:44:28 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 3/4] test: functional: add unicast to broadcast transitions
Date: Fri, 18 Dec 2026 11:44:15 -0500
Message-ID: <20261218164416.2030520-4-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218164416.2030520-1-luiz.dentz@gmail.com>
References: <20261218164416.2030520-1-luiz.dentz@gmail.com>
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

