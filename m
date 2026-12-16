Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436476;
	b=l1OtZwFKsNGr1Q+9lcb/YvY91f68lgygFtzrQJjdbeZDfhwEIOPJfAYDOF9gTJXuy33r
	 O8HwPY2BulIgQ4v8PkaZaU7OovbAmF8XVbxEGuIsTtLM7PHnVQgkHmLCV7m4EK7MMOvVm
	 hwG70GmREcCPE3z0gO1y9Usl6bsscrZyBFILsLMzZu7KILPax17XdEX9NDCBVyKhNp/SR
	 TELVP0VEdVpGMSUjktzfZIAHVNeeoFHkHzZD1kD+VqLioGYy7iVs5qN2U7uMNKNzxY3MV
	 Ptn3vjUtfb4VIOGQbByzWTCh/25pSUBUpqSuI0g7bqG8SzQm8j1YutvFrFvzko5Zpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K3Sd986XMAwXNjPy95uJEcerR1k13DmGqZNDlnxiaQY=;
	b=yGtQIlLyZrs9BXZ/eFT8rhEAFlUOBxFLWfF+Z4wT6nOiN5/OMzH6oVIacwvo7SIAvkyb
	 m0xYkfjGeJEslCyF2jklZvWoALV7aTn7Wi+QMQMbJkcydgX+XCX6GUhqXog0CsR2VHEfA
	 +7ixGauY8YbQiJnFqepcmydx8lwtCxRfb6rsA7ZilReHLxE1COEDf1TCrOkRgEv+NlP5w
	 JpYBPmfCqkA3gPWETHVcukG0t/eeYwaOdWRTLyWaM5cLUMspjyycxZe0hXjPnzczw5OVh
	 fFk++CZJQEuvt+tDXFmuM74qeqOUFwFDWSoP8+bacKjpIjRWZM/Xp/aD+YxALbOkVJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NzuMEqXq;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9517D606A32C
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9517D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NzuMEqXq
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9851592ada1so527160241.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436474; x=1798041274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=K3Sd986XMAwXNjPy95uJEcerR1k13DmGqZNDlnxiaQY=;
        b=NzuMEqXqo9Gl17I/EJ7pA0zrXkCJ/vYYRRzo1MdkvIfRXgs2OkgVS4pmluJn/vo7cT
         VqHpAfq9OU8br7aJFrSkj4NPMUaCILD9JEtDh9NEKO0OsSu9SOHT6Nd/2aR1o9qqO1Tl
         VH66547C5dDAhO7F5F/prETF6SFqo6S05EQs9zkfGSTY2lZjtkqGBdb3cGOdlmxbTt2L
         FLl6OfIcR1RjY71q5cCoON2T9p4HGXoq5GXBllzgxanCCQr8pCAC8a6hMqJ/Pes8mF1P
         c/a+5YYm0szf7KSC+8Nm4UXwx8o4k1CgMfOKfxNrnhDG2ZkCkN+Txpyi47HhNN7HCeQm
         wVZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436474; x=1798041274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=K3Sd986XMAwXNjPy95uJEcerR1k13DmGqZNDlnxiaQY=;
        b=NAEWhQbKBLEzkHNeo3i8Im9zec+npZ6sQkTGVxtQPoz8ADgI+SLcVGFJA1QskwgDWA
         ioG9W6MbkLc/ZGH29IZE2bAUJ0KKjXyrivNCmH2Za4eLdA2S0smxCWry3mOEKyi7/nrJ
         5oKIbKVlSWbnV/E8/1i2giTgRoiUy4OmbDlMKeNOQB54uIfUwA/MYhOOZ87Y0+OSZyhg
         Q1zeisqq6b0yVxBg40ElJrzwg2f3EWA5JMxSaGQuZi+0m/2x1boJagxC5ErvtRHZTa08
         0q5EP65ig/U33rU879o3iwoXhhWpUQABpPtfeAUfYJdBLdiYQtzBdcxfS5MFhYy3TjYn
         h3Vg==
X-Gm-Message-State: AB4q+uF6wpw+DWOOa3RNkyVM4F1IRBw95FRZqPwwMDw0HT+Ajpe3xLUj
	9oerWWTl6cwrsVXBfOhY9DlMHt6ndadM/If88qz8DKgYlPCTXzMpnjwiyrHO5y3C
X-Gm-Gg: AZFdTZfFkk/8wPNNbGdOZUCmtK2AdRpKKeHOZQkyFkNaY27zVQfZEoqp9JorWf+Jn5A
	hUTO1VPEhUYXH0JLDbWO5Wom+CYezybEnxBvxphYQrCpGyoXXjg7V0oQ6Gdc80GmxHsg23EB2F0
	G7cM7NJ3rRUI7yHbLdVvCggwgtU8nlxF+xliqk/UQ0/pmm6r4BOTVDfY3e9pZrUfg7wK99pdZmw
	O2tc3PHD2n90MEN4hsSkEJRqf++EiyP4DeHFuKGqqe0atVVs/Sn39VWWPEBCTnolyG6H3ZqNZxL
	MsBdRg4FkyQhJo7n9UQackVvl9uXXUHBgp+M/yKx/MbMmJhJ4OwlbLalO6FMhrlZeswBGAja/Qd
	e05IBVoYo4AFrRc7w8HZ/0QVP4eTMkggNFtrdDegL5LyE0uudfsJVb4Amw9HXv8aXWJGGxkLtJW
	tEpfX80Xv5XZgK6EYfN9RFJpQO13d2Ihzw8YlX1VNwSpH5pCnbeMnnOkIBmm+/1XT8ZcUuTezow
	KOzsd3+Hi5RytJWj1xOGfX71tmOy0E9xoR91sUwS7dQcjzdCWyco6BolNhQIoThfevc2AX0HAGR
	nfnWGlXS0VV9eQMtfElfLA/y/Oz5wo4U6+dtdHQee6Md938soIxOYarQUu8MWRa99Rf5c03G864
	TrhYKFGY6/ZkKCMPNT0XD30J1uo2q/L7aeI6mRYdibWuqMgneedx8t6FQAOXP9VfZPBEaxu3I/3
	b3rTP4GeobT5hgPRXJBVtWhw==
X-Received: by 2002:a05:6102:3f92:b0:7db:451:6343 with SMTP id ada2fe7eead31-7dbd25d3b76mr1026978137.28.1797436474543;
        Wed, 16 Dec 2026 07:54:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.33
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 14/15] test: functional: add BR/EDR inquiry with a BAP set
Date: Wed, 16 Dec 2026 10:54:12 -0500
Message-ID: <20261216155413.91596-15-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216155413.91596-1-luiz.dentz@gmail.com>
References: <20261216155413.91596-1-luiz.dentz@gmail.com>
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

Discover both members over LE before inquiring for a BR/EDR peer.
Exercise both inquiry roles with the set streaming and verify both
transports stay active.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_bap.py | 74 +++++++++++++++++++++++++++++++++----
 1 file changed, 66 insertions(+), 8 deletions(-)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index c4ddf9860cec..cf8da3a2a6db 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -2255,6 +2255,49 @@ def test_bap_broadcast_restart_two_sinks(hosts, restart_bluetoothd):
 # earbuds while discovering or being discovered by other devices
 DUAL_BAP_CONF = BAP_CONF.replace("ControllerMode = le\n", "")
 
+
+dual_set_host_config = host_config(
+    [Bluetoothd(conf=DUAL_BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=csip_conf(1)), Pexpect()],
+    [Bluetoothd(conf=csip_conf(2)), Pexpect()],
+    [Bluetoothd(conf="[General]\nControllerMode = bredr\n"), Pexpect()],
+)
+
+
+@dual_set_host_config
+def test_bap_unicast_set_discovery_bredr(hosts):
+    from .test_gap import discoverable, new_device, scan_off
+
+    host0, host1, host2, host3 = hosts
+    initiator, left, right = start_set(host0, host1, host2)
+
+    # Discover both members over LE before switching to BR/EDR inquiry.
+    initiator.send("scan le\n")
+    expect_all(
+        initiator,
+        [
+            f"Controller {host0.bdaddr.upper()} Discovering: yes",
+            new_device(host1),
+            new_device(host2),
+        ],
+    )
+    scan_off(host0, initiator)
+
+    discoverable(host3)
+    initiator.send("scan bredr\n")
+    expect_all(
+        initiator,
+        [
+            f"Controller {host0.bdaddr.upper()} Discovering: yes",
+            new_device(host3),
+        ],
+    )
+    scan_off(host0, initiator)
+
+    for peer in (host1, host2, host3):
+        info(initiator, peer, [r"\tPaired: no"])
+
+
 dual_host_config = host_config(
     [Bluetoothd(conf=DUAL_BAP_CONF), Pexpect()],
     [Bluetoothd(conf=BAP_CONF), Pexpect()],
@@ -2265,8 +2308,6 @@ dual_host_config = host_config(
 @dual_host_config
 @pytest.mark.parametrize("role", ["inquiry", "inquiry-scan"])
 def test_bap_unicast_inquiry(hosts, role):
-    from .test_gap import discoverable, scan
-
     host0, host1, host2 = hosts
 
     initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
@@ -2275,26 +2316,43 @@ def test_bap_unicast_inquiry(hosts, role):
 
     transports = list(expect_transports(initiator, configured=True))
     acquire_all(initiator, transports, cis=2)
+    check_inquiry(host0, initiator, host2, role, transports)
+
+
+@dual_set_host_config
+@pytest.mark.parametrize("role", ["inquiry", "inquiry-scan"])
+def test_bap_unicast_set_inquiry(hosts, role):
+    host0, host1, host2, host3 = hosts
+    initiator, left, right, paths = stream_set(host0, host1, host2, "48_3_2")
+    check_inquiry(host0, initiator, host3, role, paths)
+
+
+def check_inquiry(host0, initiator, peer, role, transports):
+    from .test_gap import discoverable, new_device, scan, scan_off
 
     if role == "inquiry":
         # While streaming, the initiator inquires for a discoverable host
-        discoverable(host2)
+        discoverable(peer)
         initiator.send("scan bredr\n")
         expect_all(
             initiator,
             [
                 f"Controller {host0.bdaddr.upper()} Discovering: yes",
-                rf"NEW[^\r\n]*\] Device {host2.bdaddr.upper()}",
+                new_device(peer),
             ],
         )
-        initiator.send("scan off\n")
+        scan_off(host0, initiator)
     else:
         # While streaming, the initiator is discoverable and found by a
         # host inquiring for it
         initiator.send("discoverable on\n")
-        expect_all(initiator, [f"Controller {host0.bdaddr.upper()} Discoverable: yes"])
-        other = scan(host2)
-        other.expect(rf"NEW[^\r\n]*\] Device {host0.bdaddr.upper()}")
+        expect_all(
+            initiator,
+            [f"Controller {host0.bdaddr.upper()} Discoverable: yes"],
+        )
+        other = scan(peer)
+        other.expect(new_device(host0))
+        scan_off(peer, other)
 
     for path in transports:
         assert show_state(initiator, path) == "active"
-- 
2.56.1

