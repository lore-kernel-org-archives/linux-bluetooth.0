Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358549;
	b=dh59AsruvHBC6gW29NnIHaOjC8LvA6mOpS/+wErweGpZRnoP26FNxb9RyQ5g7jh8qFag
	 LcyEnJQNQiEbnqLDmefrjHHay6o4sh0RCsa4r8Tmeay80JvOJD3ZL0QaybvbGKL4GL5pt
	 kiDcYBfteFTieZtBnVjGlr4A2IxGfcdE+HPi3tuv1/0oWn8a2kc9ds8XNEZrfDwE6koj4
	 3NVa+sVuonCqLbH3kMECim3fkUOWfsOfXryNCNs35K9JDUKa0OobfOaOnSiyb30kUCBl7
	 txXr4GYDI3X6zGf6uWpaT6xW5ln1cL9+VoXIjJgLo2w7ThtJ1Fp+Jxnar+5g3u8u2fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cUlMRLtXSTsfTl8HAgDzPW5td5kiz3kmyjCWC5cN8Mk=;
	b=4EXflmQ/oTIcfQ2BWyb8b0Y637NsTv7pv3m313wyCGDPKi29bUH5TGWAOlSN/X1sY0ts
	 m27LZdvFqS+asnzAEo6E6/rX7m+QTxHrHGjzS5AKTj8QcEv16UW+irFXwApR5JS5pU4Tj
	 ok/XSNHvYgvZVxNU5Kccfz3D/NoRbzZH9tVTJlJQGNaUydruHOoV/aHoyz/rlfskJraDY
	 InLL39m0Jy9FgzMBRxKiH9ZZe9qVc2m620fZajal0SpCNHkxFVNEsQ1cSqCGLiRCVoQ/5
	 OjgnclTSgAkh8/gz+pMIbUW3nGJLruakER3q5OIn4ZacJAjfVgaPXhMVWuVqDwyRolA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmZ067dZ;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294A5606A324
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294A5606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmZ067dZ
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f04986986aso374143e0c.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358548; x=1797963348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cUlMRLtXSTsfTl8HAgDzPW5td5kiz3kmyjCWC5cN8Mk=;
        b=qmZ067dZFWY0gcvmx6D2koqp3BVsbyafVGfrIVoeQIRCSDcF3HoZ6fDqti3Uyv8CMs
         y7tKn9jJxBHg9NLGlw1oPUVVo2HHHtSH8jz/uAdAUI7IDIIQ6VhmyxkdybF01eVcXdI3
         7ZTxAXYP7lZdx0KWQskyJGByWPP0oqArYCO4+LLvFcw3u5afWlkRvnY0SEm8R5OFkTXI
         Yp+IaU1pTmyFTh+WWwYUmkzWybiUB1XW55eBUArlwTj7iomqYs385zaiIM6QmHbUhjtj
         rntdrR7V0ZOECxH1gYOA0/+BgoO09JjkMqbyAd3dEMqH9O8F2Pa2CgV34eSk2D2JOgff
         PbpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358548; x=1797963348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cUlMRLtXSTsfTl8HAgDzPW5td5kiz3kmyjCWC5cN8Mk=;
        b=2lQJqf4QJlf9+R/w7cqMIEz4NsfcPbEUxpz2xFKDBfmldvstSwoTzLx1lrJ2869usY
         RhfnrRKN8lkM2Zop+1QNzpTKJsAV4A1N+vmA5jGgKzHYjnXfbhdvLXhDL5bR8+QZXfTN
         ncY1QlXSfUm7os9GD2NbW34jXUYsTloZ8iNmgxUNN8JPng8QxLHXxuDZLaDSlMMxQJlH
         WCXMNlsZ+sCssBxyGG0F3kRX++UeiPGWqWJ6afjfMPnD4l1MF6XAUW0cBw5vZEAiJeVJ
         o8DNXcxhMfF7Wdx3zzq5jjlvuSHwDMjR3Jv1Ny1ZGoeU/FSnjVQN9kODEAoY06pnA+U+
         K5Ig==
X-Gm-Message-State: AB4q+uEN5CbR4BHiU27EkugOSqk7plDw38rHpdtlaLGOHAbmH3lkUqcx
	RWgghiBv1bOFQWe44kzfqoK0pz9h5/JzgQTFL5YVlfaVjUFLE/lY5L5jK4nItaxrHio=
X-Gm-Gg: AZFdTZflL3kpU15AkaIFRk9gnmyCJb8LC2pPBySixRKE6gjjIXJ5QzTMBf3rnqsr681
	oyFcV7HshSCQ5hr6ZUb9+cEKljERxAVI2gYtvXxntAup9hODHRPyYzzbVsaIg4eM5QmuJi2qi7L
	AhMuj5vl8LKYc547Ctpn+raxOVZ8Lkw6gPonHVhn7C23KoAR9d2xOuVeed9m5rIiKjuIZtbc5g7
	a3VXqooyveVJTxXjTGDJDpBv3SgkS0kYNM4+pvDZsYfRhhAAUD1gfLsdFXhDmKM11fuksMVXqJC
	wZMSjFcz0FGfbE+0snrFxyx49yz8GP6GVnsLzDiI0V5sfIOwA0DYXgO76d1QKcYjeeiL5QRvAsr
	oSxtbcpexjb6sBVjnATZrfYYaBwEhH7w1/olrrY7g+TGdORgD2DqEElG5UGVvkKO24PyS/XZz78
	dB0JqKXW3950bw8F66itbmbc/xbe9Nr0nJHZayJLv01vWRGxb5VT9khyamy8lX9S9HjqJE1/FfO
	dG4A3kY354V0N7ODq/7VoY5naqFSOaiiD4VPIn2NQTRTSaEfMhoH6SNuiKolLxNiLDrYDx3Haxg
	ObFo+Rxvs9s2W2Ug9YgrI+ZzaYmgvDd+GZe77JWNuSwtDbDg5Nk5JCJJt6p/e32W8JYh0SCwKgT
	wyuqhwn4WOkRtb6qtx6T+FeEWDdJqIUqdTXnfSlQKqsrPVE8PvEXV4A0=
X-Received: by 2002:a05:6122:8d5:b0:5f0:4b46:683 with SMTP id 71dfb90a1353d-5f1ab687238mr486976e0c.7.1797358548068;
        Tue, 15 Dec 2026 10:15:48 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.47
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:47 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 10/13] test: functional: add 32 kHz duplex voice with HoG input
Date: Tue, 15 Dec 2026 13:15:22 -0500
Message-ID: <20261215181525.1730655-11-luiz.dentz@gmail.com>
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

Select 32_1_1 on both endpoints and check the interval and SDU size
on the active transports after keyboard or mouse notifications.

Assisted-by: OpenCode:gpt-6.3-astra
---
 test/functional/test_bap.py | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 0b87c429dbf1..e24be0f17173 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -2002,6 +2002,7 @@ concurrent_host_config = host_config(
 UNICAST_STREAMS = {
     "music": ("bap-source-lc3.bt", "bap-sink-lc3.bt", 2),
     "voice": ("bap-duplex-lc3.bt", "bap-duplex-lc3.bt", 1),
+    "voice-32": ("bap-duplex-lc3.bt", "bap-duplex-lc3.bt", 1),
 }
 
 # HID devices, with the reports each of them notifies
@@ -2028,6 +2029,9 @@ def test_bap_unicast_hog(hosts, stream, hid):
     initiator_script, acceptor_script, cis = UNICAST_STREAMS[stream]
     initiator = start_bluetoothctl(host0, initiator_script)
     acceptor = start_bluetoothctl(host1, acceptor_script)
+    if stream == "voice-32":
+        set_duplex_preset(initiator, "32_1_1")
+
     pair_le(host0, initiator, host1, acceptor)
 
     transports = list(expect_transports(initiator, configured=True))
@@ -2052,7 +2056,11 @@ def test_bap_unicast_hog(hosts, stream, hid):
 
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

