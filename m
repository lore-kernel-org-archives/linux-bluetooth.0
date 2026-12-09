Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849465;
	b=qGkR/tbql3W509OvXYWNarjWNZZtdxNg+eUWzrRD0OapY3yOKM6o1XOeJRCBlKUkXK3O
	 JpmwK9/FVJuszyQizO+c5RVl5D1/V34hjwXZI4SImlh2BpaaptrYdsn1zTaJdoKy6Dtb+
	 VBuYjg/nq3ozz+jDTPwOau6otm00FlOYs4XhJD9RsA3DfOqt1AAiG9+v1N/zrnZnmQ3h7
	 jEvdjob/9F0q4eDqSYlss+BDTwPKY8LwCTPNvoH4QNEhoRsOgN/hlJ2zWPUN9fjdRWvdX
	 XIcpsFmJOKmE0JWJcVV75dvWXl4Gk4AVc7+EbeL0asYrCPp21Mg05B6CD87yxtjgKhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
	b=xlByu6XOSsMc0GBl3C2Nb3G6JWPJ3QqvrV4EqiC6s9i+PA9m5pC5prO+oDDXMQnrXXFK
	 I3kvNFpxH0E0Yic/IkZ+l0cx8Nrj5QNyf1IMIE5BbnlkTgmd0ZmcYY6q8rmBqUG3S49fA
	 Wva3qo4XsvUUCUO6evBMvBTfSJ029aMWxG7WxPC3ImOQefkZxWX87vjlWlIg+3dTSOcXz
	 RK5NCz6q7LfIk9kpMm+3WxIowSa3D5f7d6IIVlXw/+JVvdl8tp6WJl9UkZjGa/Nv8Pjsm
	 B9x8DDaBWyN3GXBVCCg3X4leT1iKINmfuh/wZRN9ZqBPlp5YalVdjor+q8wLZussW2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfK65B7k;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7C6606A33C
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 20:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F7C6606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfK65B7k
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso715776137.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 12:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849464; x=1797454264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
        b=HfK65B7kf61GDKhbSNrxd3CBoBPJ9pYkp066nx2APnd7cJo/4Xs1U9iCyVgtQ4AXGQ
         72lXOJiLv1P3a8i/PFRmQjsFX2D7MCfrnMmEWJj1Irnuzip6cqIzymF2674CjFR/xwPp
         zbNzZccN4BNsKeVknQHTi0geZorbWmKHtbnipo7BTrON3Jhl0Ec1BujF2nmwxtmDIm9U
         tNXRGwotO18zyTGC2MZQqIsUKuKbBJegsAOW+7p95MiogfXRlNg6rlX+H8XI23u53lHW
         fkk0l9ncAyCG0+RAaFrUxKP010vvz5sSvx+Tn4AlgY/URDk7Mdl5N6wXBStWwbYT/RTa
         4N7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849464; x=1797454264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=n4GSQnEXMYTeBsF5JH2j+2bUq1OOmU8OYTwxeOv63xA=;
        b=2fGR9II66vYWti+bAjVGAPuSWCeqejs2wA9DokxRtgHAhhtPCH525Y+4qI/AgJvNzi
         CR//9PGeeEHN541sN8xeUX7Cj8B7mdYBS1YGyOW1B0SRLjJBFShGBkSil/bW3uYBGBfH
         vPZBOewicafO9PrI6X+exGhmVIc63LCgpctjcGNrxFlen7bHsTTPKqqafOVpybbIYR7M
         MbYd6j0++3IGCJ8Cpu77EvkECreXZ5GcI+VGE5fz0JmtPC05RuRZCNHFG6mXvDzmF6/x
         sd6K0RnUPDG7bOovxdoNQ1StVD3W3khyXLfMkKcOV0rwzMdxG8DhVpRZCdiaZqTuh906
         FJ8g==
X-Gm-Message-State: AB4q+uGwpEZkFH+uP9Fp4cKrRE2BOmj1jsd2XbKyMOsD1EIM8Tx/9Cj0
	QR9KYhu4+GN7JKtADMMUIvr5QZYvQEpgAghhI/jxxORZvvZzb4sxqRhSJcGBWA==
X-Gm-Gg: AZFdTZfsxSFxVBygLM8ys2e78CLlWasV3qhOpOxNOmcvPU5UzbVyUip8sdvoE7a3PVI
	cd0X11H6R5kkmTGQQtzUPuFPTERFQGcJmp1TloWRVB19T72FnbZPv/NkMC4nWfZOJiLM7mPdIb0
	7gYgC4U/PscYPDFoLwRdEj88EQinrpEbEMW2YmbprGELblyWcZ8nGPPz3KtpfF8LhXLPHbUN7If
	AMPxjlMW6kN8ZsslpOvLxiPkXbtRNy9qShgKjuknuWPda/dSYdmNDRytf8O0uk0zOvct0tN1GgD
	bPi643d05B19JcxEcPtSH7dDRdruPWWphAyF6MaYyEqCw91gStPLGFx7kWQccNLjXzyZ42AcMCI
	Q3RgXuYOVRaIlKenAHIJAGA2WY16EXSrhlhvf8kGkG+npWo+7JRyi9m6W+9LMojvGN9RahuTFUG
	CBi9SLgAdoz8CbacOSVQsSWyqsdZ+S+84q5ePZqDGJaEzbQ5i0k9OSBG3mN1WxnFdKu+Uz471kZ
	6RkM1I97v/qiPtrNWLCyfmUPk1nzjkJlNHgqbQE4EkEJ9xZT5PJmXuFDMP3krpTpy8TR5ECznQv
	tqvpo9QrUGtXFH2XfPpod9cK+oF7tQrPorRoGQs6HiumfuF3heJYj9b8awGiwDGkG/p6JYjLU9E
	qzyLMiM5lApgcjFDDAh2HLevjOyLltM6F/aBVvG5K7niChdt9MXIh3Ow=
X-Received: by 2002:a05:6102:54a4:b0:7d6:3d9a:4da2 with SMTP id ada2fe7eead31-7db48fc0872mr1855850137.26.1796849463892;
        Wed, 09 Dec 2026 12:51:03 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db484bc0ebsm1364615137.5.2026.12.09.12.51.02
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:51:03 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 16/17] test: functional: add unicast with HID test
Date: Wed,  9 Dec 2026 15:50:36 -0500
Message-ID: <20261209205037.3312681-17-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209205037.3312681-1-luiz.dentz@gmail.com>
References: <20261209205037.3312681-1-luiz.dentz@gmail.com>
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

This adds test_bap_unicast_hog, checking an established CIS stream
stays active while the initiator scans for, pairs with and receives
reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 test/functional/test_bap.py | 53 +++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/test/functional/test_bap.py b/test/functional/test_bap.py
index 5d0cacff67f4..66930689c1de 100644
--- a/test/functional/test_bap.py
+++ b/test/functional/test_bap.py
@@ -1778,3 +1778,56 @@ def test_bap_unicast_smono_8ii(hosts, smono_preset):
     )
 
     acquire_all(initiator, transports, cis=2)
+
+
+#
+# Unicast stream while the initiator scans for and receives reports from
+# a HID device over LE
+#
+
+concurrent_host_config = host_config(
+    [
+        Bluetoothd(conf=BAP_CONF + "\n[GATT]\nExportClaimedServices = read-write\n"),
+        Pexpect(),
+    ],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+    [Bluetoothd(conf=BAP_CONF), Pexpect()],
+)
+
+
+@concurrent_host_config
+def test_bap_unicast_hog(hosts):
+    from .test_hog import (
+        LOCAL_REPORT,
+        REPORTS,
+        enable_notifications,
+        expect_notification,
+        notify,
+    )
+    from .test_hog import pair_le as hog_pair_le
+    from .test_hog import spawn_bluetoothctl as hog_bluetoothctl
+
+    host0, host1, host2 = hosts
+
+    initiator = start_bluetoothctl(host0, "bap-source-lc3.bt")
+    acceptor = start_bluetoothctl(host1, "bap-sink-lc3.bt")
+    pair_le(host0, initiator, host1, acceptor)
+
+    left, right = expect_transports(initiator, configured=True)
+    acquire_all(initiator, [left, right], cis=2)
+
+    # While streaming, discover and pair the HID device, then receive
+    # its reports
+    device = hog_bluetoothctl(host2, "hog-device.bt")
+    device.expect("Application registered", timeout=REPLY_TIMEOUT)
+    hog_pair_le(host0, initiator, host2, device)
+
+    enable_notifications(initiator, device, "2a4d", LOCAL_REPORT)
+
+    for report in REPORTS:
+        notify(device, LOCAL_REPORT, report)
+        assert expect_notification(initiator) == report
+
+    # The stream is not disturbed
+    for path in (left, right):
+        assert show_state(initiator, path) == "active"
-- 
2.56.1

