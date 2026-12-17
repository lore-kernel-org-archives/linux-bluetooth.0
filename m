Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531649;
	b=jlt21c8FSHJhCwiVeLxfnbjQw82VmzVAHde/OFklXn86f3fmWz9fS+leSc/abcT6oPzC
	 2Z1gNI+QY1rJZf8o2WR85VRmLNO6aqr0xL/+YBCqGBse0C9w5UW5ejoveSUIJpGi5MmHI
	 t0JlRDDysMnmmbk4LIFnr5uvwyYEUnHn+6Hb8RlKHxpEYPJZ6nTsUd/+Cz4kw+zgjRZyB
	 leTtH19yeksbb2xPLssps0c4BcVrRX1XBF9GumnGjzEvaIKrttXVTxXG8tVjegz306siD
	 tBscG3/ErXzDUxp8p9LAtsrW2CIv5g4F2NyCQ3/Yw8OXlZWuZhU0ej/1wv2BSMD1g1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kDGanGdeS7LLRbRL9E6c8mvhdLtIjNV4NGEzIGS6NiM=;
	b=Ii6jwQe61QsMdq4u3jvQyb5Ndoq2uiwkHmv5WTqOk1rK6u+M7usDepI05wZGdr3f9gtt
	 O0uq2wdfSAzA9tlcjtum3DkaAkMChp5//NpreRjISN8WlEKaLLMvD8/V4poeH/rOedqEd
	 n6FoD2R6DHlin/kS0+PI0TU3ZTfGKyGIRkiyO0WClntUJvCFXFScBTPxO69gAsiJHlMwC
	 CE0GiCl1ZB0LWpH0U6dXPmepxo5MJpgY0U1pglWPSp7wSa8XCZjR4vEtraRbkaaTZKYDz
	 Sek1ICqgDjMkEPBYMW9UX77bsm/FK1kdPuWh5Q887Iimu5rtdLPaUtV1xTgqH1HuaGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cyp+Xk+q;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A19E606A32E
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A19E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cyp+Xk+q
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f031bfe1c6so597976e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531648; x=1798136448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kDGanGdeS7LLRbRL9E6c8mvhdLtIjNV4NGEzIGS6NiM=;
        b=Cyp+Xk+qhSbwJsf2sp9MX8ZCM3tWudSs1wz3FuUPQ9PKXnbH1TwczkakMiy7OeUChJ
         8ezZwXDorKF0TUUyZ8OONspwDcWv8nr+Ni5rK6IJwybrr/hCxpr7xRrnJbTQuLqTXxUe
         Gq6IKkPWc9KKh6V1ovfxrWubRAttvg9OpAxg0OV+wF4aL8aLyQ9Y61WouLwzRLpD3ByJ
         elTGpYA0bWxjdhsC15yc3Z3eH13BIt5FcO+vf+XbiKK++9E9zMR2VI/2ispfhf5ka6/q
         m0DNLi+nhRKtC2m9Dl4bbIkWmlx27vnB9/LWWlvdCcXKbG+tKuSU7Ypqfp7gmysnEvuI
         jMbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531648; x=1798136448;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kDGanGdeS7LLRbRL9E6c8mvhdLtIjNV4NGEzIGS6NiM=;
        b=qAaPCzEvvLvxy9PGeAGcaZ7IiH1MLuvVgJSrt7iCLV8C6LZDuXt+JdJkeoC88PUH9N
         8Hkmjkfa+TRqmlMvah1a1qIY+VaLIe2ZpXX4Za/TuIL5LjS0TQ8mbYMaRAxm+SdhZzAp
         aLjerSRrJib3WpI8tEDf5XRoXuks1FXMnJr3zbjYzzGu0nklW30xpEMhVoP8OjsNrMgR
         wpao572xV/R0Z3JKEDyhZGOlUpUqYWWRkMTlB+SuSwhNTscEG2Xl7R8FNw0M03SrjlJr
         83DlKbxslF4Zn0L1yWD0pk0TedWs3fuofZEXDDOQdPsClAmUOrYGV56QBox2KB0e0Zsv
         toIg==
X-Gm-Message-State: AB4q+uEKVYNad9Y5Gy34toGHwLGQ/wfQvCkH7C4eRugqlZ6E6aJ6vPgd
	/EVuOZgVRJjz7FVhomQ1SfVcjYSXeJRFyBCLbyFfewDtxbDzHBE9Vx+f+bdojMI14fI=
X-Gm-Gg: AZFdTZcFQcoKWoBOKkctqhDXLHWC2AcKICbJWFASzKjR3zmjb4D8PlIBwFrdHolFNP4
	e34xyQf7GAi8smrOP6J8+NbieIUcturJ4BIHlhzcjucS+/yktpE4oIDMfl816l5lF/2quxw+0Fh
	a8KtbFnvHe/HJIwM7lfqnQsnnb+1Y2ay5sOKP59RYkFneNZgtsA51GAj49e8ezTz3Tw/BtCaSBB
	lcy/QbhdEynzZxf3JXHiZH/MjlJUpET2Bw3gKOOmXpUQCTatuIDXtrdZ1/bNyH9hSO8IJKpvEds
	/wNZb07/sF3PcPUc14Cqv0UsW2YQQyoEIySExVClGgmksbztwFruRcd0P6jnXdvxaGq9NdtpFfW
	/NgpRC2UqsTsSBAlxpSkZSHpNZPouGfiNACPC1E7GpqmpFtbYtUX7I+lwkppzyfxJzjls8rDVs0
	fL7Jhkrk571UKOQM2V6jQgipx7TjjebWPEWT1cTgg9nhp4cVV+oGTjAaDduAj5rz+wfR/cqdTTC
	7DG+AQTmpxyLmQhqLhL8gkb2YF6PJVs4YCvU6yMofoYxc+aqd5+6H28ezFCQ1SsR4OSSc7lCALL
	LLiKaWeM+JA4is8r0ngfLVOHCw/eaV4iaO+lbQ28LKn01y9s/SrThAlpqgm4jJh2SaTuSl05NLf
	cWjlV+2Lshq5gbArRQzCS5BFs+kAPp2jgTBy8YnAWUesS68XvJo7cTM9RFuh7ovsPxfF/inkmMi
	ouUw==
X-Received: by 2002:a05:6122:4d13:b0:5f0:4edf:9e9a with SMTP id 71dfb90a1353d-5f1bfb5c70fmr1735810e0c.16.1797531648307;
        Thu, 17 Dec 2026 10:20:48 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.47
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:47 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 09/10] test: functional: add concurrent broadcast receiver sets
Date: Thu, 17 Dec 2026 13:20:32 -0500
Message-ID: <20261217182033.965384-10-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182033.965384-1-luiz.dentz@gmail.com>
References: <20261217182033.965384-1-luiz.dentz@gmail.com>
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

Check that headbands acquire both BIS and each earbud acquires
only its own channel at 48_4_2. Repeat after a source restart,
then power down one set and check that the other stays active.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_bap.py | 81 +++++++++++++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 058b9713f7ef..e07c98a9a6b7 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -2300,6 +2300,87 @@ def test_bap_broadcast_restart_two_sinks(hosts, restart_bluetoothd):
     broadcast_restart(hosts, restart_bluetoothd, "broadcast-source.bt", 1)
 
 
+HEADBAND = [("broadcast-sink.bt", (1, 2))]
+EARBUDS = [("broadcast-sink-left.bt", (1,)), ("broadcast-sink-right.bt", (2,))]
+
+
+def select_channels(sink, channels):
+    patterns = [CONFIGURED + BIS_TRANSPORT.format(bis) for bis in channels]
+    paths = [m[0].decode("utf-8") for m in expect_all(sink, patterns)]
+    sink.send(f"transport.select {' '.join(paths)}\n")
+    sink.expect(r"Enter bcode\[value/no\]:")
+    sink.send(f"{BCAST_CODE}\n")
+    acquired = r"Acquire successful: fd \d+ MTU 120:0\b"
+    active = [f"Transport {p} State: active" for p in paths]
+    expect_all(sink, [acquired] * len(paths) + active)
+    return paths
+
+
+def check_channels(sink, channels, paths):
+    assert sorted(all_transport_paths(sink)) == sorted(paths)
+    for channel, path in zip(channels, paths):
+        props = show_transport(sink, path)
+        assert props["State"] == "active", props
+        assert location(props) == channel, props
+        assert qos_values(props, BCAST_48_4_2_QOS) == BCAST_48_4_2_QOS, props
+
+
+def broadcast_sets(hosts, restart_bluetoothd, first, second):
+    host0, *peers = hosts
+    receivers = first + second
+
+    def broadcast():
+        source = start_bluetoothctl(host0, "broadcast-source-ac13.bt")
+        expect_all(source, [ACQUIRED, ACQUIRED])
+        for fd in (0, 1):
+            props = show_transport(source, f"/org/bluez/hci0/pac_bcast0/fd{fd}")
+            expected = BCAST_48_4_2_SOURCE_QOS
+            assert qos_values(props, expected) == expected, props
+        return source
+
+    def sync():
+        streams = [(s, c, select_channels(s, c)) for s, c in sinks]
+        # Check every receiver once the last one has joined the BIG.
+        for stream in streams:
+            check_channels(*stream)
+        return streams
+
+    source = broadcast()
+    sinks = [
+        (start_bluetoothctl(host, name), channels)
+        for host, (name, channels) in zip(peers, receivers, strict=True)
+    ]
+    streams = sync()
+    restart_bluetoothd(host0)
+    for sink, _, paths in streams:
+        expect_all(sink, [rf"DEL[^\r\n]*\] Transport {p}" for p in paths])
+    source.close()
+    source = broadcast()
+    streams = sync()
+
+    # Powering down the first set must not interrupt the other set.
+    for sink, _, paths in streams[: len(first)]:
+        sink.send("power off\n")
+        expect_all(sink, [rf"DEL[^\r\n]*\] Transport {p}" for p in paths])
+    for stream in streams[len(first) :]:
+        check_channels(*stream)
+
+
+@earbuds_host_config
+def test_bap_broadcast_two_headbands(hosts, restart_bluetoothd):
+    broadcast_sets(hosts, restart_bluetoothd, HEADBAND, HEADBAND)
+
+
+@host_config(*[[Bluetoothd(conf=BAP_CONF), Pexpect()] for _ in range(4)])
+def test_bap_broadcast_headband_earbuds(hosts, restart_bluetoothd):
+    broadcast_sets(hosts, restart_bluetoothd, HEADBAND, EARBUDS)
+
+
+@host_config(*[[Bluetoothd(conf=BAP_CONF), Pexpect()] for _ in range(5)])
+def test_bap_broadcast_two_earbud_pairs(hosts, restart_bluetoothd):
+    broadcast_sets(hosts, restart_bluetoothd, EARBUDS, EARBUDS)
+
+
 # The initiator also uses BR/EDR, e.g. a phone or computer streaming to
 # earbuds while discovering or being discovered by other devices
 DUAL_BAP_CONF = BAP_CONF.replace("ControllerMode = le\n", "")
-- 
2.56.1

