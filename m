Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005902;
	b=5KpkWkQTF9/NvdLNbJx3TWE7Ru++JIUKWMazsjfU6G7qaQvSPJ0ALFiYeBYBuAh/8uuJ
	 umlo+DVTIYjRzkKom4VSqIQHunHiiwilVi2TVUhgSRVO5jQAAE+DBY4ikQiWphdXm2LKb
	 1l2dDWIHlyfytJfKVZaod6P7RcZ+KJWKUTv0R+nNjgkF2XLcDvGhVeleAPIxkBQHjImdE
	 wwXvmN1eWEzWV62Hpxf9UAil6FvvVIhBVRJyn8F3+jCP8nG0ohIKidZ7+O2SHOaOmcvTt
	 H7gJKe8WLN3K+9BzI4P7jYEnI03bcYJxz2nNAuKndWNTIdG12ZurC6UjSiVIuGM/bFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZNrKcZ1CttBwzxAZfzTJHM3LFtoNBvMJqMtgskFF7IQ=;
	b=VwX5lM0FPH671AWQeU4iqN98t/QZY5O8sxF5qnXvqPhOj2gA8DA7R9JZVFxWPria+/kt
	 qkmCzP3h5rJIGXam3g57kJFLizTPpWVWCKlhhweYfoYFl1ezG+IYBWzdKOnggAX4wfQcE
	 5eC1SXbGLEYxU0jto4bg9wefX70ylB0cURGeArbeCm0fqMi3u1yockalnbPPRtVHBCxgm
	 LphgXJp7s0kzneAG4PJC3wE0yDhnzu4gQ6RBG69oDg0zxB8Ts0bfkPas01U4XjhDbG7Mz
	 8KzWEYzgh7FFq8IFD494acg5nz56H0P4tjpAE1F9R2MUnpMUgLFd0yd/PXczJkm02XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnfqcfN0;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED22606A68E
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED22606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnfqcfN0
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99e156fe905so585325241.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005901; x=1797610701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZNrKcZ1CttBwzxAZfzTJHM3LFtoNBvMJqMtgskFF7IQ=;
        b=fnfqcfN04H1jj98vYijXwWPvN5dQKhxtgL98teniuNYf9OrrimheD41XykWjCNYuPI
         7lQ6sNxEO3rnCQr9Jhb1cXKTjb5SsuAw/f1MF6Df2vU2Z2RKr4qJqW17E57GDJWnBYc6
         +05JGlf6njUOM/ygaAygJYbUs5SR7nrqQQxVikjrrmlgiCuHImTuZRPhrGH3qhtW7gDC
         9rQvIqpK+eXiT+S5aBCT8r8hB9r4JizCjlTIVycdOUyFtVWveBA1SkAhRIlEffnnxypo
         n8KSdX/w9cKYUvVo1juLUY3dwbCCOFNIleMdM9F+yl7abbtGJc/2Ji0Ij2NcYFKluVqz
         kwRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005901; x=1797610701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZNrKcZ1CttBwzxAZfzTJHM3LFtoNBvMJqMtgskFF7IQ=;
        b=RwF0OlJ4sBkEoMl1IGRzLrYRjNjmpKfTFBknzwDcq7qmjsKmLxmFwoZCQ3TjfOs4wD
         ++fFOgp0OPfkCHL8lDmbYJckhgr3aD1rIqo3Vl+v8CIMXgWnq/I6Bz2lG5LA0PU65/BO
         SXSo+7M1xLl75UTFEY/KGuRLOpk5kCkZmo7sNra/B1u3uQPStonIrdMZUFn1pDa+kdW1
         Yqm+UGgflOOplgBjbY1p94ToT3lKg1jC2YIarLzFXbB3Nln0kD/AuuA69psQlF0+PkLu
         mBuieR2I1kddJUIh9zHGx2KX5lPYM4eTa/Fk26i16Au1HSG3VYCQZUjo3YCwWwJ9adRC
         mRcw==
X-Gm-Message-State: AB4q+uGU9OTKut/a3vn/U5F9wtOeQ+eLaeFqXTmMFB+OfqIU0LrU71WY
	kKTvmOuRQ+MvgsmpcV1t8KgOmerDlokvs9AjobP5pDgEAqF1jTTFfh1HBwkFqtPt
X-Gm-Gg: AZFdTZedFO717jjPM8SLVfwBaMfbtSACCv4AQj+hDsbbW8dfqRRDEMecRMZPZFfzYOW
	nycixv92I2odx6JKDOrO3l0Cf5wi1w8a1w6u1NcDjVQ9iqjEcMT+VMZHP+t2u0AAHOfay15Ge7W
	HHJWgecYP2LCwB4qnQwazlwsfaX8ZMpHtGKd36d3pxkNR3zKpB0IThWMB/8yK9VABuS32uSMAeb
	QsTT+RezrJKFf7QXwmQAltJWLHPW7+m0vsJWqEdOFdhIPx3Zk6JOa5n2IPSJRyKn9m3a453brkw
	hJspHWgqapQQEyLLQbmZyI3F6hPGpjV0CWhwPr8u7A1dofmQoGlImMvIlHTym7OwTkvi1cMjHw8
	7EZBbSbpd9FfobmYWNPC16zvsWeV0fanu+ThxN/fSil9q8AZ5zArdl4Nmdjoi+ko8SxIpyMIgmH
	QqKt22olg5UQYow1PO+k7qYzck3jp0QMa5duvtpMvybx3RU7Sp7RW6WOIi5LvLhSEDU6KsH1+Dr
	AQIRuMjjO4kDTT8IGYwhvNwnhByJlHHR/8n53972Skj6rhJlq7zXwUyl+mBzYZqJr7ZPXkQUuQ/
	FmJxHb6GFxFwol7HV2p5c7vSOVMIMlOxNiPuM4a1EXMqEKGpooghgrvhYmGhYWNomgVmai97tH9
	7ZDm9MIyceSyQus5DXGR5YsFSvbm899thaaERfkDVG1niLQKxAHK9lWZdz0T3BWrUN5d95sS8fT
	YBdA==
X-Received: by 2002:a05:6102:c03:b0:7ba:b5ea:c4b8 with SMTP id ada2fe7eead31-7db77ee8301mr1401561137.1.1797005900801;
        Fri, 11 Dec 2026 08:18:20 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.20
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:20 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 35/39] doc/functional-bap: Document unicast with inquiry test case
Date: Fri, 11 Dec 2026 11:17:39 -0500
Message-ID: <20261211161743.4125097-36-luiz.dentz@gmail.com>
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

Describe a unicast stream of a dual-mode initiator running while it
inquires for, or is discovered over BR/EDR by, a third host.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 30c331c0ff4a..d71e5c344a65 100644
--- a/doc/functional-bap.rst
+++ b/doc/functional-bap.rst
@@ -306,6 +306,29 @@ test_bap_unicast_power_cycle
 	through the mgmt interface rather than **rfkill(8)**, as the
 	emulated controllers cannot be blocked.
 
+test_bap_unicast_inquiry[inquiry|inquiry-scan]
+----------------------------------------------
+
+:Setup: As in `UNICAST`_, except the initiator runs `bluetoothd`
+	without ``ControllerMode = le``, so it also uses BR/EDR, e.g. a
+	phone or computer, and a third host runs `bluetoothd` and
+	`bluetoothctl`, see **functional-gap(7)**.
+
+:Steps:
+	1. Pair the initiator with the acceptor, and acquire both
+	   transports.
+	2. With ``inquiry``: host2 runs ``client/scripts/gap-discoverable.bt``
+	   and the initiator ``scan bredr``. With ``inquiry-scan``: the
+	   initiator ``discoverable on`` and host2 runs
+	   ``client/scripts/scan-bredr.bt``.
+	3. Initiator: ``transport.show <transport>`` for both transports.
+
+:Expected:
+	1. Both transports move to ``State: active``.
+	2. With ``inquiry``, ``Device <host2 bdaddr>`` on the initiator.
+	   With ``inquiry-scan``, ``Device <initiator bdaddr>`` on host2.
+	3. Both transports are still ``State: active``.
+
 DUPLEX UNICAST
 ==============
 
-- 
2.56.1

