Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007176;
	b=wd6snk6/6/5sOsRPlOJv4y/fpQK/LoM92xCY8v3Aj5hFxcBbu/PRuBag8CAaZa7BVU4N
	 JkpXYp7TkMvp3ergSltj9eB11x7EEj/TBc/QH3jCZMI+VVdgg24nhkax96s4XvAXqrHrF
	 QOg2og0mfAd1fdLT6F/xG091X8Acu9s+fXb26Xvm4vzEoTErTxGhjCXQ+OTxSSSVS+qqn
	 h8du/Rh6lFgQ2Ml4AYIpEBAulqzA0+Md7M7En5ZdtIn+KzT8erSxg7orkmj5MzMIsdqgw
	 QLLOgikb6AARlOGkfyLt+hD4g2XcI0BAKc0tX3b5XlVqQ/TBglIrTDUkm+fNhtJBYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jQjD/5licJIo0lRBA5pWx1/y9kOHaJPfAKnfyeaqf1s=;
	b=R7ffDSGwH3jFE6zM/3cuIvd/uaL+VxJvMUebKOM+qrx2YUMsoiWYfZoYGgPJ0SrzBufR
	 kChChixa7JZybHbH5/mlGggf2v3Gdpzz++W9uHx/JpVZBxK59wFF6jPmCeqtuhfUwl4SG
	 0fFHDiNtlyu1uJXTnV+agOgNB/hc+41/XyYiXkxDX9/pUQ7Ldtiq1zhn0Eei+y5c2ZC4/
	 xJdQgFZOqYxg7Ia0xPVKoWWTaWF2Wr3Ww6pkW5L+9PKH6M4ctLkRLSsenPR1RA2sk7QLm
	 qLpzm8o1w28GPoXdaMdfUjiywdLe8kmBe6oszpNpMz25Jr93JYacfZl4Njt7WU+IZvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2ejSTCW;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51C7606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B51C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b2ejSTCW
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99e0b348a05so265687241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007174; x=1797611974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jQjD/5licJIo0lRBA5pWx1/y9kOHaJPfAKnfyeaqf1s=;
        b=b2ejSTCWV8XohrobDz4xsXXYsY/NOu1Lruedn4Gg24VNp2ePJJ0uzddht00mY/KU77
         aqNmiasoicJjhVIPgGgYV2F3oLorCl2AoCKmwg7/UErgD0EMzk5zw1puAZtIpGXmZidn
         9aqp9oXS9GJHv4Entx9ZepaJb1MQfXZBfd9icj/HHwdL38hGLTooWruT3MZZFeQuzhpm
         tlPg4hI2/Jo4oXzRQqXi0Z5JN/7cMqK9P3V7skmFPFklwaYHd5bz52IsyKMdDijPD+3x
         xZx5Gd+nCUyndpGj6/UuXfVJiVImyQr3XNeK9Y/T87mCm94xMS1JYcnEg4wcI3dTU6zn
         ajhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007174; x=1797611974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jQjD/5licJIo0lRBA5pWx1/y9kOHaJPfAKnfyeaqf1s=;
        b=mCCNMM0sTM7v4zbonrUwiMn5bPtaZIjJRM5/GMTOF5JJ2SAd7QWVmgRxLFFFaqxuQh
         CPcACdxXhsOajbkjLLn8GZ0xTw4KIl3+ToxgIRURTvW3LvQyMC9Y3l0ZKR5NMTbSirx+
         7BEtsf+64wliuRK86pLFwDGPpRQEywz6E3RcW5xmkPY1QTqm08JjSXKfQi7DQIJHVkop
         BHR58f6e6uAjyV6gz6zwxVHGIQhVW9n545T+vzx2k28bKtFWX58Vq1qtkVk4UCVz/aMs
         w1q/KOENRHulO/NgNKTVWlw5IVrh+/qlWoXorwyslWQjuVRxKfEau41Jk06Lxk0hQtHk
         VECQ==
X-Gm-Message-State: AB4q+uHiy0R3eTvDpAgv0Yf+7bf3GJEhHqu8BK2Tkm9Kx/I7q/nw9M6H
	Wnq/iHb/AL7YcxoZYPVL+mQ9e06vHHW51FCt7j8uiauAe4K2dIxRp+SHBC78i3KE
X-Gm-Gg: AZFdTZc/ZJph7PQSKiaSAkQZbOSwpImzYA3Civ/vraGi2Bg4xIE66vWAUW7QEtyc3oS
	pNT5g0tOKGoYwLsjWErp/GH2+yQNOd2Z+wOjkw0P4LvO6p5+fyKlXAhuMbkSmlQXDkq1YWw5uwd
	MmS8L8NYLBSJkbMauwe/P92DWvdeJ/EsHOY1EYxs+NmLZytGP/a+8fbbfV/nVNS+QuxuA2dqP+s
	WSaKXF2VStikxnLvlCID5rRdrviF98uihT/Im0zG7nXw1jbDD/Z4A7fPhY5wfcJn24Qf6h1ta3K
	6aWtBpHSVInzcsutAr5iiJ3MdfsM4zdrjeaPPA+dTA6LseR+0G+spUvsZfa4GlrWXAB5twKN+wL
	FDHKIuQFvMnqYv7L6OjutuKJJdvOds4SIAVG6TyY2tZyMbWwLGvwm/6Z5tTIpd+cQY0tRvPYBDG
	Esut/7MsbB33CGc1Qve9ovbZM8JeBQ2x89pvken2PRpFrKYRBuKFUfG669jnBHjd8GfbJeQUs3p
	Wa4WBWb05HkNvLY+5cjK5CTP+ZYQRU+1YSuvN0KVyWXnnyyBfOu8aYfb94V6yJx8GLjogPjbxAp
	AVvGJLdite/vtdtthtaqehItogOb9Us66lVXor7/m7hhmBe3hyJs9GGOBPHHLi1zyQ3dOGwogDq
	4uamnLPymLgf+N6IviPzsMp4OSlGtZhz4O37B4wjvSOB9j7UKueRPp8E=
X-Received: by 2002:a67:e7c9:0:b0:7d2:cc5a:f0bd with SMTP id ada2fe7eead31-7db732a59d0mr2305657137.19.1797007174421;
        Fri, 11 Dec 2026 08:39:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72f12879sm1288440137.10.2026.12.11.08.39.33
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:39:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 2/2] test: functional: add BAP set pairing agent tests
Date: Fri, 11 Dec 2026 11:39:22 -0500
Message-ID: <20261211163922.4146035-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211163922.4146035-1-luiz.dentz@gmail.com>
References: <20261211163922.4146035-1-luiz.dentz@gmail.com>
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

Check that pairing a coordinated set calls the agent of the central for
the other member only when AutoAcceptMembers is disabled, or when
another device advertises the same RSI as the member. The agent of
bluetoothctl accepts requests automatically, so the request is detected
from what it prints.

The pairing of the set is moved out of the set_hosts fixture, as these
tests need to pair from a clean state and check for extra output.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst      |  44 +++++++++
 test/functional/test_bap.py | 173 ++++++++++++++++++++++++++++++++----
 2 files changed, 200 insertions(+), 17 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 133ca07daf0f..ee82510fcb93 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -805,6 +805,50 @@ test_bap_unicast_set_transport_acquire
 	transports of both members have to be acquired: acquiring only
 	one leaves the group incomplete and no CIS is created at all.
 
+test_bap_unicast_set_pair_no_agent
+----------------------------------
+
+:Setup: As above, from a clean state, with Secure Connections on and
+	off.
+
+:Steps: Pair the initiator with one of the acceptors over LE.
+
+:Expected: As in test_bap_unicast_set_transport_created, without
+	``Request authorization`` on the initiator.
+
+:Notes: The other member is paired Just Works without the user
+	requesting it, so its pairing is accepted on the basis of the
+	member that was paired (``AutoAcceptMembers`` in the ``[CSIS]``
+	section of `src/main.conf`). The agent of `bluetoothctl`
+	accepts requests automatically, but still reports them.
+
+test_bap_unicast_set_pair_agent
+-------------------------------
+
+:Setup: As above, with ``AutoAcceptMembers = false`` on the initiator.
+
+:Steps: Pair the initiator with one of the acceptors over LE.
+
+:Expected: As in test_bap_unicast_set_transport_created, with
+	``Request authorization`` on the initiator for the other member.
+
+test_bap_unicast_set_pair_copied_rsi
+------------------------------------
+
+:Setup: As above, with a fourth host advertising the RSI of the right
+	member, copied with ``btmgmt add-adv``.
+
+:Steps:
+	1. Initiator: ``info <right member bdaddr>``, for its RSI.
+	2. Pair the initiator with the left member over LE.
+
+:Expected: As in test_bap_unicast_set_transport_created, with
+	``Request authorization`` on the initiator.
+
+:Notes: Each member generates its own RSI, so the same RSI advertised by
+	two devices means one of them copied it. Neither can be told apart
+	from the member, so the user decides through the agent.
+
 TRUE WIRELESS BROADCAST ASSISTANT
 =================================
 
diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index c22e5c134964..0c1485a325c2 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1172,6 +1172,28 @@ set_host_config = host_config(
 )
 
 
+def start_attacker(host):
+    """
+    bluetoothctl with an agent accepting pairing, so the device posing as
+    a member never blocks it.
+    """
+    ctl = host.pexpect.spawn(
+        [find_exe("client", "bluetoothctl"), "-a", "auto:NoInputNoOutput"]
+    )
+    ctl.expect("Agent registered")
+    return ctl
+
+
+def advertise_rsi(host, rsi):
+    """
+    Advertise the given RSI through the management interface, as
+    bluetoothd only advertises the RSI of its own SIRK.
+    """
+    btmgmt = find_exe("tools", "btmgmt")
+    data = "072e" + rsi.hex()
+    host.call(run, [btmgmt, "add-adv", "-c", "-g", "-d", data, "1"], check=True)
+
+
 @pytest.fixture
 def secure_connections(hosts, request):
     """Set Secure Connections from fixture param"""
@@ -1184,15 +1206,7 @@ def secure_connections(hosts, request):
         host.call(run, [btmgmt, "sc", request.param], check=True)
 
 
-@pytest.fixture
-def set_hosts(hosts, secure_connections):
-    """
-    Initiator (host0) and two acceptors forming a coordinated set, one
-    taking the left channel (host1) and one the right (host2), paired
-    over LE.
-    """
-    host0, host1, host2 = hosts
-
+def start_set(host0, host1, host2):
     initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
     left = start_bluetoothctl(host1, "bap-sink-lc3-left.bt")
     right = start_bluetoothctl(host2, "bap-sink-lc3-right.bt")
@@ -1206,6 +1220,20 @@ def set_hosts(hosts, secure_connections):
     left.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
     right.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
 
+    return initiator, left, right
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
+    initiator, left, right = start_set(host0, host1, host2)
+
     # A previous test may have left everything in place, in which case
     # there is nothing to set up and the transports are used as they
     # are
@@ -1219,6 +1247,30 @@ def set_hosts(hosts, secure_connections):
     # a previous test would already be paired, connected and part of
     # the set, so none of the events waited for below would be
     # reported again
+    transports = pair_set(host0, host1, host2, initiator, left, right)
+
+    yield host0, host1, host2, initiator, left, right, transports
+
+
+def pair_set(
+    host0,
+    host1,
+    host2,
+    initiator,
+    left,
+    right,
+    extra=(),
+    failures=FAILURES,
+    others=(),
+):
+    """
+    Pair the members of a coordinated set, host1 and host2, from a clean
+    state, returning the transports of the PAC Sink of each member.
+
+    Each of the extra patterns given has to be matched as well, and any
+    of the failures fails the pairing. The other hosts given have to be
+    found before pairing, along with the members.
+    """
     remove_device(initiator, host1)
     remove_device(initiator, host2)
     remove_device(left, host0)
@@ -1235,10 +1287,7 @@ def set_hosts(hosts, secure_connections):
     # found later would not be part of it
     expect_all(
         initiator,
-        [
-            f"Device {host1.bdaddr.upper()}",
-            f"Device {host2.bdaddr.upper()}",
-        ],
+        [f"Device {host.bdaddr.upper()}" for host in (host1, host2) + tuple(others)],
     )
 
     # Stop scanning before connecting, so the discovery does not
@@ -1275,12 +1324,12 @@ def set_hosts(hosts, secure_connections):
             f"Device {host2.bdaddr.upper()} Bonded: yes",
             CONFIGURED + TRANSPORT.format(dev_addr(host1)),
             CONFIGURED + TRANSPORT.format(dev_addr(host2)),
-        ],
+        ]
+        + list(extra),
+        failures,
     )
 
-    transports = [m[0].decode("utf-8") for m in groups[-2:]]
-
-    yield host0, host1, host2, initiator, left, right, transports
+    return [m[0].decode("utf-8") for m in groups[3:5]]
 
 
 @pytest.mark.parametrize(
@@ -1311,6 +1360,96 @@ def test_bap_unicast_set_transport_acquire(set_hosts):
     )
 
 
+# Printed by the auto agent of bluetoothctl on RequestAuthorization
+AGENT_AUTHORIZATION = "Request authorization"
+
+
+@pytest.mark.parametrize(
+    "secure_connections", ["on", "off"], ids=["sc", "legacy"], indirect=True
+)
+@set_host_config
+def test_bap_unicast_set_pair_no_agent(secure_connections, hosts):
+    host0, host1, host2 = hosts
+    initiator, left, right = start_set(host0, host1, host2)
+
+    # Neither the member paired by the user nor the one paired along
+    # with it calls the agent of the central
+    pair_set(
+        host0,
+        host1,
+        host2,
+        initiator,
+        left,
+        right,
+        failures=FAILURES + [rf"({AGENT_AUTHORIZATION})"],
+    )
+
+
+@pytest.mark.parametrize(
+    "secure_connections", ["on", "off"], ids=["sc", "legacy"], indirect=True
+)
+@host_config(
+    [
+        Bluetoothd(conf=BAP_CONF + "\n[CSIS]\nAutoAcceptMembers = false\n"),
+        Pexpect(),
+    ],
+    [Bluetoothd(conf=csip_conf(1)), Pexpect()],
+    [Bluetoothd(conf=csip_conf(2)), Pexpect()],
+)
+def test_bap_unicast_set_pair_agent(secure_connections, hosts):
+    host0, host1, host2 = hosts
+    initiator, left, right = start_set(host0, host1, host2)
+
+    # Only the member not paired by the user calls the agent
+    pair_set(host0, host1, host2, initiator, left, right, extra=[AGENT_AUTHORIZATION])
+
+
+# The RSI as reported by info, the AD type then its value as a hexdump
+RSI_RE = (
+    r"AdvertisingData\.Key: 0x2e \(46\)\s+"
+    r"\S*AdvertisingData\.Value:\s+((?:[0-9a-f]{2} ){5}[0-9a-f]{2})"
+)
+
+
+@host_config(
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=csip_conf(1)), Pexpect()],
+    [Bluetoothd(conf=csip_conf(2)), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+def test_bap_unicast_set_pair_copied_rsi(hosts):
+    host0, host1, host2, host3 = hosts
+    initiator, left, right = start_set(host0, host1, host2)
+    attacker = start_attacker(host3)
+
+    remove_device(initiator, host3)
+    remove_device(attacker, host0)
+
+    initiator.send("scan on\n")
+    initiator.expect(f"Device {host2.bdaddr.upper()}")
+    initiator.send("scan off\n")
+
+    initiator.send(f"info {host2.bdaddr.upper()}\n")
+    _, m = initiator.expect(RSI_RE)
+    rsi = bytes.fromhex(m[0].decode("utf-8").replace(" ", ""))
+
+    # Another device advertising the same RSI, as copied from the air
+    advertise_rsi(host3, rsi)
+
+    # Whichever of the two is connected, it can't be told apart from
+    # the member, so the agent is called instead of accepting it
+    pair_set(
+        host0,
+        host1,
+        host2,
+        initiator,
+        left,
+        right,
+        extra=[AGENT_AUTHORIZATION],
+        others=[host3],
+    )
+
+
 def discover_set(source_host, source, left_host, right_host):
     """
     Scan until both members of the set have been found.
-- 
2.56.1

