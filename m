Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358551;
	b=PlNdh5w/22B52m+qc4r/CqL52s5S2Fl2GL9xn2lRY6CzhEhenF6NSmEsT2vLrEkdTJVo
	 UJsTr4gzFsSM6IgyicSkiObA6m5CC6n8IhDcROM9caiEBxRn/YqzdgVdTqj9aSZXW9H1p
	 RQE2ug5iWGLibklk6LcIkqs+Vu5kIN8uBen8nyqs4HDij8JWrI7Yjqx86MgAFvUan96zP
	 KbD2kciMIKxySycc2KkP/+Jt6vpwcV1zRr5Yy/9actV3PC9Q8SYStT2eWbpw3jAkp0iE+
	 SSIGHI1Fl7izSKxXwRrGAjhFHSHwEaG2/Oqy+ZIb/AyHVMfDov6oDRVDVXgx7Y20fVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=prkKx7ilikCBhAElVLiT0tcNyOsaVgDJhCC6mGImoHo=;
	b=z9FQaV8mJi2OtQ9JwacGz862W2O1vEa9BySm+yz/0wlcpigrDhxe1TefY9H8qUKjAwIf
	 or4P/sF/9sW7erm4WqJE8XMmwaslXILkez+yzXIjMjnIK4fxt9Bb/0S1E9Qd9OAH+8nD1
	 5y4SnxEjeAaTj0EmuU1vCqCfnGwm0On0toLORVBApertlV5ywKvRwF55+Mtd4B78qz6M/
	 HwwUmMV8wrk94y4DpDR7/MYySOkzEGf/GKPqK8NZczeqNDJM1VXLi6RZvida0vKzuBaOV
	 AQxATifH+vdVq8jDW0fNXfwTigR+/xH7ltXUw3UMO3fPGYbLBMRSo/eaAX7r6n61fcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+pad62N;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E58606A324
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E58606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f+pad62N
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f0339ec561so385334e0c.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358550; x=1797963350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=prkKx7ilikCBhAElVLiT0tcNyOsaVgDJhCC6mGImoHo=;
        b=f+pad62N/PLPm0rZEalQDkZphWWJSX0D1AHbPUVOnjBQG8go7Ld8GmMCy62/XPHwYL
         JgSwpI+mguwZpYkDecVRBjc8v73WBxG5U+EDbs56U8nOHcBcZSNRnM3QICVcNiTEwV5Z
         8cvHYEL6gcCeS+ZJrIl1mTLyzkIrGri0C7MCZej3j4DKXURhMFAN/CRGijBoHZmhDvOJ
         CekMVglM4yvkDx9IOz4u4qSD+rrJAGHOA9tKD6VpZZNN7gjN6oRbNr2Wf/UmJZnyV5ET
         NkTqqN6ZIfwuMaSyHEfs+La/nN9Qmwdaqo1LR/P+7wB4Q/Dr2FGN+BM7K9X26yRPcu47
         UefA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358550; x=1797963350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=prkKx7ilikCBhAElVLiT0tcNyOsaVgDJhCC6mGImoHo=;
        b=RiR5zd3kBTWTJkfWPF8iljuA32v/NXW4lMj4XxogcKz+VUckfAJI77BOT0styP81dD
         u1K6koPv++wQPq6JIR89OfoX6gkeJAzqqJ72ScEsdYnw9dE5IsOoJb50GcCva47DOmtK
         wpjc8fduQDevDanjBTiPrXwHBG6zLShG3Vux2BLHhjnQ1IiJ4v8AXPY47mh2tow0m6HK
         cgPglG4r7HskcqMkVItSEgN3/brtPh6nTv/sNle2NJIswgbCX7+5jrZwyE/ksJc0Mbqb
         zqTRtLGoJrK8N+EceSA+yXtwSeYECfK69YytM5p/QUIBV6KIsQUT2vG5SS7rAqkYPCcL
         qTkA==
X-Gm-Message-State: AB4q+uEAUhmde663sOPNKED4wGb31IUf0PCe4tOTRVQWZalVIOME7MUO
	aWobfJa44Mc6jLPTJ9q5yYtbi6Pm9LpN8Q8Yb813SNZx1JLXufASeN1qZjYIDACGv+o=
X-Gm-Gg: AZFdTZfvg6h+gL6sJUPrH+UiwWi19Z+oNH7bIqgP7rIUJviH4D7D9UtHPma4d/TO+E2
	bzQw6EfsBRRGUfCvZJkkE5vB0JS93CMhpmF6cb5jIHjq6GNaKbGgkqjoKtxr/AgIfDh/0sCT8i0
	2mSXsRK0rwblO2bpehIyo/kCb4sWuND7v2yEVWpFLDIe09pNvawiEcGez3uR2Il2t8whMZs0yaM
	BGMoJKzqUu2TvKPSaQahMyiBVTkD88utw2zTAf8tScEUqEBWPeQGohy0IRtYf0qP9dCcMLXK1DY
	CoROeGAjiNyVtKQPP+e/DBCf+e5+qayyXbN+q1g/7M4g/HlnPta3hG7oHh2v6AhjqiYVTn9A1MF
	CGhVThJQXj5JuldOXW24Xm9DKp+Rm/Q8lP9hT8bdV395Rea01zMidA6R+oiokNB1xN88gMrMWju
	QRhuhtJ3RIXUhjq2lwv7rwxY069J6h5r8SQZmkZR6DbW72HPVeFL2756blK5nza343l4Pc0ZIXH
	glewFSdVzQFSEbKT218Zabp3JokPMmnMdGrWWdGhkSCsNDnAnYsI5WgNTXEZPmgulsBuL/B0i99
	14ORN/HKPsAvqeDyZugTYFcarWKcwe0MTaWGkKTfyzzT0dOp4iodiC3bnJUK+H+NHE2gIn4N7U+
	EwYTT9hRjdsBWWI1xMANzSpnIKcioqozRipG3y8QF84h/1os7dFlsP2s=
X-Received: by 2002:a05:6122:129c:b0:5f1:9cbd:b7a2 with SMTP id 71dfb90a1353d-5f1ab6d4d47mr373628e0c.19.1797358549815;
        Tue, 15 Dec 2026 10:15:49 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.49
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:49 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 12/13] test: functional: add BR/EDR inquiry with a BAP set
Date: Tue, 15 Dec 2026 13:15:24 -0500
Message-ID: <20261215181525.1730655-13-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181525.1730655-1-luiz.dentz@gmail.com>
References: <20261215181525.1730655-1-luiz.dentz@gmail.com>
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
index 76d4d4192f60..dd5a4a782e13 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -2253,6 +2253,49 @@ def test_bap_broadcast_restart_two_sinks(hosts, restart_bluetoothd):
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
@@ -2263,8 +2306,6 @@ dual_host_config = host_config(
 @dual_host_config
 @pytest.mark.parametrize("role", ["inquiry", "inquiry-scan"])
 def test_bap_unicast_inquiry(hosts, role):
-    from .test_gap import discoverable, scan
-
     host0, host1, host2 = hosts
 
     initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
@@ -2273,26 +2314,43 @@ def test_bap_unicast_inquiry(hosts, role):
 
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

