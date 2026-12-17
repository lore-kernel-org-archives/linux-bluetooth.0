Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531647;
	b=ndgh3ZqD+6H3JpwM6C+cDmowSYyPUVOl//y9xbVburM/M+BfbfDjHbx61MKYdO4pdmNv
	 632L9kaiRqhKUQ5ejfodLxdtXS4Yq3/8cHSibn4bN0p5wgrR3G2mbNKbCq3Vyq70x2Oui
	 03r45loG7SpGqmBgiQZYak5MOVno11wwvDBUVUp5XonJHo4+lLDkVVnxUG9uPdpJJlyQE
	 iipc5BkZxfihc3H+TLOLwqEjZqfzCb6IZChhHTMj9YAepX5OomX0cjlGSis+qlHnNH2To
	 tT8kGcm023Z4zk86dXwPJFY3wgaX8wyyuLXo58VpRNdcOi8+2M+8uY30q0boTJKzGTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sx7e3zguE3aUBugbCpgRthrVFQvPBeZSd+D4/TsrX28=;
	b=JBEmoITL8PYzhr6DJPs90kS47ihB5NR8g1cIl0Y5CML0RQV87tPOTMwJ72W3q1sHrmxh
	 SdxsMByJrX9RA363eCS7Y+/ZVkTJhHvHlHs196ZfygYltafbs7wmRodXmsWHDP5n23fjX
	 phdeeZ+d8jVi0ePIDPRUvihJqxkb5g7epaLP9Uop17yS3YVBBruPUN93m3fkJxeypeJjH
	 RHMA47tIRtRTCiXhZ7eLX6A3+DNVHdln5+zevQlxbBy1TlwsFqJZShJ6h6/38k+Fib2K0
	 272ekAcnWKNTXbHhK5Yfe3x4gY/ad2w6c2soexwMuLW/W9M103nUEJWKkVlFqUBDJcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W37PCDQH;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EFC606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 18:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38EFC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W37PCDQH
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db23484485so310133137.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 10:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531646; x=1798136446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sx7e3zguE3aUBugbCpgRthrVFQvPBeZSd+D4/TsrX28=;
        b=W37PCDQHLxmPRsOfYzuX6vRHp3DLvtCZN1MgMDlAiPNnaLmD6L7exqrdV7y77ZCf3n
         IvLviF0gpr6THIolzBmQ6QTqysSWGhAvkz6VSmSehyq+gmximOIlBn3P0/rd87uFqE1U
         Ij/k5/YNHpS/A+EjBQxR67DxBUYIjWtVQeV2TENxJkfZo0vADcumUadQiK8V0LNMuirI
         ORP+0cMzmOjuQjQB2oLlwcvH5FMPB09lfBY9VQvkARk5LjJ5kmdFGGTDuF0JTOgODCyJ
         zUfj3y+uxlvjucxal1Y8qmi8G8e7wcrZkVqjcrF8yNKAI4h3pKWd8JLmbCdZRfKFRGoN
         LYsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531646; x=1798136446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sx7e3zguE3aUBugbCpgRthrVFQvPBeZSd+D4/TsrX28=;
        b=PsX0RNxrU5aq1xmQEatJQas9CMP0Uy/+thywcVhP0lK9Bot40D6rbrIRshruAHUnI3
         UKeuXJMwN+7bef5vS6EQ5rloAV3BD5WuNrIEknMDYH9LoLhT5xPR2iYzkv9RP3AarKdR
         NJhzYzNu2Ku82dx1INh4KVkXpMhlNsCOI/KFkQE+p3EuW/dUxQSp/j3pRLopmnfctVRZ
         XzwMX41S0B30OSZPw+2BVUPhYYRfUA2+6RjGwklhMhopKhfDps2KaRn/+E6XjfBDXgnU
         unnWBK+OWbEjxBcgPhGQDb5PpR7BsZFVcDWXnL03280orkYbteekPoPvYaXTxU22cfy8
         5SKQ==
X-Gm-Message-State: AB4q+uF2dDIRpTemoUFh2h8tsFEWfJiRCx0VCcNFL/QEhHIdzHN84m1F
	55Kavn93zrbes303s4NMYo0mEnLedP8elb/CZkVB/gFr9Sm0i6ptj5K+Y3wBSgbxWRk=
X-Gm-Gg: AZFdTZcs3BPsaUfwcktEIDMMlzwXUpkbMOkTx4D7w+A4sRCfJFO44uRBzxheMmhTnj3
	zpgVZadgE95lW2ieE4fRxlGv6i1KPKDfctwfVjHn+ew7zkZqkANRI0xxB9AfsDaLaj7YQipjWG6
	ZwrSX5VN75uhbiVFrcayEbe6JLGqIEbmmRw6tbtjxpdvIqcYznWSl65Y6m11brJKfluKlDyVMiG
	imvxIk88hj6nmVP6rmW0Tn4zJlN+nTzQSRvRKPOoO+M3uRx/jOGwyC77EyB7piVc4+2WK3Iji9j
	xsObMthGjdIqHnWUyG8VykZ3sXq0unX9tOyDAKtqeysWlJXg6B92dK3xVEA+Avj3S1RtRsICUkw
	B5J7dFtdY18n0adj9rZh8Z0JuX7L3RcLXCztjniFuojYO5TruLm5Z8wxw8qEEFsHnQ4trYaXt3o
	U9zNg2zZrvi/o4byvhrvs1QPwsIbil0VK3XlP4bZhz0L733Eov+zAt17KpmKJarvavogS4iC1jR
	DciEHfx6O9c0+6rHRYlowc0g+C52ltYK8NnMk80Ve8MqY5EsI9YocQS6ErAGejLw5njK3zp4eo8
	lVdOxRxdAwOuGWfOBT8p20Vs0aAYj/X7M4OqT4Hzl5+9d5DDuj9Nz1tIYZ+Lq9yG3kwZZ6LAELL
	gazinwDVSXkrkmMhXpWKJKAQiahW/YzPy8SWWWN9g/ZpEIa5pnXMOrq49CVQxlS7NTGFp+VC04P
	Ucxm8TPVK+UjW0zAlHmNnnCA==
X-Received: by 2002:a05:6102:cd3:b0:7db:32a8:63cd with SMTP id ada2fe7eead31-7dd6c1efc89mr1521509137.22.1797531646027;
        Thu, 17 Dec 2026 10:20:46 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a16918b6sm2878295e0c.0.2026.12.17.10.20.45
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:45 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 06/10] test: functional: add single-CIS stereo with and without HoG
Date: Thu, 17 Dec 2026 13:20:29 -0500
Message-ID: <20261217182033.965384-7-luiz.dentz@gmail.com>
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

Advertise two-channel LC3 on both endpoints and verify that one
transport carries both channels at 48_3_2. Keep the location mask
printed before the individual channels so both bits can be checked.

Repeat the transport checks after keyboard and mouse reports.

Assisted-by: OpenCode:gpt-6.3-astra
---
 client/scripts/bap-stereo-sink.bt   | 14 ++++++
 client/scripts/bap-stereo-source.bt | 15 ++++++
 test/functional/test_bap.py         | 77 +++++++++++++++++++++++------
 3 files changed, 92 insertions(+), 14 deletions(-)
 create mode 100644 client/scripts/bap-stereo-sink.bt
 create mode 100644 client/scripts/bap-stereo-source.bt

diff --git a/client/scripts/bap-stereo-sink.bt b/client/scripts/bap-stereo-sink.bt
new file mode 100644
index 000000000000..f6a4d84b7326
--- /dev/null
+++ b/client/scripts/bap-stereo-sink.bt
@@ -0,0 +1,14 @@
+power on
+# LC3: 48 kHz, 7.5 ms, two channels, 90 octets per channel
+endpoint.register 00002bc9-0000-1000-8000-00805f9b34fb 0x06 custom
+3 1 128 0 2 2 1 2 3 2 5 4 90 0 90 0
+# No metadata, auto accept, one transport, Front Left and Front Right
+n
+y
+1
+3
+# Supported and available contexts, automatic CIG and CIS
+0x0fff
+0x0fff
+a
+a
diff --git a/client/scripts/bap-stereo-source.bt b/client/scripts/bap-stereo-source.bt
new file mode 100644
index 000000000000..1fc806cfb809
--- /dev/null
+++ b/client/scripts/bap-stereo-source.bt
@@ -0,0 +1,15 @@
+power on
+# LC3: 48 kHz, 7.5 ms, two channels, 90 octets per channel
+endpoint.register 00002bcb-0000-1000-8000-00805f9b34fb 0x06 custom
+3 1 128 0 2 2 1 2 3 2 5 4 90 0 90 0
+# No metadata, auto accept, one transport, Front Left and Front Right
+n
+y
+1
+3
+# Supported and available contexts, automatic CIG and CIS
+0x0fff
+0x0fff
+a
+a
+endpoint.presets /local/endpoint/ep0 48_3_2
diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index cf8da3a2a6db..058b9713f7ef 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -149,6 +149,18 @@ SOURCE_TRANSPORT = r"Transport (/org/bluez/hci0/dev_{}/pac_source\d+/fd\d+)"
 REPLY_TIMEOUT = 5
 
 
+def all_transport_paths(ctl):
+    """Collect the complete listing, ending at the next command's reply."""
+    ctl.send("transport.list\nversion\n")
+    paths = []
+    patterns = [r"Version \d", TRANSPORT_RE]
+    while True:
+        idx, m = ctl.expect(patterns, timeout=REPLY_TIMEOUT)
+        if not idx:
+            return paths
+        paths.append(m[0].decode("utf-8"))
+
+
 def list_transports(ctl0, hosts):
     """
     List the transports already available for the given hosts, giving
@@ -713,7 +725,8 @@ def show_transport(ctl, path):
         if idx == 0:
             return props
 
-        props[m[0].decode("utf-8")] = m[1].decode("utf-8")
+        # Keep the location mask, printed before the individual channels.
+        props.setdefault(m[0].decode("utf-8"), m[1].decode("utf-8"))
 
 
 def location(props):
@@ -2007,15 +2020,56 @@ concurrent_host_config = host_config(
 )
 
 
-# Streams run alongside the HID device: stereo music to an acceptor on
-# two CIS, or a voice call to a headset with a microphone on a single
-# bidirectional CIS
+def check_ac4(initiator, path):
+    assert all_transport_paths(initiator) == [path]
+    props = show_transport(initiator, path)
+    assert props["State"] == "active", props
+    assert location(props) == 3, props
+    assert props["Configuration.Sampling Frequency"].startswith("48 Khz"), props
+    assert props["Configuration.Frame Duration"].startswith("7.5 ms"), props
+    assert props["Configuration.Frame Length"].startswith("90 "), props
+    expected = {
+        "QoS.Interval": 7500,
+        "QoS.SDU": 180,
+        "QoS.Latency": 75,
+        "QoS.Retransmissions": 13,
+    }
+    assert qos_values(props, expected) == expected, props
+
+
 UNICAST_STREAMS = {
     "music": ("bap-source-lc3.bt", "bap-sink-lc3.bt", 2),
+    "stereo": ("bap-stereo-source.bt", "bap-stereo-sink.bt", 1),
     "voice": ("bap-duplex-lc3.bt", "bap-duplex-lc3.bt", 1),
     "voice-32": ("bap-duplex-lc3.bt", "bap-duplex-lc3.bt", 1),
 }
 
+
+def stream_unicast(host0, host1, stream):
+    initiator_script, acceptor_script, cis = UNICAST_STREAMS[stream]
+    initiator = start_bluetoothctl(host0, initiator_script)
+    acceptor = start_bluetoothctl(host1, acceptor_script)
+    if stream == "voice-32":
+        set_duplex_preset(initiator, "32_1_1")
+
+    pair_le(host0, initiator, host1, acceptor)
+    if stream == "stereo":
+        sink = CONFIGURED + TRANSPORT.format(dev_addr(host1))
+        transports = [expect_all(initiator, [sink])[0][0].decode("utf-8")]
+    else:
+        transports = list(expect_transports(initiator, configured=True))
+
+    acquire_all(initiator, transports, cis=cis)
+    if stream == "stereo":
+        check_ac4(initiator, transports[0])
+    return initiator, transports
+
+
+@unicast_host_config
+def test_bap_unicast_ac4(hosts):
+    stream_unicast(*hosts, "stereo")
+
+
 # HID devices, with the reports each of them notifies
 HID_DEVICES = ["keyboard", "mouse"]
 
@@ -2037,16 +2091,7 @@ def test_bap_unicast_hog(hosts, stream, hid):
 
     host0, host1, host2 = hosts
 
-    initiator_script, acceptor_script, cis = UNICAST_STREAMS[stream]
-    initiator = start_bluetoothctl(host0, initiator_script)
-    acceptor = start_bluetoothctl(host1, acceptor_script)
-    if stream == "voice-32":
-        set_duplex_preset(initiator, "32_1_1")
-
-    pair_le(host0, initiator, host1, acceptor)
-
-    transports = list(expect_transports(initiator, configured=True))
-    acquire_all(initiator, transports, cis=cis)
+    initiator, transports = stream_unicast(host0, host1, stream)
 
     # While streaming, discover and pair the HID device, then receive
     # its reports
@@ -2066,6 +2111,10 @@ def test_bap_unicast_hog(hosts, stream, hid):
         assert expect_notification(initiator) == report
 
     # The stream is not disturbed
+    if stream == "stereo":
+        check_ac4(initiator, transports[0])
+        return
+
     for path in transports:
         props = show_transport(initiator, path)
         assert props["State"] == "active"
-- 
2.56.1

