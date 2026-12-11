Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005883;
	b=zgcHuXp/zMhUycL01Lk1usjv0rEXVWyJUVORizwN3ILTMFPwFf89trq9RhsVpOi0+dW3
	 P5lGkbwIcUxCix/GXbbbamDK6eF2ejIRGcx5B4tQRH4AwJ10lWOCCK/KI4WNPWebVjoPh
	 fcEzIwBavfaTbzD9s+7iQY/qmDn0DjNbjQYN1zcW8TJHnLe1bIzkVkz6vIVBUAkdT2rex
	 Frq1oIpyuJYYCA38QkxNom2cEF5DCVSAJqSqPdPMW6G7A/ZElI73OawRUqRwxndJloOih
	 s+qDNHKRrXNL3TzRrLswB2A7MIYbDNbIR+OS+omrJ3o1UwmFxCj6cwEOe+SMV3Sjyjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
	b=z6WM0wKmJrmDHnQRisbR/ww1+YSNp4TaLQWdK8JqlaPyZyBK/yIxJUU05FUyREpDcpb8
	 syRk563B3PuDrVJB8eDkenMqjA3gZZCElHuRq89w6Rf1kctjYe10gJUgoy6/EJD5vf74f
	 ISkM/iO/s2s1943mA2uycoCFrYQktAMAb/HFaz6r6/hTottHpzB4mvtymVRGaXd82Gehb
	 cqj5H8LswlD/jxN5NiCsCNHUFqUmnoZiLDfQ8ItP0ev+ogC7ZUlCK/nRa9ilqiyWgP1lm
	 wo70lnO8bj6LwNiqYDIlbq2xrL1VOqrxLpBhGZ00WApDweBG3/+8slMMe0NmFoWGuBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JXKxa6mr;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE0FA606A68E
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE0FA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JXKxa6mr
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso667843137.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005882; x=1797610682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=JXKxa6mrJs5JtrJ7aSputPxd/o8wT3pTERARJlfOWB3BnixEr+eHVYOfO9ixIBhSx6
         1Po9x28LL+8irhySi6CQ4M1AqbJxGkXobqcOSuGX0MY1Ge2GMy491CU7rYQEXaTT8FSx
         2gYZlnMGGZH8PEyk+B+tO59qVUgIydCRAUX0p/LYdfNHYUiyZY24ojx0TMD1BIPD7yLq
         5nQy2x49slnCFjvdtcbg1FpZPK2c77w8jnmeoLNMy7Uarshf+zo1dkwDHg+039LiSQn3
         DxQj87JLwp0kDrHcDBbszAa82y05sop607XuLZaNrel3ibyYNEKMPYjkZhGmGmA2frJB
         LHYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005882; x=1797610682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=0SYd1KRDSI8MekfqUutg0BbgRW3S55dPhKU+hJVpeSTuyW+I1AQ5t4Z6Wylga0NQpY
         Ccz0KWJnKi99lAemca6qQZ3fg6t7fkFD/0a24l41hoNQRTkXofrsScBOJsK1UmgSoLe0
         zilrXYwDWoDDqVbPbJyBuvEvIvPPqMlQVv5L1dEkU8MUNXvIjkSF74h6+pNTqn3+nmkW
         G/lBNmB+45qjy7xeM/gTxAspKz4+X35j+CNWRZ4NvVK6c+UcIfedjv0liPpBz6lQy5nV
         JUhyamV2wRjADwpI6FVS4DHbzA+QNWMHNBbsDrMacM9ztYZmCNgV2b+zPyomAWS+cirr
         ZNxw==
X-Gm-Message-State: AB4q+uERWB9pNCbqEFyxLZ0m0zL22x1uio5bTNtvZsnVa+4TcNXaxddX
	dgqN0UTPVmRHNSVqvlKLmo19vg9Cb+cV9qRKLbGpZabBswRy1Gtojh/lmF3UkYQm
X-Gm-Gg: AZFdTZdyqC/bDcC1X58VoD0GZ8a06weJFdv0wEiOtX7GxdX6+5DV17whB8JdtEwcncC
	znZF+c3fapg8aVyVayoGK7JE9sgJz+7itlRAql75RAEzgdGCE6LtcJW0ECB/nB+9zqIGHIKmyEP
	+bQOWJeic+zbxHQSovHD0nQtJUT/iIFp0IHz+uTHn/Rbe0CUgtswMokeYUOMrwDdSm8g3D6GlAW
	vXRFbTPoEnio8g6hSiktIGfYHAOtbLBbrVeGZeerxrahMst64j/abMn+Fk1gu1VlP2RkaNYZTAg
	dx2fliDv4zWtyfiASEgZprWYITlKvhmTe7dGjPSyADbQJd5llVecHnFcsjKdKsdt/P+3sH8ukR5
	HpLUkTZjBb48MvvusjiVEtdb9vvu9LeshDhCU2XfSqTST1FNMdKcyP4gskhrpq/0LBfxC8CxDwS
	1C/AQWV/vCEVEifcRbBYZkYy0zypGdmI9AomQ1+eIhZmGdumSHIqkdDymMV3acq7BdCxKiu6SoQ
	44AmtOVxxt9dthrvqJ/VpSstGJzI3asjsguYCxtyW65HzAkgUmHYXcRrY9Z/BP2tY3oW8yMJezq
	/v8UBT57twSyw8+9LgfiBhdcjDQm+Q3eDevUcnApQvq6GbKaiIYvmvfkKhKNvARJaqdkQg3dJam
	an07nHj8wYBXRSQNkUgvqrQeHE+xHnhIr6FLOM+FKDkJ9n8JXlUxEdE8=
X-Received: by 2002:a05:6102:8659:20b0:7db:7f8e:366d with SMTP id ada2fe7eead31-7db7f8e4f28mr541184137.25.1797005881574;
        Fri, 11 Dec 2026 08:18:01 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:01 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 11/39] test: functional: add BAP discovery and disconnection tests
Date: Fri, 11 Dec 2026 11:17:15 -0500
Message-ID: <20261211161743.4125097-12-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_discover, checking the audio services of the
acceptor once paired, test_bap_unicast_disconnect_acceptor and
test_bap_unicast_disconnect_initiator, reconnecting after either side
disconnects, and test_bap_unicast_set_disconnect, with one member of a
coordinated set leaving and coming back.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 116 ++++++++++++++++++++++++++++++++++++
 1 file changed, 116 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index c22e5c134964..447c616ce114 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -583,6 +583,96 @@ def test_bap_unicast_reconfigure_metadata(unicast_hosts, metadata):
     )
 
 
+PACS_UUID = "00001850-0000-1000-8000-00805f9b34fb"
+ASCS_UUID = "0000184e-0000-1000-8000-00805f9b34fb"
+
+
+def info(ctl, host, patterns):
+    """
+    Expect each of the given patterns in the info of host, listing it
+    again for each of them as an expect discards what it skips
+    """
+    for pattern in patterns:
+        ctl.send(f"info {host.bdaddr.upper()}\n")
+        expect_all(ctl, [rf"Device {host.bdaddr.upper()} \("])
+        expect_all(ctl, [pattern])
+
+
+@unicast_host_config
+def test_bap_unicast_discover(hosts):
+    host0, host1 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+
+    acceptor.send("advertise on\n")
+    acceptor.expect("Advertising object registered", timeout=REPLY_TIMEOUT)
+
+    initiator.send("scan on\n")
+    initiator.expect(f"Device {host1.bdaddr.upper()}")
+    info(initiator, host1, [r"\tPaired: no", r"\tConnected: no"])
+
+    initiator.send(f"pair {host1.bdaddr.upper()}\n")
+    pair_wait(
+        initiator,
+        acceptor,
+        [PAIRED, f"Device {host1.bdaddr.upper()} ServicesResolved: yes"],
+    )
+    initiator.send("scan off\n")
+
+    info(
+        initiator,
+        host1,
+        [
+            r"\tBonded: yes",
+            rf"UUID: .*\({PACS_UUID}\)",
+            rf"UUID: .*\({ASCS_UUID}\)",
+        ],
+    )
+
+
+def disconnect_reconnect(host0, host1, initiator, acceptor, by_acceptor):
+    """
+    Disconnect from either side, then have the initiator connect again
+    and check the transports are created again without pairing.
+    """
+    expect_transports(initiator, configured=True)
+    expect_transports(acceptor)
+
+    if by_acceptor:
+        acceptor.send(f"disconnect {host0.bdaddr.upper()}\n")
+    else:
+        initiator.send(f"disconnect {host1.bdaddr.upper()}\n")
+
+    expect_all(
+        initiator,
+        [
+            f"Device {host1.bdaddr.upper()} Connected: no",
+            r"DEL[^\r\n]*\] Transport /org/bluez/\S+/fd0",
+            r"DEL[^\r\n]*\] Transport /org/bluez/\S+/fd1",
+        ],
+    )
+    expect_all(acceptor, [f"Device {host0.bdaddr.upper()} Connected: no"])
+
+    initiator.send(f"connect {host1.bdaddr.upper()}\n")
+    expect_all(initiator, ["Connection successful"])
+
+    expect_transports(initiator, configured=True)
+    expect_transports(acceptor)
+
+    info(initiator, host1, [r"\tBonded: yes"])
+
+
+@unicast_host_config
+def test_bap_unicast_disconnect_acceptor(unicast_hosts):
+    disconnect_reconnect(*unicast_hosts, by_acceptor=True)
+
+
+@unicast_host_config
+def test_bap_unicast_disconnect_initiator(unicast_hosts):
+    disconnect_reconnect(*unicast_hosts, by_acceptor=False)
+
+
 # The initiator runs in testing mode, so its transports can be
 # desynchronized and each direction enabled on its own
 duplex_host_config = host_config(
@@ -1311,6 +1401,32 @@ def test_bap_unicast_set_transport_acquire(set_hosts):
     )
 
 
+@set_host_config
+def test_bap_unicast_set_disconnect(set_hosts):
+    host0, host1, host2, initiator, left, right, transports = set_hosts
+
+    right.send(f"disconnect {host0.bdaddr.upper()}\n")
+    expect_all(
+        initiator,
+        [
+            f"Device {host2.bdaddr.upper()} Connected: no",
+            r"DEL[^\r\n]*\] " + TRANSPORT.format(dev_addr(host2)),
+        ],
+    )
+
+    # The other member keeps its transport
+    assert list_transports(initiator, (host1, host2)) == [transports[0], None]
+
+    initiator.send(f"connect {host2.bdaddr.upper()}\n")
+    expect_all(
+        initiator,
+        ["Connection successful", CONFIGURED + TRANSPORT.format(dev_addr(host2))],
+    )
+
+    # The member that came back is still part of the set
+    info(initiator, host2, [rf"\tSets.Key: /org/bluez/hci0/{SET_PATH}"])
+
+
 def discover_set(source_host, source, left_host, right_host):
     """
     Scan until both members of the set have been found.
-- 
2.56.1

