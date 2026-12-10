Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934877;
	b=EbeSmxcld/0jbaeH4R3Te5v3lDQ4BNU2DXS7vFIMx7UdKpBU174ZKe/O9IIeFcfRKmsi
	 erRjvnC+zcnbFnM4IU12J3DObvy+6StmB2D8pArvNozb0WABVp+wT5kLClCqX5FAyp6Dv
	 1bZz1Q9NbysLFoIoKC5OJULtXT5t3Q4u+NX7PUNDvrcFcDXjyiM7bvSvuencTd81c15nb
	 Ho7ocCfqBAxZCIe151SiGf3xHV2DREsYZ7BT45rsA/Xn7MoDVmaDRybmeDHm2hLDyjw1N
	 qRwBOpdbpmJZ6RR9YlT3UzIiR5coLDMMDx56etkhvGEKfZZfmO2/ryU9PD7njWKM4AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nmmM8TLBg8fmd848ZvrXRMR8UTiRjoQ8QjyAxJdf7kU=;
	b=edKeNN8v815C54P4OE5t07MiUQKGIa0gvND6PqUhf2Ups/70WcM/UTgj5SC+UWsNakmV
	 pt273wh0/ALvn4pW8Lwd3JWkJqPViRYMM0WOyfiDhfCfB7x+o+OS6FPEFxoXvS55dqweO
	 /c23L8Ku8MFxoB3Iw13rFeSSZeGdvUmfa7rGiycgTYn6SPNA+2hlWSU/YxOYQ3OS551Xf
	 GLrLd1dzSBXJ4U4erwQD+JP0O5he+0bNinMpS/2jlnXV3pgg3h9EYw2ATTAqNsTm1VEW1
	 1FsOwz4pql9iNCuiLKDV1tEHWTmVd7aWoFbjoVugkKUKILS9HAv3pKtsztrxc0CyNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2iIDZBs;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58F1606A334
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 20:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58F1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l2iIDZBs
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f02c224215so147062e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 12:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934875; x=1797539675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nmmM8TLBg8fmd848ZvrXRMR8UTiRjoQ8QjyAxJdf7kU=;
        b=l2iIDZBs55pLidSYu41xB5LuONILw7kKysPObaWYYBPxUwjWME1VlqrWM0qzK+MdlA
         iLpCc3wx+x4PSHlsV8EwwxoWSyIkFcuopHnQMrWGpZtmsV1xW0KiWBA+AaGbyWFMuxAQ
         x5OBkxSL53SmIIfA2btKWpQPLiZgyGq2m2MA3ZFAT8R41qc+DHKtKLcsHQ1Y9m3F2zIX
         J2kwG3aNsMSQwJUDf3iclSLNrjpy7Flek+AmQx2+oPcsXKxbBgjPI0wm75ztiyEM4ubW
         VQRoG6Hj1HrArHs7pvClrwFUKx38wjhrw/eewnUaJDZlj7Q4dTEvoRaM2ttJk+wQean3
         y9sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934875; x=1797539675;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nmmM8TLBg8fmd848ZvrXRMR8UTiRjoQ8QjyAxJdf7kU=;
        b=tjHNM9aO6HDajQHTqRghU2hCOX75WAsIlbf1ZV0fgoJFZeNE7WJGhpqYB0hOV1FvZQ
         boVZBki7GhN8QosmJIxl6QMn13vSu/P2tC5nye/h6WS8uWyT3rqedc7maI7+EJFDs4Ql
         Nf1Bo6vww3CPbThV/R5Qz4x4l/s2g6Qtnv2bfCbc/MKvSM5MkTjLHeijuVVDtDNB0iVG
         yp5FFj37H4GUwlvOv/wx7X14nM33EFEvK5i0hYVYC9uimApCHgyr9FHRUDE4ozf+mNeM
         jzn+2D+GS3W99uQ1u1+JvHRDqnMKBzzvLryDBobUH/1OPdtY4oLdSQzBHg8cMcdBYuke
         s14g==
X-Gm-Message-State: AB4q+uFQ87wjlOYOhfAcP3Vxs6dZup69a+hfAIB0FMogqE7bma64vxgL
	VjTGtmb2HKCbGEU3N2dh2UyU3FqQU3OPf3ygXakJC8TZvXznTZbwyZVEonu6+UUw
X-Gm-Gg: AZFdTZdZwrD5ykImcatCDTXwNpNQG26SEg4VKXeD4NTf0WDfY8K9GLO55ZYzP161Y1M
	am2n3/vNqx3/Vb6gdl49hpeHMeMCphQiW9VRCtKF6n5yuzxVU1AnN8kga4ApGf/jiqklzO1wWkj
	OXzzK3MX4yAf5DHc6OaY9ITm/jAlL0raykRBqU9G6+Uoi820jyI9edyYQ2J4c1rlS9/DA9e1Kra
	TXPeq9zz/RfM8pOnn58zPsjbETcb8nJm2Ha018e2QqPFi9dyVBvPxkwRGi3D2r6HvaMa8hVtJ4b
	xVGvEo0gyfBtVgESgdTtIZlhGW1X8Pvc8iFqpw3TlpnYUaxN7+hbeT9YNtmVPYLhM577btQ49kF
	rV5XEFn5vF+ZF6K6gqjyS/X6VlU9lvO4cR5gti1Sasem/VaPU2tCeWhKmBULO7ofGFFJU/ngXxt
	vPuiDyebBF4WrYmC/+DoodNKNgsF7NjGr2zEwP78BbsIUWtZqbfmBqvaItV7h22fKO/HzAydpMl
	KdyXF6tmz16IQrVQF62RxTx6xkO4EmwJxKm868k+FzOJ0xPMsEOaFna/hATKh66kcLUG7g2HxZY
	jPFSX7U8/Yk9OUPnvnL+4hT6WCP1sJZrw8tUje+tHpgToGRMvOaD5G5mjXxQIWM8AT78yO/EFpp
	sjT4LhZcskOxdbxVbhvfE0j8NjbX3rUQRoxIR0Y3O9JUHV5ughlTxiHw=
X-Received: by 2002:ac5:cd2c:0:b0:5f0:1ad0:19a4 with SMTP id 71dfb90a1353d-5f067e1cc8cmr186186e0c.21.1796934875472;
        Thu, 10 Dec 2026 12:34:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a742afsm182729e0c.7.2026.12.10.12.34.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:34:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 2/2] test: functional: add BAP set pairing agent tests
Date: Thu, 10 Dec 2026 15:34:23 -0500
Message-ID: <20261210203423.3800647-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210203423.3800647-1-luiz.dentz@gmail.com>
References: <20261210203423.3800647-1-luiz.dentz@gmail.com>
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
the other member only when AutoAcceptMembers is disabled. The agent of
bluetoothctl accepts requests automatically, so the request is detected
from what it prints.

The pairing of the set is moved out of the set_hosts fixture, as these
tests need to pair from a clean state and check for extra output.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst      | 27 +++++++++++
 test/functional/test_bap.py | 89 +++++++++++++++++++++++++++++++------
 2 files changed, 103 insertions(+), 13 deletions(-)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 133ca07daf0f..c009c3c86a2d 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -805,6 +805,33 @@ test_bap_unicast_set_transport_acquire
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
 TRUE WIRELESS BROADCAST ASSISTANT
 =================================
 
diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index c22e5c134964..fac2072f5729 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1184,15 +1184,7 @@ def secure_connections(hosts, request):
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
@@ -1206,6 +1198,20 @@ def set_hosts(hosts, secure_connections):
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
@@ -1219,6 +1225,19 @@ def set_hosts(hosts, secure_connections):
     # a previous test would already be paired, connected and part of
     # the set, so none of the events waited for below would be
     # reported again
+    transports = pair_set(host0, host1, host2, initiator, left, right)
+
+    yield host0, host1, host2, initiator, left, right, transports
+
+
+def pair_set(host0, host1, host2, initiator, left, right, extra=(), failures=FAILURES):
+    """
+    Pair the members of a coordinated set, host1 and host2, from a clean
+    state, returning the transports of the PAC Sink of each member.
+
+    Each of the extra patterns given has to be matched as well, and any
+    of the failures fails the pairing.
+    """
     remove_device(initiator, host1)
     remove_device(initiator, host2)
     remove_device(left, host0)
@@ -1275,12 +1294,12 @@ def set_hosts(hosts, secure_connections):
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
@@ -1311,6 +1330,50 @@ def test_bap_unicast_set_transport_acquire(set_hosts):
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
 def discover_set(source_host, source, left_host, right_host):
     """
     Scan until both members of the set have been found.
-- 
2.56.1

