Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358547;
	b=XyPqULzBkaABIxdsugr0Eqc74ndLRBYSwxRuprqdUfZOTajQaoWr3H9VsJkInqlSJqLi
	 Ba9QiwO16FwCHuKrUQjxUpKJf0ErgnQzBdCcEAlFJT7GiWgC6qa+8aQ+Qk+RANuLr7RUv
	 Qsl/K0DBODMjnNufxeT4SKMeWhEuM/rlc8Zp8aOAi5RHKC6FNlZWzfU6gwW2Zn/7iBMJH
	 TsLivDeCCG3CKM/pfMtZL7tNt0x5lr3xwGGJ0AU1vpoqDf1L7TstWFBFPG97GZkR12hP0
	 3uZkBcUAO43bRVOGSQAc9HNpjzHUOdXDR/8Q4v1oShtusj8S2T66EObQ3JcbZ6MZajA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nML/ViC/WnBFYRrkFHSgeu20hXo9gF9UPWaKXUSQNto=;
	b=chib4dxTpeMqUotyWTR++Up8sdJAKd/PBjYvva/T0x6/xvMv4jLHH4OvCAb2foqoXDGs
	 FUZZbLfrc5tNqjXDKTf86HFpYihrztl6Zw5hzZ8FD5KbE5w+NIctbrrIsU+6T7kcU0BS3
	 kZVwuEw/OMreuMGc0gsf9BYaubvPxTwMJYpYBrcusWN10kJ4vyV/Icm4u0PCczpUCsN56
	 Ge2t2i68eI14ZKqm5IVZFd2hx+Uf8C6BTddkn0oStjExVJTIMB5phLphsKfTDAHQAHAFI
	 CLsPTY6QBJfpGIDko6qmbSOfPR/t2yjTd/qraMJPvWnFD5OsqQVk3s3b1T27t6v/a/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="E/ZoXVDz";
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CC3606A322
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CC3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E/ZoXVDz
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso638142e0c.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358546; x=1797963346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nML/ViC/WnBFYRrkFHSgeu20hXo9gF9UPWaKXUSQNto=;
        b=E/ZoXVDzHH+V6qsghZ96uz2dSx61N5C7hSR3SLqz/cMZa0V8/bylFVAF1CvDYYRCnn
         uxRMQ2kXDqCccZArV7aA2ADJytQiyuiUVLd8MRtyA4AoswJ3XX7yMYpuTa7/yCLOHZ8W
         rTLz1zXnvEBfVugutLsGmE26hZsB3hzJXBgKiMYcpbL7q4DoEyPKjgGaucf0Ej6w1T/x
         D6YbH6N/HLiQxq6EGSgNhwNz9Fm0oYoF2EVJOCLY1Wvue2bRlIcxvfrKpf+P7XVOu4Ya
         FkYlmT/v5GuCe4KdPr4Z1ICR5EOiJUDsxqUvEtMFyZ9IZp+0Wlregu4wAtlOx1wuTcJ1
         aiZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358546; x=1797963346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nML/ViC/WnBFYRrkFHSgeu20hXo9gF9UPWaKXUSQNto=;
        b=xiI67HUgwr1RVy7Q9MBZzxYNEv31wvpFv2uTDBAd4idP8UfTj4F1WEk/Q2EbfpusR1
         MWTi4BgvlV+FyhyA5lztbJImzwU5h72qvrzLRredeGEhMb6gUAvjPNEM/txjBTYLdQQL
         WXYC6KX+LknNDYy3yoegc4qYL5Bx6n9998sNEOnF0VVLORzHIDS406l7cBINWsLGkkjC
         XhKOX0Ku3b6prb+iCGzkW+uXsuEDruxg6EpxxaBTTGrjKyyVXoah/AFZmnlstCsprwW6
         mocQLRW52HoeR6ybUZKY62SB6N6xNQ1Kfz9X3dsb5D2avyEd6K4YpnVl0PIIezSnAZGM
         JMEg==
X-Gm-Message-State: AB4q+uFE+6QpB8BkkaAZYjVJxJDw4D3WaOb/Qpv2wa0yehwEfv2BC7CO
	MFxel7yq4BJx9kGi81s0dWTKZbr1mU1ymUeNvwYxZOvdQeZVyqYrNpHLtpos7ivR97k=
X-Gm-Gg: AZFdTZdWDys+BP1NE9hbH3zV8cSe7hUwG1r2aA8kXq/egr5ypMv5N2dCLM36UcpVRib
	0w4Ia3LjamlgawgOhcbKmgHUcFIptonkADLGr0sJ4p7ViGqHHjs/jkjMPXbXQ45p/xol0uCuhnx
	fH13xMhUJG2zLkF9MX8k/B91MrTNdvaWNfta0oZxF+3Pwm37+ACUDlxakD2tTzxrpQX/AA0sXjO
	2h5IsPjxz1hdrkHB4RLkUuqQ+xTVFuoGLcKhs5moRLkQvmM5QbbFsb6YDgie/OJTAzZFSutj1vJ
	o5a75KUukqfQ+/nsH0Xxch97fwSO+psOugGTk0u2CZ7veDvnyyX52vzjjAQ5Rn4+L1y+GU8YFpt
	+Ch3XHtcmnQStxLIa8vdI+Jrse7ucItORh0ef9TvymIwB+R7QHHyKzVtgw89bEg5w5YkzNWUwcX
	GI5hSuiV3GaBFFarOhPWT8Scir5WZhKLG2LDate5GrOtREiEysUqg2gUhT04pxeXVgNc81TKH3V
	9LbjBRgEDJH/rv/MohTUcEaxzBYAnkWlOlAxOzFKGYkM+0YUM77skcrnIAl3MlLgxzpsuCXeu9n
	fKbZb/9WaS9JklZvkw0tenul1RMQG9UqcyNQ/+B0hDXjfmG5g0KWTTBo+T4HoG8l7+MEqp+wRs4
	VyJ3G9G5xANjxyaVCv8usK46kdfOBpgnFhwr9lU+fyWkJDr5lV01NYa0=
X-Received: by 2002:ac5:c887:0:b0:5ec:d9c6:73b2 with SMTP id 71dfb90a1353d-5f1a1427040mr730421e0c.7.1797358545784;
        Tue, 15 Dec 2026 10:15:45 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.44
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:45 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 08/13] test: functional: add duplex and SMONO voice preset checks
Date: Tue, 15 Dec 2026 13:15:20 -0500
Message-ID: <20261215181525.1730655-9-luiz.dentz@gmail.com>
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
index 158a9fd97ccf..28d73439177e 100644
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

