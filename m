Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005890;
	b=T1eJlQKZn8UjAg36JbwZCmYbQdmmXvP+ROw6rjnG4Ffn6cYWn3zVME2S5Yh8xKBeylfN
	 vF5MU2O8Ooee2CGiX0oR3KrRh1WDBBZvoJB0SZqVTa7EsXkP8RaGTlw7DnJifUNoQlUn+
	 lPJiP6Vc3/mFBuug6hHC2hlsAFZ5XjmGb0RZnn5qEaOuyTq2svESGsZPTsHjouhnXVvQF
	 ok4aK7mXtZn65YM5a7gEHGc7nQgAo6EdSdvmHUCNY+X+XdZm8xDXvuudMkXm37IBHi/PL
	 np39EuHoOfu0RC1Z+LbLJIx/EgjpM7mUXTBoLOuS1PJHs5ImEJWS/zXoxhQo+sb7iYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
	b=x9OOwcUXgL19QgF0gees2ihBkXy9mwj6aZOgzDg4N19FssvpCwXkfHHK8NJfWk5Qq+Ui
	 ZZcIxdF3vYOWlxAXgk2CmAlQ2c/DBszVMsID6gRXuGcU7yMQlIe3gov8T+DQbOMcX0s3K
	 Ns3Gi2hftVjyc2aio26h5fCqYUdG6Z0s0ELNhIL1JdHWEdG8gG+V2fdxaiNEuDtjhDFcv
	 fcYbb74hfCB8PSwsZ/uL1deYeAeXk5Lij01P/eeyEn514KwlabwRC2o/Lf2tTjwnuwYpr
	 HlmhwfBlemxTMqU2s1wCnDK159t0x9zmRYHVNf2l81RN5z5x15gDYsC34ZPWPiEPotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4qgYgWd;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44AF606A685
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44AF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U4qgYgWd
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7db39aa0479so492370137.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005889; x=1797610689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
        b=U4qgYgWdMa0M3YuqvicqlotpFrsSC9f5cpIxghdfx0w1hiYABhuLyThsgHiq1QlYMz
         4LeefM/CSwY3w35KkT0UWg9dZx43bOakUN3l+9YEQIhpDutOekysyyh0tMHuboBrZ34R
         QENZmX4fQhMzcvAZJr8LJ22KoFVrvIydCx4HcmdsyB/vkm5JqfYOx2e7u24Y4KZsULv1
         KkxXiyfH/jFONhIUvf6tMQbfbkAwt1oTwVg9fGH2UVlCt4TOraIS5mU7v7LZI/zXuZDb
         HTHdMVBDN2Y+c/9rVnAn8VGkeRe38B/U6gohL+BcjLVcVYgwG9kprVX2UJd5+whC/ZiK
         Csjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005889; x=1797610689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r64VneWyTwUYQTYXdQ1Q8Hm4iWamVnJ7+sIMZyqR0Cg=;
        b=IG9FPxhaq7JgrXG4ObyaFddc7N9bijsLLmsFTpAKXX0yky6uAb1SwM/u3gp5JXETV7
         sX2UEXvNS9I++qXthEdMTy/UJZAdxnkqvpIx+P8JA3mPiqftLGW4Nbgx0LoLaM4S4DBK
         fPyioRy2HCgE1QiVCxY+G7TdfMuOsQIRJ7qatFxQNNMhT4EV+DppEZN1G0cFPM3HvHsv
         2z4nOVO+wZk0ecuN+KyScK1cThG6HGUNZ+qkjFjuSg9qsXbSlUulbP76V1MjXpgfj0V7
         pjgRgg0XtD0YRN1MWGF+1mCiRl0z5gDd8pBtpQhbRg7Fc198JRTgE0Y1eNP4Ev3P9wU4
         jxnQ==
X-Gm-Message-State: AB4q+uFu/prHuWhI/ZOK+IMvwOW1wZkTbS0BIx6K7g7JMraopv2Fmt/z
	KQegid9RiMvj8A0kN3C8wA9W1H3/oXJPH1kjTx7hraBFdCqkKfTK2VoPlW3mgVoJ
X-Gm-Gg: AZFdTZdPfN+GFakSiOr+IgCmhJj2ayi6wzrVCjpluRxlVun88+ThDIjZF1tRGMWxZov
	GLTo3W1jfNI0LKh49sIqRnPFeFlKQM3UEYW7tigPJummhoCF+heplmwyqja3BZ1s4spyYUUVPnI
	5DAL4ewuvGTqwypBjSnjrOh6GwAmha+u08UbqPVLWIAPDjsIlHlS9bPR/6memhlVpH/hw+r1IVE
	Zu/RLO7uZYrWCLoov0Mwit7kj0JT2fuOhad1M6RwwJuoIprgWYGKK5yKlJxEP/TAEm+pbiKHSFC
	AH42fs//b7XDuDQ2kmZc87//5U67J/QtmZ1FMS5cXSbM02XtfPv6KLxAIHptoCu7smCTsPKkR+L
	kc34TJKzS+F0WTtGBqwawzuDoUgmsIdHP8jl7n3pTqqLQldPygfclOM8dXJcs3x7RrPti0PX1f4
	gwuirKFRcttijR3xpIV1kJXZEA0wSG6U3RSKQ1cSs75jW3yKDD0Kfa0W60EdfZvi9WfSf6/t+qr
	0wj6hnv4/MSWIJV6vwdx+eeGI2I9ftNUeiAQWLHNKckGmSsuN/tAUujcfCYg/fwOx8BKi38uf1A
	BtvbrL6nNCdtGMJCB/4fLQ8BIaVSEHFoRwSFPvNKWhJ4XMSRbfXnvj9mmWkf0o3o3ZTRsxaGJnt
	us7kr+6ljWcHSii6J0Db4uAwBvA4Bm9i3hIwwe7rJE7uzEWHTM1+dIkE4EwHi7mC3olsL5YW8QG
	WQ
X-Received: by 2002:a05:6102:5806:b0:798:24e8:23f4 with SMTP id ada2fe7eead31-7db784fa561mr1148205137.7.1797005888701;
        Fri, 11 Dec 2026 08:18:08 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.08
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:08 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 20/39] doc/functional-bap: Document unicast with HID test case
Date: Fri, 11 Dec 2026 11:17:24 -0500
Message-ID: <20261211161743.4125097-21-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

Describe streaming to an acceptor while the initiator scans for, pairs
with and receives reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 52 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 7d3bef9532a1..b355a12d38a0 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -212,6 +212,58 @@ test_bap_unicast_disconnect_initiator
 
 :Expected: As for test_bap_unicast_disconnect_acceptor.
 
+UNICAST WITH HID
+================
+
+Three hosts: an initiator streaming to an acceptor, as in `UNICAST`_,
+while it also scans for and pairs with a HoG keyboard, as in
+**functional-hog(7)**:
+
+.. code-block::
+
+	+------------------------+                 +------------------------+
+	| host0                  |      LE ACL     | host1                  |
+	| initiator, HID host    | --------------> | acceptor               |
+	| bap-source-lc3.bt      |  CIS 0, CIS 1   | bap-sink-lc3.bt        |
+	|                        | ==============> |                        |
+	|                        |                 +------------------------+
+	|                        |      LE ACL     +------------------------+
+	|                        | --------------> | host2                  |
+	|                        |   GATT (HIDS)   | HID device             |
+	|                        | <============== | hog-device.bt          |
+	+------------------------+                 +------------------------+
+
+	--> connection is initiated by      ==> data flows towards
+
+host0 runs `bluetoothd` with ``ExportClaimedServices = read-write`` in
+the ``[GATT]`` section, as for the HID host of **functional-hog(7)**.
+
+test_bap_unicast_hog
+--------------------
+
+:Setup: As above.
+
+:Steps:
+	1. Pair the initiator with the acceptor, and acquire both
+	   transports, as in test_bap_unicast_transport_acquire.
+	2. host2: start `bluetoothctl` with ``client/scripts/hog-device.bt``.
+	3. Initiator: ``scan on``, then ``pair <host2 bdaddr>`` once found,
+	   while streaming.
+	4. Initiator: ``gatt.select-attribute 2a4d`` and ``gatt.notify on``.
+	5. host2: notify the keyboard reports of test_hog[no-sci].
+	6. Initiator: ``transport.show <transport>`` for both transports.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. ``Application registered`` on host2.
+	3. ``Pairing successful`` and ``ServicesResolved: yes``.
+	4. ``Notify started``.
+	5. Each report is notified to the initiator, in order.
+	6. Both transports are still ``State: active``.
+
+:Notes: Checks scanning, connecting a second device and HID traffic
+	run alongside an established CIS stream without disturbing it.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

