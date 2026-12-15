Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358550;
	b=zrQys9BS5khZdJOad/45CZYj5+eSKGMOKs06RQZvkWgaJMcXRL0VUrAb3mFXTixaxnKV
	 QOrrEuoWAWpmN0ZWIJpN/DIIjI3uq+ziL7CeF5iA6jIeoPzCkbRdTZ8LAbQOX+b2rNAeX
	 iIvf/xeUh/JHRI/Nyy1PKt/5T98S6LujG2hmYTUgvMXVA8uSg2mdy0MJcMIGAUygKKsW7
	 PtKU+/j5KgO1okFzBaM68jHiqyxvBmNmOp1TeNNyvPVNzkTQsXJxUPvgtoynITbdLT/Yw
	 YlrkUjkTFqiWtgAWvOCLZVSHCV1UD759T5quFiZSWCUk4i1xn4Rhy6AHcM2iPlBzyFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S9nj8PvRBncSP31rPTNcUqZecf46+sQ5cuZ4pC1cWvA=;
	b=L/D8gdpWVZXwCvd7y5uWcm2wioZSZ9IfachU0iWaSDgt1+DoVSuqSUyZJI6vjxCUWaCc
	 Z2CZOrnpx79uvjSJ0N8X+twJxeu8IqAFUiRUtI9lYpHJRtJWfZ0EHiaoN8Gfbij89H8OQ
	 noUrE/ovgDNdKkSJy0u87Ovbsr78nNyDuTCQjAzXgSiPBvH4x9Bei9pvW2cEFqaV3nNKw
	 aVRP5sqnifZ2Xey+5o4Rwm6q9Mihzg1BZIe7H3MmwXSn2Tb6Is1vgBtJj3qvX6uSSC4IX
	 oZzey+1kx4RSk/UGHkntbnDsLt4KNDsH9qVBWst3HwBu8uZzh4+Lp83LAlkJnhscleA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6nOAF8b;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EAC606A322
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48EAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q6nOAF8b
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so960576e0c.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358549; x=1797963349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S9nj8PvRBncSP31rPTNcUqZecf46+sQ5cuZ4pC1cWvA=;
        b=q6nOAF8b+EUDJOo+0GcpNvVDZwTlNI3db5HaDjX7Wxdo9fVxHUtRCVAvwjArMOOxHt
         4L0F88coD0SMvmrqJb0Odwdvnuf+WvQYHE2zy4dfDdNsIiNAtWiKLMr7LzS2A6ozqFEP
         tiypSib6dj5ZaTFcGgtNWQJHxKDrc7DGUvb9VrcXIaJ6JbqJ4csm2XWMOYtgd1meiMgR
         8Ehz0R1mh1oHbmn6Kawzb0I6b2i8fJH4MAgLPRkw3ZAb5ZHKHkcymb+BVJ1smEbcU3Yk
         b/6qfcVN6ThW7saLtOMOrWtLTg/yDKWXG7NrRQRJZhxQ8BMxqQ6llTVL28+rosA8TSvQ
         hoSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358549; x=1797963349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S9nj8PvRBncSP31rPTNcUqZecf46+sQ5cuZ4pC1cWvA=;
        b=DOa5zlttU0fhXl4BUSCo9HGmLvs6IJkkGN5NQfU6cRs7AHqxUVqRA7zO60k5sDzklY
         ouNETEabuzKMa/4PxoDFTd1H6lQOvdKSPdUPd+NUFiulfS+bH8vGwmaUcFgyrodGsHTW
         LSjCvOXiRIaq0DE/6rviyMq0iUxyrAaoNzVc3D4VP/lJojOmdBzF6q2DnYhWeizjy8uu
         7MFBSFb+3CBoS4kfWRlaJyAUdhYD96hF002A5fxz0AxcroGuaR2XQJDgOZR7uZdqpTWS
         JyTsBgcnYFZqCchpew8aaZ3jtlxnYytkBe0eEeRtWsswQMhrfGbwJCbITAwxPlJxWGGI
         34/g==
X-Gm-Message-State: AB4q+uErfJU9CiGS/jKK9+Dd2bA50PQKOo1YWgcXXKH91XHzIXW12ZnW
	4eEs7QIgFKY1dylwBowuRons+tAu08z9CrQw4j8QtBRwSfMMNcSKtNm6PhikN8SplG4=
X-Gm-Gg: AZFdTZdrz6S92fyZECIIy4L8+vKRggPqmSYpbwyam2N5OVYgPoGvDdVs95DsP87kqL1
	//Qxc7i34tR1AiaUcv8LbNH41qRUQ/41xCyw0z67TS1lO7zqVuTNaE2NUaxNkKufLueQLH7k+zu
	wg8wFkVihB9QGh7mv7KRKQOHtcv59Yb7znu7lp2mQnxUagAvlDecppP58+fm98omoKKgzbGs3fj
	uG0IXA2l08OYuAN5Cc9VvtAGNNW7P3QhclkbfgX7YU0Oa3ewsXP6QuwoKjxSziv3DY7X0I1ZU/e
	ICzt2PPOlY3qSUA5ZjrTxw6JZ5f6JyB2IrEX2hzgWWZ/sx4C+Wvl0GLhW4sB/+6jYEVWe7lh7nS
	YFPFFyBELzopBLwgyC6FGokFt/s96il0TxAnoz0ko9Y0Fesqh8jGSo3Ld6a0/hjAA+ua8s0YtG1
	uXxrBV9D300Cl8HU9dxlqq3JgB68FzcPX1Dyq92u0yZeyGzBMATlO0nSiHv04UqEmZy13w5vUvZ
	nfK7wXbJNTLIHQSqkD6K4MNy+qvB3WpXDwudm+NA2FU1WN2dwO749RRyjMdU1K0GPIovALbR2Lt
	9nE3A7CE+WKHUgkBrOcNR0fq+P16tjdrI6778uRTkMVLnmyI6ZCjIxcYVLxlWpIyhpXi7zR4osK
	z6d4+/y3Zd11R/tECURaOAvYE9y2fWNd5ubbaPJWEKa864QJAEjAGVUEUIljQg1l00OKTPLJyBD
	ecsw==
X-Received: by 2002:ac5:cacd:0:b0:5f0:2b92:8ae5 with SMTP id 71dfb90a1353d-5f1a146eb24mr735859e0c.19.1797358549082;
        Tue, 15 Dec 2026 10:15:49 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.48
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:48 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 11/13] test: functional: add power cycling with BAP sets
Date: Tue, 15 Dec 2026 13:15:23 -0500
Message-ID: <20261215181525.1730655-12-luiz.dentz@gmail.com>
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

Check that both members reconnect and the initiator can reacquire the
streams with the same QoS and channel assignments. Cover stereo music
at 24 and 48 kHz and a 32 kHz SMONO call.

Assisted-by: OpenCode:gpt-6.3-astra
---
 client/scripts/bap-source-lc3.bt |   5 ++
 test/functional/test_bap.py      | 100 ++++++++++++++++++++++++++++---
 2 files changed, 98 insertions(+), 7 deletions(-)

diff --git a/client/scripts/bap-source-lc3.bt b/client/scripts/bap-source-lc3.bt
index 8bd03044af6c..cf45f628af3b 100644
--- a/client/scripts/bap-source-lc3.bt
+++ b/client/scripts/bap-source-lc3.bt
@@ -26,6 +26,11 @@ a
 # endpoint.config /org/bluez/hci0/dev_xx_xx_xx_xx_xx_xx/pac_sink0 \
 #	/local/endpoint/ep0 16_2_1
 #
+# For automatic configuration of both members of a coordinated set,
+# select a preset before pairing, e.g. one of:
+# endpoint.presets /local/endpoint/ep0 48_3_2
+# endpoint.presets /local/endpoint/ep0 24_2_2
+#
 # A stream is created per audio location, each with its own CIS in the
 # same CIG, and all of the transports have to be acquired, as the CIS
 # are only created once every CIS of the CIG is ready:
diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index e24be0f17173..76d4d4192f60 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1952,8 +1952,15 @@ smono_set_host_config = host_config(
 )
 
 
-@smono_set_host_config
-def test_bap_unicast_smono_8ii(hosts, smono_preset):
+def check_smono_set(left, right, preset):
+    members = [
+        (left, acceptor_transports(left, 2)),
+        (right, acceptor_transports(right, 1)),
+    ]
+    check_smono(members, preset)
+
+
+def stream_smono_set(hosts, smono_preset):
     host0, host1, host2 = hosts
 
     initiator = start_smono_initiator(host0, smono_preset)
@@ -1973,12 +1980,14 @@ def test_bap_unicast_smono_8ii(hosts, smono_preset):
     )
     transports = [m[0].decode("utf-8") for m in groups[3:]]
 
-    check_smono(
-        [(left, acceptor_transports(left, 2)), (right, acceptor_transports(right, 1))],
-        smono_preset,
-    )
-
+    check_smono_set(left, right, smono_preset)
     acquire_all(initiator, transports, cis=2)
+    return initiator, left, right, transports
+
+
+@smono_set_host_config
+def test_bap_unicast_smono_8ii(hosts, smono_preset):
+    stream_smono_set(hosts, smono_preset)
 
 
 #
@@ -2097,6 +2106,83 @@ def test_bap_unicast_power_cycle(unicast_hosts):
     acquire_all(initiator, transports, cis=2)
 
 
+SET_PRESETS = {"48_3_2": (7500, 90, 75), "24_2_2": (10000, 60, 95)}
+
+
+def acquire_set(initiator, paths, preset):
+    """Check the channels and negotiated QoS of an AC 6(ii) set."""
+    interval, sdu, latency = SET_PRESETS[preset]
+    expected = {
+        "QoS.Interval": interval,
+        "QoS.SDU": sdu,
+        "QoS.Latency": latency,
+        "QoS.Retransmissions": 13,
+    }
+
+    left, right = [show_transport(initiator, path) for path in paths]
+    assert left["QoS.CIG"] == right["QoS.CIG"]
+    assert left["QoS.CIS"] != right["QoS.CIS"]
+    for channel, props in enumerate((left, right), 1):
+        assert location(props) == channel, props
+        assert qos_values(props, expected) == expected, props
+
+    acquire_all(initiator, paths, cis=2)
+
+
+def stream_set(host0, host1, host2, preset):
+    initiator, left, right = start_set(host0, host1, host2)
+    initiator.send(f"endpoint.presets /local/endpoint/ep0 {preset}\n")
+    groups = pair_set(host0, host1, host2, initiator, left, right)
+    paths = [m[0].decode("utf-8") for m in groups[3:5]]
+    acquire_set(initiator, paths, preset)
+    return initiator, left, right, paths
+
+
+def cycle_set(hosts, initiator, left, right, paths):
+    """Return the reconfigured transports in the original channel order."""
+    host0, host1, host2 = hosts
+
+    initiator.send("power off\n")
+    expect_all(
+        initiator,
+        [f"Controller {host0.bdaddr.upper()} Powered: no"]
+        + [rf"DEL[^\r\n]*\] Transport {path}" for path in paths],
+    )
+    for member in (left, right):
+        expect_all(member, [f"Device {host0.bdaddr.upper()} Connected: no"])
+
+    # Both members reconnect without another pair or connect command.
+    members = (host1, host2)
+    patterns = [CONFIGURED + TRANSPORT.format(dev_addr(h)) for h in members]
+    if any("/pac_source" in path for path in paths):
+        patterns.append(CONFIGURED + SOURCE_TRANSPORT.format(dev_addr(host1)))
+
+    initiator.send("power on\n")
+    groups = expect_all(
+        initiator,
+        [f"Controller {host0.bdaddr.upper()} Powered: yes"]
+        + [f"Device {h.bdaddr.upper()} Connected: yes" for h in members]
+        + patterns,
+    )
+    return [m[0].decode("utf-8") for m in groups[3:]]
+
+
+@set_host_config
+@pytest.mark.parametrize("preset", list(SET_PRESETS))
+def test_bap_unicast_set_power_cycle(hosts, preset):
+    initiator, left, right, paths = stream_set(*hosts, preset)
+    paths = cycle_set(hosts, initiator, left, right, paths)
+    acquire_set(initiator, paths, preset)
+
+
+@smono_set_host_config
+def test_bap_unicast_smono_power_cycle(hosts):
+    initiator, left, right, paths = stream_smono_set(hosts, "32_1_1")
+    paths = cycle_set(hosts, initiator, left, right, paths)
+    check_smono_set(left, right, "32_1_1")
+    acquire_all(initiator, paths, cis=2)
+
+
 def broadcast_restart(hosts, restart_bluetoothd, source_script, num_bis):
     """
     Each sink syncs to the first BIS of the broadcast, then the stack of
-- 
2.56.1

