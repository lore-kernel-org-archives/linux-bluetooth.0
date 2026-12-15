Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358542;
	b=3wM4fKg0ipTPB51YtNKfjMoUqfEwT85JA1/JSbAVFbNs1ZNXPgMAxpY1JW2ZN+0hK2xr
	 uqRNbQTIkoByCxYeZdy8ix3gSIJnjJA0yKSy4AqH0HgnAlwXWTKVH7l6XEu9g11WZlIM4
	 QSLYxaZUI8bTIkr68u42kNy5Gq/oPm0y+EEN6UzAz+vj07KhWn4wK+PRKqLS276+h5omh
	 uolKfuUpnsuqJbICoLEo2HCbXCP6Kkx5VDpEv44BibK8bI/2FwY0NliTOGgYyMULi03iv
	 +QsZy8g43J5sVpxwkBjcRwGYKmGKD4/cCiZlbM+guD/vjJJzKlLTphLrafkBb38852w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IC74VbrupSNpIE/6t0ybdqWF5dJfD2VJxidJRAxTjhg=;
	b=C/WIN+wxLvesGxIxTYoOb7NbG+WjJJHmlRQ/11e6KBoVY0XZOYMfLJg73HvLeClpvCIO
	 QGwIXZ2xF7ozTRxqOwH87ov7anVicgP2RigF80gE10DIhJjNWmgHmo+HKP18SfCJ1lhmW
	 dF25z70q59FzUG5HAARwXylh0cNHu2QLzBnyoL7554xJ1p8t3c/YT3hkNmeEb9E1iUYbW
	 +iaDOgmbfBcmi6YDG2u2Lpww3Qv2oW3Ypv4mus/gd0toE7QoD7dcmrb1P3JrMUUPBhJRg
	 PpdLlQg2hBwSc+H0WtK7mvlBZo8QkzKNcwXhjcth/wMp3btnROgK1d2STw2Us2ZwZkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnv7W2FV;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16D9606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cnv7W2FV
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f0207f83a3so960486e0c.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358541; x=1797963341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IC74VbrupSNpIE/6t0ybdqWF5dJfD2VJxidJRAxTjhg=;
        b=cnv7W2FVgugZU78yS871VZz8KLd1gbFZXIzlJOUpsTt5g/zbsAl4rlYvkkFpOioIb7
         lVd0VsobrIMI6zV39EwyVvqz4QmbU77Ts30szjhKRwJpxNrTHim03jsKw4exaBXgOmm1
         tZRe3Xwpa3WwaN37qqxFz7YUeBo3JE2RAWGfPkUtWNTBi+b0Fgp6wLzSg1RWmlJnjMTd
         3all2vJWrSiwh+jLe/B0r9hrvUOOSazXsERpeRJPzoPbG8xa/D0J267IwQtSq9AFtn9V
         E+y0CIKFjhpF5aqV0ywLQB3WtXmF9f2yZx8F5YDxpd2iy31JYNo0VyN+ahvRgdwKzgXL
         EiqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358541; x=1797963341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IC74VbrupSNpIE/6t0ybdqWF5dJfD2VJxidJRAxTjhg=;
        b=WQSHglrIm2lK44VW4alttDINmms4LEbaYjpIvmWtoAZFqQDAClYa2bbUCyM1c1PV9A
         GQqhHRb0QqACEglgCbjKIWXIEleQQhcuMqanRTMNLZCC/sfZKB4XBl1ec4T7ms1kbytW
         3n6+ddiK+OUjPb7ra5JpkznTBK6EL/wvJpKwOY86TrKLXcpa9GMRs5+HlHxa3vEm46wg
         i6is+KQYbIx7tPbcl4jyIFWGyhG/1kEorOzHmz9MHeUluukj29/g7XDfn5VJUF9hPnxs
         +o4RWdPSUGHlW+vDvKHhrlUjg0yBgK2k0ePKm8JPeWAe2M6R399nHJ63wVj6Tpq9YeTN
         4MkQ==
X-Gm-Message-State: AB4q+uH/XYJUVYvB56Gxq+HJh6kZhLgWseZYHTh0gwOZq0TAoTw+/ioj
	V8webJKHsMDSgfFQFpYwu5H3tV8/9hh16SDJTtzAt2o3wlnAtGgsLEzqrNAT7IInpZo=
X-Gm-Gg: AZFdTZfbv4mK61L0PufoGArrH4GDsXf0mF4tk5bU3gOhse0Hk8FtNtOJWki2f2mSOfy
	Zgm01N1AGEFJeGw3lCp252OS4c6UNQB2mqFKETdAMYOBdA/JhY92lUWNx7Du9/v0R9Q4+OF57av
	sLckI1tBC7tDWcjI/SO5qzeMtpcbT3lDHY+LWdxCg6JWbjPIpBSNvW0VZYpfEK1j4LMvEpr0r9N
	43nGYvw8mnYViSYuPPJdzw+5+sXfd9siquHKv5X6aEESKHTkpq0z4Z73SwQKMIAPlbXvBE1NU3p
	m1YUiuZZJHahtdWc4qvA6RFsPXysgLYGqNfhG21qcq0LbucznNTCrbhI79CVQ21c7Kejh79hTUz
	h6m+KCpkY0O6spLD8XtMj/qtSHfBFVkvWwCjt12KSmSDir0Fi8CNKUyldOZkP7UGh7e6z3dcBao
	uEB6egPJoJznAt5poIe5Sl4ucSix5/NvZWmTBHxnzKLD9j9vzCembfPl4l6a5VSppp5mqGptZBH
	xzGlMBaOmgSiAbLWeMi0ok69dBtiRoUZJOV1lUnO2i656hht2HbCVtuUckP3yIk6H+BGktlEIfo
	ATpvx4K1sAY7kkrhOEyem4CGnXyT3R1GRjLT+0wsjpYKwcWcJaeqj9OXH7plISoDt0TAsnrYUQn
	FDeBK1Ohm4L26a9JyBgIPy8nLAwJs6RXppoEeqDVuLVj+K2v/PV2THbg=
X-Received: by 2002:a05:6122:3b14:b0:5ed:e8fc:b13c with SMTP id 71dfb90a1353d-5f1a1427128mr826949e0c.8.1797358540469;
        Tue, 15 Dec 2026 10:15:40 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.39
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:39 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 03/13] doc/functional-a2dp: Document HoG mouse variants
Date: Tue, 15 Dec 2026 13:15:15 -0500
Message-ID: <20261215181525.1730655-4-luiz.dentz@gmail.com>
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

Include the mouse reports to send during SBC playback and after the
source restarts.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-a2dp.rst | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/doc/functional-a2dp.rst b/doc/functional-a2dp.rst
index 20927648009a..59e3854b27fa 100644
--- a/doc/functional-a2dp.rst
+++ b/doc/functional-a2dp.rst
@@ -220,13 +220,14 @@ test_a2dp_inquiry
 	2. ``Device <host2 bdaddr>`` is reported.
 	3. The transport is still ``State: active``.
 
-test_a2dp_hog
--------------
+test_a2dp_hog[keyboard|mouse]
+-----------------------------
 
 :Setup: As in `SETUP`_, with the central also running `bluetoothd` with
 	``ExportClaimedServices = read-write``, and a third host running
-	`bluetoothctl` with ``client/scripts/hog-device.bt`` and
-	``ControllerMode = le``, see **functional-hog(7)**.
+	`bluetoothd` with ``ControllerMode = le``. On the third host run
+	`bluetoothctl` with ``client/scripts/hog-device.bt`` for the
+	keyboard or ``client/scripts/hog-mouse.bt`` for the mouse.
 
 :Steps:
 	1. Pair, connect and acquire the transport, as in
@@ -235,7 +236,8 @@ test_a2dp_hog
 	   ``default-agent``, then ``scan on`` and ``pair <host2 bdaddr>``
 	   once found, while streaming.
 	3. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
-	4. host2 notifies the keyboard reports of test_hog[no-sci].
+	4. host2 notifies the reports of test_hog[no-sci] or test_hog_mouse
+	   in **functional-hog(7)**.
 	5. Central: ``transport.show <transport>``.
 
 :Expected:
@@ -248,8 +250,8 @@ test_a2dp_hog
 :Notes: Checks a HID device can be discovered, paired and used over LE
 	while an A2DP stream runs over BR/EDR.
 
-test_a2dp_hog_restart
----------------------
+test_a2dp_hog_restart[keyboard|mouse]
+-------------------------------------
 
 :Setup: As for test_a2dp_hog.
 
@@ -262,7 +264,7 @@ test_a2dp_hog_restart
 	   ``client/scripts/a2dp-source-sbc.bt``, then
 	   ``connect <host1 bdaddr>`` and acquire the transport.
 	4. Central: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``,
-	   then host2 notifies the keyboard reports.
+	   then host2 repeats the reports of the selected device.
 	5. Central: ``transport.show <transport>``.
 
 :Expected:
-- 
2.56.1

