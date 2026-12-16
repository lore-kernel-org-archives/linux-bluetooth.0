Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436474;
	b=Nqw9B7LOmvby6Kw34I4YY0qzsoOgCRHMJ8pXOOfAU3fbcrH61agQL1ntMUSo9xvBJfcA
	 WgebHgJyXqBzmhF/H6fvn4DztF0MPR7TcIZIKDwC4xINaxeEom6F2rorjjzgKcsVRPuAS
	 VbQu1bjhcTnyylKVX9IRzdW0pkvsU6zA1EBFJOX2zi2oA4CTXXdeT/KVTsBl0ZAbsAsZM
	 Stu/RAq30vhABiUJsaWUYa3uza2m39rnkkKhheVt3lYUbHP97/jQphoQpE1elNPU6F5P1
	 afXQ+SFzVpXTe6MJqLUrPGT67ovto4nvHHGHUEUOZHkeMHSToKbABOFp3mUbCp2k0LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HUz4JNd1utlc6A4FqWI4H5fz2forTUW9xP3QPl+Wrx8=;
	b=d4HRoC+UfmTuTrq538m/r0cfT3MRTeXfNDJ/Sz/ezSrGz44oznf9c+mjORFcIy63GDwW
	 89cgCo1mV/5sMXz3Xuiz+Y+hRyVXb4M3Ul9WQbz0Dw5jCZ+Q4kmPQmo44wrrUpbEhPxgF
	 PpY8xEMpFCFSnvB5yuILQ2tF7TLwlUmJsWQN0PqV+6+WLZD6wxWHhT7su6GQ1RdJSSYlY
	 d8rxWnOtFQ4tfZsdqDcz+5y9U/dNIeh+3X0gJ9RmoE2UkEteZX567ZPvK1H7XRU+CXCbB
	 YoXJaf/leDS/JAB8M7H7E1pR1uLq65f8kln4QsaYfUM+7xeNrV9tYErC8oLlDe3u61g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPQOAhYP;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDE1606A684
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CDE1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KPQOAhYP
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so996064241.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436473; x=1798041273; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HUz4JNd1utlc6A4FqWI4H5fz2forTUW9xP3QPl+Wrx8=;
        b=KPQOAhYPv84Sn+PaUCp6Qz43wOddTABpb68AD3gtQQeJyrCAmifw8A3+1/k2AiLBsr
         fX0Ze7CoSZ/E1Qs1VikHv8Wk/Tpdqi2FvqJPNJfWkxbGxjQz7uu3ZaOBi8h3id3GpuVU
         HFdtOLKhgXy23/OTtamRl/yI8mB9t4DKxl2JdO73ahJtIIOjAZJlLqualpVwQZBfHynV
         k2KBSBBPrI/sXTY2yvQ/ceMQFWx/ykaOETfR1jcFf8aF50aTfXDB5T76iLzyKQw7FN2R
         1I1yHLfpTdLu5p3kST7pJFaPD704kJRRNUBDMS1UdQk4cs9veZBKtRncvdQZkoWLu7MW
         Bdgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436473; x=1798041273;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HUz4JNd1utlc6A4FqWI4H5fz2forTUW9xP3QPl+Wrx8=;
        b=oOI01qtJaRh+HBslDow1eX20j64Q4i8ozHYvlrCbhu8sVmlHHwoqJjMI0UDO0VzEs9
         pfUFurOOf4EFlDVhQr3ROanWRGTMT0iJzU7yITCmXdQmYSMQQFUHrOIizHRhHbXLMcBu
         XPa3U/cS5Q0FUbfTj3cO12j28EU+9osC2nw0GxdoGfUTzjmPtAiQOLdxypsAwpgvmz9G
         GKCv4JYcmMpjwbPTQWFuMXXnx0rZjsfP5cEJOlqfDv+pUhAOEp7dX+zWL7d5CebWcaTx
         nZI0KfIchuiP0JZwVh1AWiDpicYim040+fLHk3g39Ak9tMqqf3eA8XR/6DrsN42CRhD6
         Cwcg==
X-Gm-Message-State: AB4q+uEEUQ3A0IITh+7gPH0HnIf1R0EmNlpKnYp3JQc/WpHCg6bms7Na
	EKGnLPnAfTsDUZIjwaznalufSa3xr3PnKTRlakrMpdB2g7+HIZBm/MEzPCtRuffG
X-Gm-Gg: AZFdTZdNh04Cod7Ex2lHyKVR3XB4/gNMkhJ5hCIDRjbWVuwJ6s82gfyeq6g59ewP/eX
	iukCrxhoi5yvCLIIAl4Ntk6iyCj0VvzhcN287XHjGxZ/xVfPZ6YXhYbJjIwcoNG1YyxvJXsgiDO
	ijbuKZYWJZc8cD5D1DeWkeC4IY65Md2YtLP9G1H0wVTd3YdPQiahQof8VhZNqYdBxhx+0LsLJUU
	XdJoaKk4maeBIWaaPUR6zDesBqFh6XpCSQAL3b3yDppxc/9B2dKz2Xrfsu1i9xxDCELdHDnTl62
	p89f2u56XMiW9yKKtMjTaKez/6v13vbzC2bl07Mh4Dhi3np6m99LmxINiNB5brT0w6WygkKJtY2
	V4cy9+yj5qnM+C6iz4wo/PhJKM3eT2QwMPv90Uw9vRZ/p+Bz7uT+sBXMEBOs36loLwcFngm5JD2
	qus9AgWaHIi9HQKw2VvzbLd5PDkPEwUlWeaf6k31SGmgj0mcZWAE0Jzx64fayUSaD+/j+czAAKO
	e8cYBV9zH7FjZzPqR3UqWgJJpycnaaPDbRxEbBp+FF4qm5zC8no+Q7WDT0I1pdiHcScZ0BIzWV+
	9cV1YBoizv3vYRcVlh8qtNd637k7TNbpBKlaVzVCguH216oODhIb1//udgGwN9WLSScl/Mn68yC
	7yRTYubYqpdoUIojxIrBywaw6TbRP6S21b1PfxLC785VCjN22Bl17qcz2jgPzCdHYCcKQec5QUl
	a5kYvRfS+ij+eWtAHUX2Blkw==
X-Received: by 2002:a05:6102:5805:b0:7db:38fb:9f38 with SMTP id ada2fe7eead31-7dbd259f906mr1317691137.10.1797436472990;
        Wed, 16 Dec 2026 07:54:32 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc0790f56sm1768399137.5.2026.12.16.07.54.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:54:32 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 12/15] test: functional: add 32 kHz duplex voice with HoG input
Date: Wed, 16 Dec 2026 10:54:10 -0500
Message-ID: <20261216155413.91596-13-luiz.dentz@gmail.com>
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

Select 32_1_1 on both endpoints and check the interval and SDU size
on the active transports after keyboard or mouse notifications.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_bap.py | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index b681202e3ef2..3be77e3e5318 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -2004,6 +2004,7 @@ concurrent_host_config = host_config(
 UNICAST_STREAMS = {
     "music": ("bap-source-lc3.bt", "bap-sink-lc3.bt", 2),
     "voice": ("bap-duplex-lc3.bt", "bap-duplex-lc3.bt", 1),
+    "voice-32": ("bap-duplex-lc3.bt", "bap-duplex-lc3.bt", 1),
 }
 
 # HID devices, with the reports each of them notifies
@@ -2030,6 +2031,9 @@ def test_bap_unicast_hog(hosts, stream, hid):
     initiator_script, acceptor_script, cis = UNICAST_STREAMS[stream]
     initiator = start_bluetoothctl(host0, initiator_script)
     acceptor = start_bluetoothctl(host1, acceptor_script)
+    if stream == "voice-32":
+        set_duplex_preset(initiator, "32_1_1")
+
     pair_le(host0, initiator, host1, acceptor)
 
     transports = list(expect_transports(initiator, configured=True))
@@ -2054,7 +2058,11 @@ def test_bap_unicast_hog(hosts, stream, hid):
 
     # The stream is not disturbed
     for path in transports:
-        assert show_state(initiator, path) == "active"
+        props = show_transport(initiator, path)
+        assert props["State"] == "active"
+        if stream == "voice-32":
+            expected = {"QoS.Interval": 7500, "QoS.SDU": 60}
+            assert qos_values(props, expected) == expected, props
 
 
 @unicast_host_config
-- 
2.56.1

