Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269611;
	b=DUuZ2KHZ/qpEhJxhSh+86PzZ7dVywxUgYfD6WxBP0OVwJW79ma8PRQj78TH4gMjLxiTm
	 uif+Eoezd5gjKGEeVklyqbL/0UGrR7cMwdeLyroe2iGENbMl4HSfvOzg/24wyskgaZJuf
	 TaarC/vJxVXt6xLtS1FAInB674bbDEkkG2i/6IG3kGQUjJjxbmJ7S0KJWHY9kqf6t8cGN
	 jA496mNJYC0GO46HW2WSVJLCh9mnB3052i2Q2UrpuncfiykmIa05clDV4t6NpyVLMYFaA
	 /p54hnyyaS/5fF51unXYpXfbBvt9fNSNiKjXk/IFIkm8VNTS0wsk7jPMp0KkQlpesrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
	b=ONbjLnbWSRlCNfQAlYQ+s6mZat/hSFWx8Xiz+75X42c1+Hd+U1/uuHfUhLVAF8cHBaji
	 5HurWtQIGFh4vBc1n18dPyrkZugSzf6+k9c4KT7Rbr/yiFiss7YxKCsJc2hEh+gIHmiup
	 BbGEkp+FcvSaGzzBnhSE8mYw+YcHg3qiTlce8BJeE2jUMptX5irVLLkHnjyvJeMkM8lAy
	 wrRdr4anzEZb2DfpRLEfElYEx/ivUHXSUpyCTqsWrbUnzA5K6u0J9PJKyzUmCEaO7Rgd1
	 +ua4T0ryJL3B2360CDONQqrRfWcJVaQzoukV/3/i1mHEnt11PA7+qr8xSPekdIIE0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9FawxIg;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A0FB606A697
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A0FB606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9FawxIg
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so989301241.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269609; x=1797874409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
        b=O9FawxIgr3A7JyM+mwMnG1KyKKq5n49bgaKvKbxr8rYurBrCtPSOPib9Pl4DXsRjMN
         fDTMgW1dnpbm4KKI7nQcAzL6fjGTMY0u2y8aJhZiYBYAKghM+0tSOfY94Ts3qZU2UC88
         7Thq/dEi4PR8jEYgBgB6czmZ9XgML3nwY2RuXJ/HJNrwlrY2RAAH3xt1QU62P0hQI6YB
         L7yhO2HmDDQLJeEM9595WoJPDul51qmO+fkBVQ77KEhSXyLhTH9LjRfHV8ZqzAtJIblM
         tKmnkaFvdlmbZLQ98pNGslTTDFoVYx0wPoyEqBSFM03qutg4RmVKZNDWaeWIDjyBivR1
         61VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269609; x=1797874409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NfEfB8kmEKtdFWkqK7UCbdt+dieuICLHjFV+AjJ6vdE=;
        b=kr3Wd8rky6ltFHFm1SAbkA5WG/kVkQc7wir3Cg2KPIAEiVJ/yZ0+We5VIAxQFJIqlf
         idiMTDjl0VkVIvefcSQ72NrME/TwcUCt/ZLM8KuK/rC2scoDk+3Makrf6Lw6w0aZ7soa
         pC+jEZ7eZAqDEQbjq0V7iK3FV/WC5VX5Vd/L5VGcOAfT1TWZP9YBGBAcS/9UXHGWj6cJ
         QIUYPMERtX0T/lHR9Y3APacaKVt9MjBijzR8Ladfa1AV5bKYX++gHHRFZ6tE+dgzLfJX
         gZKub2AmFC+DPNqMK0pOMz1Jy7Qib8MfsSt0afbZqLHwbqWVhks6wD1HGwbdb+bmd4mR
         u8Sw==
X-Gm-Message-State: AB4q+uFbhfAnEHhokmLAcmBUo+13+PyENyDTSguf3y5lc9jy6pUavafH
	Y6v5Eg8u/8lOzLBFfAZycsVKbYgVJ28M7GH0HpO7yMZ+NW3nQ+TRTzEcXi1AI80t
X-Gm-Gg: AZFdTZdzYbd7bQAHVvJz/bv0BPb8PEj9E1sxvOQakCHmCTPbHvRz7ucxgdBx8B6p2fc
	WjHiT5mGv60Ukf8kLcKUDbcZYeSVMyuqWG5S7yOpN5zs8cs//6DA/PGvSc9hwbvtP0kfWcxpJjc
	Fo32oKxfvQ2ZT3hUnG5r0QAmT8L6n6eLSIAhzZfJBxI9NpcUpTPA3Zn+hhHtwaT+avhGBh9Mbzy
	OXYSbH0JossQTflJ5iiJV57pgq4Vfmhcu09RMx0DCm7DYCfmR0BT5quupuQUZVLi9mUHoHUUHdW
	43gTUX8l5voTXeb3Yx2hyvFo31chkE/JyKjRV3oGePPQh8i1HeVU9slJKPetvCW56fKpCwlXxFu
	lsdOGUpPh0ZoVZIb3Gvbx45HXYIbOkq2OS3XRLqIwcVK29gfkhJy3p/v8yX4mPhWlsBYN81qoef
	q789caEwgmhRewH2ks/ACwLgY9xnIURR1ssp/H6ElTeCFI96QErRfMEf88UjdR/GVbJ8hNyFIQx
	6UAWkB5wz5aeIkl0+CRSpSupbpiVFCydjLclbNlVFSlFY6XGysBCMtlOTeXyqFksiamPpAA/Djo
	mPlpVIrwiqEMT+wqNwDJUzIHIPzJSnARREu35BbrZUwi7mubpuKJ4KyhEGiLZTqHB4ThbswKBGG
	4vDpcpmeGcMKcO5+qXrHol/h3jvxzaBiQ6iT6BgiLRhTqtAo2iSLnJVmPtxjxzMc/vj5y1JJ2XI
	/Y
X-Received: by 2002:a67:e7cc:0:b0:7db:21f1:67bd with SMTP id ada2fe7eead31-7db8e197954mr2940420137.36.1797269609350;
        Mon, 14 Dec 2026 09:33:29 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.28
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:28 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 29/39] doc/functional-hog: Document restart test case
Date: Mon, 14 Dec 2026 12:32:44 -0500
Message-ID: <20261214173255.1070867-30-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

