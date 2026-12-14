Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269604;
	b=ak73TtzvMAaJUqPgR0HR9q27VwolWlYUZsC8qMzyhwkGbekpCx51Mk69vRFE9wX0CU5L
	 +5v2ybUpOYVwBeHHbCPDejYb2CmddHfcSyIdebIlmJ1HaJ/vUDYeTRFd0yUZTjsiazYK7
	 yeB9mS9317EmBhVZtIuM5zADOj8U3Po/rg1qgAM5ZjOExfXYnI73OfkXd9POeoocVz6s0
	 vrIr80yuvB2ALGkhZHiqsd+Ine3Fed75vSMLyVoHTy9vmqGPf4i93X1mUmuL82DgWK9KC
	 uIrVWQIzlKhOVm3BAr3agon9wrA2QjH8Bo+aRR6TC+pEs70eU2s9FZVk+CZ5y5iLYjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FzWvmRLFJEzlDZLR7Opy7KSYCAKHWhWU/BSzDcz8q14=;
	b=JN3crEcBoyqYJVKEJYRyVr549ORKDTc55PeAk3fbK+pVEQVCNM6bQsCYGS70HIoAZxNY
	 yyblTNecIcuMYOqHUIyoBmGEfa8MPTv1hBmAtmRYKwnc5oRrHW1rHyx2PVft2NVzaUwN2
	 +NG3GHXDUEVtvFfXOFkB+ThoAbUfbHgw3aLkfEL5jCQzTL4hl4UWaQIuKz/SURc3ZmdBk
	 cjO1A7Qzm00tj7dfUqrLxJmTE5uGKsxVry4HbMdorhGaK93lK5RK/j9eZmFd9XrIHPUZX
	 kkAOGdguNTNREgCCir4XKMC+z4XHqv+sG0d5stLfQah01A/8i61AgwALEsg14+F+dxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0h34DV1s;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6916606A691
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6916606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0h34DV1s
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d2d18f1bf5so2116013137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269602; x=1797874402; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FzWvmRLFJEzlDZLR7Opy7KSYCAKHWhWU/BSzDcz8q14=;
        b=0h34DV1sEiPhAxYoUpqVGYJpXXuWVwfXoOZKBpCPahPz7urzA/w/wlk6KcUTC1Xv42
         5DKBt/sVHAdz5CIGkH5Ior2BoB4oUuv9EvVHKbhVSJH1eC1dq9IPNY6AkoTUGPuOnEj0
         mTP8n5J/laDD1GV9JFtzX1UgCG+4GnI+nLWswqdqsHrGTmJb9Vu2g7gzN5ZXKNAsY+w5
         3WSRhg1Os0/b7NGhxVcjkPfYbLdbMzZjU0q1Jk96xkCmtTCQy/dC/+vPzP2hKaJpq243
         Kd/RChi843A/zU6y9lPSc6sn2tbSDIO8NXWYmRF5P0Rp3iMVCp2hKbahfjJuzTM0ZOXC
         RNfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269602; x=1797874402;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FzWvmRLFJEzlDZLR7Opy7KSYCAKHWhWU/BSzDcz8q14=;
        b=0CwFL1bJ1USaFIu2foI749Sfs4PoZYg7JE5KoG4V1GKGtxR8nIn5KYLmN41Ae0/row
         y0kLwXtqItPfV9s+seZwMP7AMftwvMtrP1fJ1sdlImAjLpXNi2HxfWawPM2bM87XyYVH
         P9h8FQup9GGwRnMcluYjaah4AwDTdLMccI462djrly8w5a2WwZPVHzNeLYIjTxNoEJor
         3z7NPN2Al2jAyKFIg7GGCpBHxVjoO1I7D+qyBqN/9j6dbMWzqMKGqE72aVgeDsCUyJCc
         rx+cnEkrzmz4ZCmUn+RKdIcjto4gBhS+uT0xaSUNgFpawbeIeXzhJonG74Lu2SYJbSNJ
         nSqg==
X-Gm-Message-State: AB4q+uEP6CMrtB89etrMC9izUCO90kJwL6aiP1NbFGApEXZqIil4/bAj
	NqyobPXhSyO0GxwEvgVT+GeoYiO2nyXolBVbuo2KsyT0BQC5Qy8HQvMvZJbeyLcl
X-Gm-Gg: AZFdTZeufasAoWo4ybt2NyfesLaIzUj0qFAUgz39P3b2lyRLbHVJ7lqktlvefrVsjOb
	zR+Qh+uNV1TUkLpyk+UhmkIifCzJPlBDWQQNzFmxjDL3E4iSfv3MzyMvhessNWuKwxbEE/xqnTx
	/Y6xW3N9PULNy9bnfOMQ+PzbcJTNTbj4aCfbnbiLRt+wFmaBiDNDTjb5zeoLKVxMyxa8MWXKp7k
	UOcwvkIXInaAdKW2GeTpykLJZMp/8bIXud9OELOAS/BGzTsgP3HwUewPWJ4HyBgEYhGEx7HEbok
	xjE3N9FTqzBPpwBJGr5dxgI52RHRX26X4LqBez3wtP3orir8CxhvhIsMEz7GQtpSc9p0UrVjwW4
	j2jwkIrekNDwTx19pEFI2sJQIjQS+n86If2LUUg93pQpERUNbdDB9jyZVu5/dh4wgu62zkzrz4x
	SKLcL+MR+1B9mPRaFIOSmoh6QqFDnzoS7RXjAOgKRShoAHaWpfhnP9zw6tRAP24HetLq3CcXiV/
	q91iZbSal5Xt40/KfpGvpQs1/w4dEnHAtHj6DGK83rfyUcBh7hpxk20/G1drkQvnz8Qox6WrKcs
	+uFHgK4wD7CRgQiaY4OpZKHBT+TSSdtMyQ2Sf4IJ+HNM2S6+U8dJX3Yz3GdZgxTedpaPyLnD0fy
	v115ZExDhQWhzHyc0Rt0djBMVtrgazYEkDOJNbQxyqm9Q/9k2C1AkffM=
X-Received: by 2002:a67:e7cc:0:b0:7d2:b348:6355 with SMTP id ada2fe7eead31-7db8e1c387bmr3898850137.23.1797269601954;
        Mon, 14 Dec 2026 09:33:21 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:21 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 20/39] doc/functional-bap: Document unicast with HID test case
Date: Mon, 14 Dec 2026 12:32:35 -0500
Message-ID: <20261214173255.1070867-21-luiz.dentz@gmail.com>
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

Describe streaming to an acceptor while the initiator scans for, pairs
with and receives reports from a HoG keyboard.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-bap.rst | 52 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/doc/functional-bap.rst b/doc/functional-bap.rst
index 3ad6d00c9cae..00c6b928df97 100644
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

