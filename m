Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269597;
	b=nbhmAylxZNpdL/0UI+mfeVsJqWBRgleKfIrtlk01kazPNO7Hj3g2h9AK2zz5Wb/14DuP
	 A2onNp2X3WJ8o9sw9ejvLsP9HpEp4bzeZrOOjwiwvrl24TRzDKrO3SUx1oaCe84amXgPB
	 9qI3zSVr0cRFnIBFv7VyUBNsktYX7tT32tUMzs7F6hPvgaaZ2sfAwX0fABTRPADFe1HTt
	 nQKB6BW8H6L/55UvmPpuBVUjjtqumFveT6CQpyrhxyL+A1pEPJj4RJfnbP0dUZ2+q+vwS
	 9I2GA37EUf6vE5mWHJ8yL/WdtCt6JM29vCWrCSv0qiewODJn2cy9pUarL1XcNRwgjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
	b=t0Io0Mx7cqN25NlO+SgTNKpJkK1m9DwK4eUrKZnUFHZKd30jXXfOOSV5XM3kSzfCRAaz
	 8eyztYcAT0XB2CjJJjjrBNTFSZvh2y0dLZTIZM6TTn+HNdJKSHOdXTLq4XoXVHoMpIrvg
	 v3S/k+qLgT4HnFNxGmE+sxp2yDnmvwDFK1aJ1pzMLr4l0gZzutiDWQAwQ0gB0MQ5MnMon
	 d7fkLCCjb7z0iKw+hkTvsd+YMcQfYOCCM0QOCNEZ3/N2j3QISnt52atQ562K6bFkcNqGA
	 ljYPAXCv5QnvFyPEx1cZPx1rS7YOvs2qyK7ISImpeDIk/odAl1yFG2kMqzStR1xLM9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cnwq1FU5;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBC1606A685
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBC1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cnwq1FU5
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f03f549e15so2249840e0c.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269594; x=1797874394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=Cnwq1FU5aDwXtyRKTIYfTLl+u4KU7dfrwa0uq2x4mMBxQ52njDYS/uvYaQmUx1ioVy
         ptAbPbpl4iTi1weuisy+ozY0xxGVAUPs7huT5CRjel9TccFouqRrQ1R6iu6hX7R48wDB
         owdqnkEm0XdPuUJjyJJyfpXBc9PYHsgd+hE/WFIzD+QBg4gEyEQVvT+jwew3ztXO2isq
         JFi4OuwJojqBuJHbLfLvIVgfjUzXc74aW+WZHS9sn90g64/F3Apc2tRfecK2W0ozJPrZ
         rByC2UwNWKSylIPUiOBzghljvtlMhflq0G5weIbZCKmubt8zVA0znTj1Znp472gxKmUn
         6QHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269594; x=1797874394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SNUf3ag/8GqkXjdf8Ylt1v982dcYgDxD7ts6nreUkwM=;
        b=C564CmnTZf6JGmITEKOoK+2gqfv+9tY7l9OpTt/3ooELrN1obhnPfxd0N9ZsxfkJus
         Pi41lfEae2gJpY/CyyLBLHWOF2DLVxxV98IdXnDGrZya+OG7XYJPpbd24f8B5mfrow9u
         fnVqugFBvDlxL+eK8+g3Pt+nQT3mhf6hD1c3M7vQcywrcBpujQ783BAcPKVrn0vHqW8/
         zG+z4zHJD/yi9pHoL5eiG+4+sBmW/6r9l/iYHtPUJU2Us4+2t6oFZqAtjEKiaV2h+nMZ
         D4C0B8/Z7HwKMZft9DqyeZx408uhpX7ZizIMp+lv9wORqNXpzJzUmNu/4FrNdJejSZIu
         O1Gg==
X-Gm-Message-State: AB4q+uFnUWZbzcSLAiM0Y6lpNtd63GyTRQ3ElHE7Wepa0lXb8+01rXAc
	m9eYeyUDjsU3co75QN4TfmjsZTK8C8rE+Zk17bKtcQfGPr99/lI4M6lVhFyUchnI
X-Gm-Gg: AZFdTZf/PMdap5eqqqP7ocH4pMT89OxcHYS64VqepFdp1kB9zlJpde+jMhwPYBUSTph
	hXyelpoZr88q/N3xGbgPVh6PlVcil3lBN9ikEOP3Amh/fFaAY+v6DTnkTlkUlm+7MGP3iOi5Qqe
	qOBXkMYFc2L6QcX5IOHRBVl5+Wv483k6qdXwbEr1y3jV6VgACE3kSUSsvtNroJ02IByXERqmjHi
	AzDjEFBpvNuWD6KGaJ8V9FLrBZijmDK4qO+3XAg6ClVrHpJ9f9d2BPm/QtQIQYhRvwFKV7FWZa+
	8+q735A4mX4iWs24LpCMkuR182hlvxaFDebgqZeRr5IC20own2hjHRCFC6oz2tORCiKGsiFZEek
	ZP16xsIOCHb2r5O182KUXLClLDyWqA2CqhUP0HfwucDDi8dnVTMFLmodAeVyJkojuOHSH6qp+Sz
	gcR9DZwNfsSP709w+zSoOgAMhivWCeIhl8iCvUFL1APhKexEKeOCo1puv8+cSLJX9cJGzqJrF/8
	Xm0ELSXmYH+aJ4vmpkAh1bbB89rYzPbvUCwOtc35SKREGzRif55hNqb/76xkGL3ID5QYQR1HIpO
	nyGu0YRCdJxzyUT7RDwsIV3LDa6G80qY7edX0TqJUqMiiuctSeyAycZXjZh7t9guqAnWjCp3ab+
	Fj4ZqaAzuDD2hNzzKNy2Wut5qFRZ7PX7hTWyUYn6SVpRt1mkAA0z2Tss=
X-Received: by 2002:a05:6122:288c:b0:5c7:fbb5:6ea0 with SMTP id 71dfb90a1353d-5f17eaa312bmr4307478e0c.4.1797269594233;
        Mon, 14 Dec 2026 09:33:14 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.13
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:13 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 11/39] test: functional: add BAP discovery and disconnection tests
Date: Mon, 14 Dec 2026 12:32:26 -0500
Message-ID: <20261214173255.1070867-12-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

