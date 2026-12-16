Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436473;
	b=FASkoJmy1HDsvh/Q/lo+3edp8WSG8f6daVoMgBiyozkUuxcQ9pD4Qf63NCKGK/q18rc8
	 Ij6RR6GUna+U26fBn8KvcYmdc6RRpiO0/1aQz4EzP6CZ+4t57Qcup9x/p7Z2Y358EBsS0
	 V7UFVfkhnXiyVEYEGwGZWPpT9lvdT1oHbdfeE73qTYRNiT/TuHi6GjFspjxbThhxYxZmC
	 WXkb2Uoo+YWjopuiTE9XAsTWcO4S/OiCTyL8dJR5BXXxrR6WoDHMhKKDFHydgQVI5MXkS
	 i2lDGLA8kJs2T9TiFpZg4rg/3vyHzvxcn7RrFuJ8iJ6Ph3ov5rWz82hkCZQrrzMGIXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pykXwKQ5t/JvHxnc0l720mKoCmSH0UhrTAXb92XHglo=;
	b=DCc8v1elx6Up3ua0vVixzXYp5rIbiQbTyaQzAa+YWU825tEsgguy+QSnWaQ0paSaD7bd
	 1oMk1t/JSfAXEd3jw2h2srVNhC7ObSyoz0fHhkA2I8VxNAWIptCn8ixcOh6aCcZiELDHp
	 avXS+qPqmphkp+yhRsRJnr4+Gm3tS7YdJmgkrC3tAQqmPnTsEB1JrV7cmdYsF33Da03vW
	 o3jOpPz+AOxkcWk2RaF1qLqAc1rZNdv48c+R+RteogM5d8jQTEKM9s5i6KSPka3shKHw9
	 yuW6ApYjP+BYops/qekok7BNF257Fghp3dcdQ8vnyrOxZ7ij6EOVTNL5Xqy+jWO3vKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPsyXD3N;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D96D606A336
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D96D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gPsyXD3N
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7db2122e74dso1208321137.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436472; x=1798041272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pykXwKQ5t/JvHxnc0l720mKoCmSH0UhrTAXb92XHglo=;
        b=gPsyXD3NMxBvpOGZmFXloR96x0qUVC0n1gFRH/FUFx8kwjKzHH0TOhdjQ0PfLh6flJ
         AnnFKJ0PHox/mn8O1SVtaJURzZWGxCTHho9BW6SEvJuxvmsPMNpR8zrGu6pYeWHi6DR/
         epq3/KfQOZ7W3OAc2wy6batoRWtdC1tcSAUeh5PLu2npmtu0yhQZF6pOFiO52xxZrf3G
         6qt7+68r2fVRDPGyEvzInRF0hVxRFVHh4Ji+lP7fp8+GcO63iHSxBPZt2WGvKd0RbT7V
         cHb0jJJfd4VTAq1mo0QXCcMn4TmBxsc6iNMCOCIT5zancTZEatlfNkoCTkLsLRfmg8yU
         mhjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436472; x=1798041272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pykXwKQ5t/JvHxnc0l720mKoCmSH0UhrTAXb92XHglo=;
        b=KrOK7XpHkT+Q6wcXirkAbgIREKUrudl0cS1yLytXS/BNSIVMyfjR76Qmk9Tgot2v2n
         7cw87kmjTL8VokiAVt0Wwy/QOzr7EylTcQ0+wbF0s531Dd1On4KQSTaGz0vcfjH8Mc27
         mnzaalo3hnOiTDhBGSKoPPDpXhAKP+mw4QcMsVQobRQErcckZYoL+cT38zw31gufoTLN
         1X5fzpqdEbfU+gg6ZZYrHxadCsFpf5bRLApWwZZzeEINC3d/H+gy9QvYbszkvsvadbSK
         zwJB04N9dzOToP7iLaZxr913O93OcB1iNm/vaC1BcTt4594/6a1bE1joSri0ey/d9Y8s
         Ybhg==
X-Gm-Message-State: AB4q+uF8OP6P/Qwmg/R3fAOXEWudP8XtoKtyqBqE8MGqdy0RBWnbpWgL
	hVZchAwcpl9WICisASdvmKHJekPWvGk1DjWdzq08P4YWx7K28MdFDuGN4hjieSrN
X-Gm-Gg: AZFdTZczDic7yHf6CuTzjDJMWoB2IprsTeuM+wtxh1GXUZYzuwPpiHWVQBd3Eejrtgb
	MViiSpJp+GuUue9SishxNNoWY841B9wF31aa4DHXOhQ6qk/Ul61YbNoj7sTgWorU6kaF/9TdDgG
	croMn4N7kRYbB0gzqnuk9GQEUnrfouaGLARpJLRv13aU4IqtJIf8O3uR9jTiTcIfuTgqpgwIvt9
	GPX+XuB2xn2DxxW7kpDlYmwXNqqOnQWN7hME7L7QNZZr47grRXUAdMhbZ7mnDoMYH0XtpfDn0XP
	pUZW1b+4JBOwHf84OksgIxaq7uAE3wy3eKUB2/2t8xEWEJGz20I+CR+UZpt25SCRL5rgjB2IpXT
	Ee+esX7drGRXVPVU4GQNVR5Zt6mOb8EvGCl1zsnnJKmXlicQsRVrZSzPhsYuygRsP/f4ZxnpQNb
	2ol6Tpr22nR9LAxviPSlwMHQE5caMI5a5i7y0v7f8cXtjmNSBB78dWC+g9qHO0eocrWs1eI8Zwe
	sFN98ai/SmTkUGIaVL9qvVPZ0bNYIlscPCxV+bvwIh6MIRirSPVQ/KOsUN3lUP5Ocrp1eLz1sLp
	OJQMO2HqEyMJZYZ/buuRtroikWutu8oDqJ2h9n8e424UwGXOdwF24zx6Ms+fiVZSOy6kB8fMyzj
	PXLVf+/a6Mq7yDEt7jVRkAvSYhivceVMkOACobksjzzNwiQayvAuGXFLiZtXu4/9BviiCu3Oglv
	pI
X-Received: by 2002:a05:6102:a1c3:20b0:7d2:7654:86ac with SMTP id ada2fe7eead31-7dbcfe6951amr1317023137.4.1797436471634;
        Wed, 16 Dec 2026 07:54:31 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.30
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:31 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 10/15] test: functional: add duplex and SMONO voice preset checks
Date: Wed, 16 Dec 2026 10:54:08 -0500
Message-ID: <20261216155413.91596-11-luiz.dentz@gmail.com>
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

Check the QoS of both directions on the shared CIS at 16 and 32 kHz.
Exercise 32_1_1 with one or two SMONO acceptors and check the SDU
interval and size on all three transports.

Assisted-by: OpenCode:gpt-6.3-astra
---
 client/scripts/bap-duplex-lc3.bt |  4 ++
 test/functional/test_bap.py      | 66 +++++++++++++++++++++++++++-----
 2 files changed, 61 insertions(+), 9 deletions(-)

diff --git a/client/scripts/bap-duplex-lc3.bt b/client/scripts/bap-duplex-lc3.bt
index af82658b5df3..6080cb75a685 100644
--- a/client/scripts/bap-duplex-lc3.bt
+++ b/client/scripts/bap-duplex-lc3.bt
@@ -5,6 +5,10 @@ power on
 # Left only, e.g. a headset with a microphone in a voice call. Run on
 # both sides: the device that pairs is the initiator.
 #
+# To select the 7.5 ms voice preset, run on the initiator before pairing:
+# endpoint.presets /local/endpoint/ep0 32_1_1
+# endpoint.presets /local/endpoint/ep1 32_1_1
+#
 endpoint.register 00002bc9-0000-1000-8000-00805f9b34fb 0x06
 # Auto Accept: accept the configuration chosen by the peer
 y
diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index a886c25b7ee9..5e40e70f1102 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -726,7 +726,7 @@ def show_state(ctl, path):
 
 
 @pytest.fixture
-def duplex_hosts(hosts):
+def duplex_hosts(hosts, request):
     """
     Initiator (host0) and acceptor (host1) each with a local PAC Sink and
     PAC Source endpoint for a single location, paired over LE, with a
@@ -742,6 +742,9 @@ def duplex_hosts(hosts):
     initiator = start_bluetoothctl(host0, "bap-duplex-lc3.bt")
     acceptor = start_bluetoothctl(host1, "bap-duplex-lc3.bt")
 
+    if hasattr(request, "param"):
+        set_duplex_preset(initiator, request.param)
+
     pair_le(host0, initiator, host1, acceptor)
 
     # bluetoothctl only acquires a transport its local endpoint was
@@ -774,6 +777,45 @@ def duplex_hosts(hosts):
     yield initiator, acceptor, to_sink, from_source, sink, source
 
 
+def set_duplex_preset(initiator, preset):
+    initiator.expect(
+        "Endpoint /local/endpoint/ep1 registered",
+        timeout=REPLY_TIMEOUT,
+    )
+    for ep in ("ep0", "ep1"):
+        initiator.send(f"endpoint.presets /local/endpoint/{ep} {preset}\n")
+
+
+@duplex_host_config
+@pytest.mark.parametrize(
+    "duplex_hosts, interval, sdu, latency",
+    [("16_2_1", 10000, 40, 10), ("32_1_1", 7500, 60, 8)],
+    indirect=["duplex_hosts"],
+    ids=["16_2_1", "32_1_1"],
+)
+def test_bap_unicast_duplex_preset(duplex_hosts, interval, sdu, latency):
+    initiator, acceptor, to_sink, from_source, sink, source = duplex_hosts
+    expected = {
+        "QoS.Interval": interval,
+        "QoS.SDU": sdu,
+        "QoS.Latency": latency,
+        "QoS.Retransmissions": 2,
+    }
+    peers = ((initiator, (to_sink, from_source)), (acceptor, (sink, source)))
+    for ctl, paths in peers:
+        output, mic = [show_transport(ctl, path) for path in paths]
+        assert output["QoS.CIG"] == mic["QoS.CIG"]
+        assert output["QoS.CIS"] == mic["QoS.CIS"]
+        for props in (output, mic):
+            assert qos_values(props, expected) == expected, props
+
+    # The two directions are linked. Acquiring one starts both.
+    initiator.send(f"transport.acquire {to_sink}\n")
+    for ctl, paths in peers:
+        active = [f"Transport {p} State: active" for p in paths]
+        expect_all(ctl, [ACQUIRED] + active)
+
+
 def desync(initiator, to_sink, from_source):
     """Desynchronizing a transport desynchronizes its links as well."""
     initiator.send(f"transport.desync {to_sink} on\n")
@@ -1774,11 +1816,18 @@ def test_bass_past_earbuds_transport_acquire(hosts):
 # initiator and mono voice from the acceptor at the same time
 #
 
-# QoS presets of the SMONO tests, with the SDU size each of them uses
-SMONO_PRESETS = {"16_2_1": "40", "32_2_1": "80"}
+# Expected SDU interval (us) and SDU size (octets) for each LC3 preset
+SMONO_PRESETS = {
+    "16_2_1": (10000, 40),
+    "32_2_1": (10000, 80),
+    "32_1_1": (7500, 60),
+}
 
 
-@pytest.fixture(params=list(SMONO_PRESETS), ids=["16khz", "32khz"])
+@pytest.fixture(
+    params=list(SMONO_PRESETS),
+    ids=["16khz", "32khz", "32khz-7.5ms"],
+)
 def smono_preset(request):
     return request.param
 
@@ -1789,10 +1838,7 @@ def start_smono_initiator(host, preset):
     endpoint (ep1), both configured with the given preset.
     """
     initiator = start_bluetoothctl(host, "bap-smono-initiator.bt")
-    initiator.expect("Endpoint /local/endpoint/ep1 registered", timeout=REPLY_TIMEOUT)
-
-    for ep in ("ep0", "ep1"):
-        initiator.send(f"endpoint.presets /local/endpoint/{ep} {preset}\n")
+    set_duplex_preset(initiator, preset)
 
     return initiator
 
@@ -1805,12 +1851,14 @@ def check_smono(acceptors, preset):
 
     Return the CIS each stream uses, keyed by (UUID, location).
     """
+    interval, sdu = SMONO_PRESETS[preset]
+    expected = {"QoS.Interval": interval, "QoS.SDU": sdu}
     streams = {}
 
     for ctl, paths in acceptors:
         for path in paths:
             props = show_transport(ctl, path)
-            assert props["QoS.SDU"].endswith(f"({SMONO_PRESETS[preset]})"), props
+            assert qos_values(props, expected) == expected, props
             uuid = PAC_SINK_UUID if PAC_SINK_UUID in props["UUID"] else PAC_SOURCE_UUID
             streams[(uuid, location(props))] = (ctl, props["QoS.CIS"])
 
-- 
2.56.1

