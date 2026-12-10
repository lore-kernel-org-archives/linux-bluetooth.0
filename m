Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937143;
	b=WgEL9Ie6hQV8S+FeoiD/W+0WZADBkyjDCpwO4RkjvAFOa00engfKqHmnIEnFIP7elDj/
	 TQYUD34JxGdHfKgV9a2Nqzo8BZx4Fm4MlNHwBgS5otYGGE5n9Jfm7+hwKl6ZfS/rTSNyE
	 pBjjrOLORJ2GsCh0l9qtbrfH3CNT7Dp4CfiZG6Ogbooq0s6PxP6PtOUbxkf7Gj6oOcIP8
	 Gtxl5/NN47gfFqexIV4IYyUxYtRsq7wRgY33J8CtsHbOL/ivQUTqMQKWVB4hME32c6fPa
	 LOzxl8ioDSqEU70iGa/fukZmrRkbjlXCz/1/EBTsh42HeM2AJlJv2zZ1MSSgQmpzB1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
	b=KEiZa431Hvz2HEm8VvGOjCJ8+6Pj5BMhyqcPWXKbHT4sFp1J0ivDXovVS7esEwkx0qmO
	 AjRpksd069R6tptDg1K5szyhOu1q+Lvv6oYfaWWP1plBwGQ3McFg5XaJM6ElYH9+uXbri
	 0OLQs4YOMRMEnGqJyhSNfUUa/zLjeUsKUieUcfoupgKCy5wqG4l/ez5v1prbKYXiF0YFD
	 PtE9LBtHc1sNKAWCq+9BA53s0T1NGDamwa03RDChkhEltBsAWaPYNwKRCw/RGrKsPhUAq
	 vokMQY8MMrDRQommtdVGc0HQzSXkFLmtTI7CGd9Vlka1nAXix5TiymxQMAXMpXPGn/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnVogeMx;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E760606A329
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E760606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SnVogeMx
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f0253fb411so78999e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937142; x=1797541942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
        b=SnVogeMxsn7uC3OYBH2QwRxRAawy52zhPKr2HHTR8ly3et1kSIVn3Lmw0PbTRmXS9J
         4aMnGMqtQsWGac2yk4LfFTf4kKT6fbmqz4Bokb6LUJ0hkMGT1zD9KGM3VuaPUOCAtK+9
         ou0Y1gxL2S2360H5Lt3cvNneCnUL1tnukVK70kaFqC73UVH5kXWYkpn/krl2JMFBPXw1
         nC9rvg8d328uJaBUEaY13VlkieA++ER6NMYEl4hHCPzNYb8M6gPOQwbv3iP4ob384DnY
         4lJWi/MM+elK3V0vmnwL3b+wH3Id97onUvK3n1Sk9dBRApsYHfGWmwwFEPf0IM4rgYyP
         AM0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937142; x=1797541942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
        b=cYio2mIvuHpLGsOe7PxBx/sBRZNlVszHpHSUFfoFnbgoB2v0nOpZOdbsO0L4rpBlTh
         dlhDLjT7YzoIZqGhmm3pS9VDcyWVeclfUVE/TRURsTuGiOEW30G036OFQzJhm2u8eH2x
         DHdRwjjEY4BeZkl4gGZQnRifWYY1m9bHeBUPMR1/RwOrvUT3Ib3RW+2o+dSio4RJLZ6t
         serJMPnUL8+ZlKbXZ28POUxmNu82hD4X98le2z5IHIjl/Bdy4vltLRZO8teEdk0kfsL/
         LNVn9rYs9eKQlY8EZJWoSMRlYoiYE2EsrMMl1L0oFoO7ie9lxbrJZAaKYfZugPfx/Mgl
         g4cg==
X-Gm-Message-State: AB4q+uHK6kCGQIr7S6UJkdmOLvrDda2y70qGrdoXyT0Dsp2EfDIzFAhQ
	FHXrJjjUPkbYY2psjD1aZ2t1rQRpwu6TmrLkcs+xxvS57gktjT1qrNE24SlyXkrd
X-Gm-Gg: AZFdTZejx5L6x8lnZbp6dby8m86//SgRsTgh9apbacPwCAdpWGa7wPcHbDZbPCA5w7o
	yftWcwuvvOxJ4zrDnvyxIYKBPxU3mnMibM9tNXgiyPIWM77M3wcMlMXoATOW4b//bq0r8P8YN/A
	Kb+6Nj48RcL88UHmKFHD19uWzq54KdSy8kvStEuXVAc9QFrPumekQzpxCAyMku92pOS5CMzDyCE
	6OWMX2UvpfR7HlvC3V9umJKrDTsBtfzx9TqD7vsGBE9AKzKg4n38rDIhpxplg/p0OGGEm52u03C
	LXDOxIDODTsa35XlXuYJ9t9zSh+eTtUQuINjB8geu7ToavdrNVdaIKgUeTjm1+SWse3AQEwooy/
	pc7E3kmBVUY9Fwlt868yA7rbJ8tvGauduz28pgaEegHg7jfvt7zEhw2/fX7M3igDvNqNzPtAx2x
	G7fRhTSlOV0D+B65OPJsLwhMQ5k3eyyvslHNcB4Wx2OOXut6p6ruodctsn9ZhBxFNFISTyua5Yv
	yUfWiesKg8Kl/Y1dkt7dztWJiAXzQ8o91lE0rU4LY9sANk7Nir/QBUVFKAzTQi/hX8ZPCXG/esA
	oPMLjUFHeZU+P/PnoRiNeDw9HVPFEHWT55bn1bUKIYufTAg1AaImnODHISEq5v55WBj6Gqq5Kef
	NOZOlYYtzxaLDoSBS44LlPDC9/qdKw55MQv9vV2bfBP/78zdkFtTGUtvM9eW09hDHUW6zko/Pgi
	8x
X-Received: by 2002:a05:6122:3126:b0:5f0:4f22:b3d3 with SMTP id 71dfb90a1353d-5f067668875mr622027e0c.18.1796937142270;
        Thu, 10 Dec 2026 13:12:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:21 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 29/39] doc/functional-hog: Document restart test case
Date: Thu, 10 Dec 2026 16:11:37 -0500
Message-ID: <20261210211148.3821870-30-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

Describe a HoG keyboard or mouse reconnected once bluetoothd of the HID
host is restarted.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-hog.rst | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index 80a2e968fb7f..6697a22f4e17 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -290,3 +290,27 @@ test_hog_idle
 :Notes: Checks an idle HID device stays connected and its reports are
 	still received once it is used again, e.g. a keyboard nobody types
 	on for a while.
+
+test_hog_restart[keyboard|mouse]
+--------------------------------
+
+:Setup: As for test_hog[no-sci], with ``client/scripts/hog-device.bt``,
+	a keyboard, or ``hog-mouse.bt``, a mouse, on host1.
+
+:Steps:
+	1. As steps 1 to 7 of test_hog[no-sci], or test_hog_mouse.
+	2. Restart `bluetoothd` on host0, as ``systemctl restart bluetooth``
+	   would: stop it and start it again with the same configuration
+	   and state directory.
+	3. host0: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
+	4. host1 notifies the same reports again.
+
+:Expected:
+	1. As for test_hog[no-sci].
+	2. ``Device <host1 bdaddr> Connected: no``, then host0 connects to
+	   the HID device again on its own, as it is bonded and still
+	   advertising, and ``ServicesResolved: yes``.
+	3. ``Notify started``. The HID device does not report the
+	   notifications being enabled again, as it keeps them enabled for
+	   its bonded host.
+	4. Each report is notified to host0, in order.
-- 
2.56.1

