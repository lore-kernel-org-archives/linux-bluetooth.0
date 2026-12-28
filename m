Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452880;
	b=OID5e7btjB4KldhQH9d42iH9oHGIQ5FFc4X/U5YR4nuNs1CRKX1c9mDQVqVQ3mXr3TOe
	 X4/9GnvhGgU1oUhoQpFfLuyDeUhk4A996yoXd8GpLtgFxQ3l4p6lJ1mYZ4IGnOi26MyfE
	 QUEpw6qDaUCwMx8nzE62GzCbcZ5/tpSVpHvGeTjCNMwhdKn+pdpkTfNib1ifzRMFnkvH/
	 5hx0p3Lczsd01g34TjP4WV1vZL+d3qaIpNEb8nlo3Be8U0jJJzHbZPiSUnjFTV0F3XZC9
	 lCOyJFYR1AtdT+l8IWSPfiv8iRImx+pRVodhmDxTN3XnsM2xndwVjmW5kbYkE163bBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=L//nJtO+tugzhknH2OSPhoS6x93iiUs1AqlOh9P+jkw=;
	b=wV5FHB51qcJawDRErnDpZoAbWfDUfzaeuwT/BV4snretlTvvGA2sgZldCO4f/Ds/Alj0
	 oEGHIshmQRePfkdsZmDGt9U2rc2yISE9yZJfEfue1Z8RIqXva2p3JqqhZ5/Js5Myk6v9u
	 ASgIWsjyWP9ZftKgnopD8UyBaTyisy8DJSuhhWi4FEMz9eZP6n4KQ6f/2aYJwtBo/QWnY
	 KHXtkjlbu64OH7uIiwesm2D4yJC4NTVni8s32ExVgi9F03/I5MrwwfSG/Dnq6zPhlgrgZ
	 2RyTF92/wiWL6cWCx328JMDSOBVylCUzwbnUzyMGPd7NS/C3T4eM/lGnZXmp/v5SZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8GKGSNt;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8678606A68E
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 10:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8678606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8GKGSNt
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c59da68672dso813193166b.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 02:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798452878; x=1799057678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L//nJtO+tugzhknH2OSPhoS6x93iiUs1AqlOh9P+jkw=;
        b=h8GKGSNtONKTy2irg6nIt5cYKAjSkp6JOtPCf/r67WrECHG8fBVEcEWhfNXHylCC0D
         WKIIpPP1YDu8CnqCQgbxW4lNjdQSpbyaQqD2U+f9VnuR9/fFQr5mWyCUYxY25duGw3po
         jNn2xa7+TxMu8GV/ONds5ukuZGDbo+n6kWvjsyoH3gWw9Qbr27/RjFYL/NM4jE62MLKf
         8EaZVJlYC3KMD5cwu/jDQGD2tyc1Dlt2l5S78YpgYZ68TEw68TxHLEBpN5TLDX0H2hqz
         XXHZrgR89p/SKuOHGi8LGj7LIKAhaNZN3lcmEu5az1AEgkzVw6u1BT19ElpAvQ/Xo3xu
         KVQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452878; x=1799057678;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L//nJtO+tugzhknH2OSPhoS6x93iiUs1AqlOh9P+jkw=;
        b=g30W/VMQTtMayEG0k68zGTWJo5sii1Q2qtZGAApFhwmir8Jcesxw2h7h250i2t/nAD
         9mH/Cxc9+qifPGdKokyQgGeJUi7MKf1bAgg0qvH7krfzilk+f1oeSb5Tn0/vnMZDBe/a
         OIDYNR72Siz7+34uw9oEYqf/BEoeZdoTJHZtXjPp9CnBgiC+KHzLPSVRCXLlkzzCn+Za
         yjUkku8z1hmdgmb7j/XS/C42sjbW69gN3egVOdCnbcV1VyiRueZ9cdthoQFSlcdLMltI
         ep9BLajNejfEIMPZUlLvvB/miCnYQhTGiUUua8WfpsWlgH7dTJvOUxSZc8XQEPy6H/B8
         Ntrg==
X-Gm-Message-State: AB4q+uFmOnsGNHIfgSdU7gIa0ZmWR7qU8GAPD4AU5MsSbupuW+XfBm6/
	QnFJa4Y6oL0tLXnlKEEq3AEdqgvdUzg5mwSRhqNnIcdEopkS5ndVnqalcJeWn7BJ
X-Gm-Gg: AZFdTZfzNN0Hja2p/jZHqUbXCGOfxaSbG9w7PKQbRnnaZ8JcMOtyH4g44YmV9Tky0Jk
	q3zBlwPATvavf1APdDE0CU2xwls2jCupTkfyNqASM41EfEhUjpjM4UxMY3Dgb2Dp8L4H4q4Ue7d
	8MCuGQaRB9DK5gHgxfgIpxAH0j2viPHBY+3uHXpgZKMurAoDebOU/ifkchDUOGEfuNt6UWWpmD7
	RplWcU5veLVKTBCSK8nFhTU4DrF6Om+vIfIkCB80yZtDWNZeGBGnbRtHhs/flLJKjKD2MmZTHJN
	HIsSQc5Cy6GWAXCQVUUz59OMSaxw02ufnNnmThqlWKU0S6EY2frJwIhtZk7l4O8i8x00Bt+EP4r
	6SkGdwrtElRvIQqsDOPA7lvw4VpcwjZ9gHoeBsWQj07V2FZ3kEfNmrOhFTnPJBTae1eum7Iql/B
	KrE6F0+APlecZerPZkLVtTs5BsICF9QsZeyle1rcM4O2j0BCcXH18LLqbTDZ7Dq1Nls+PrhDUJL
	EUrl8iFs0z2BROMwDI4bsOb396pC6iLqLpclwEtyy6pyZWsmUL1FG6h2tvkhDFtlA3wm05Ft+ht
	D+x7OyM5K2+q/IcHBtlCI49vYDGhUkY/rGGSja8bloNeulpgcCzMCO4AkuS3ijg/6vwkgopUAr+
	mGCuTzwwCAjg=
X-Received: by 2002:a17:907:d405:b0:c55:90dd:4ab9 with SMTP id a640c23a62f3a-c59ea5fc976mr1095208666b.5.1798452877850;
        Mon, 28 Dec 2026 02:14:37 -0800 (PST)
Received: from andromeda (h-155-4-132-88.NA.cust.bahnhof.se. [155.4.132.88])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm752844266b.62.2026.12.28.02.14.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:14:37 -0800 (PST)
From: =?UTF-8?q?August=20H=C3=B6gbom?= <august.hogbom@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	=?UTF-8?q?August=20H=C3=B6gbom?= <august.hogbom@gmail.com>
Subject: [PATCH 2/2] device: Store GATT database on disconnect
Date: Mon, 28 Dec 2026 11:14:26 +0100
Message-ID: <20261228101426.343515-2-august.hogbom@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228101426.343515-1-august.hogbom@gmail.com>
References: <20261228101426.343515-1-august.hogbom@gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GATT cache is written when service discovery completes, before HoG
has read and cached the Report Map in the GATT database. Save it again
when the ATT link is disconnected, so values cached by profiles while
connected are persisted to the cache file.

This is needed for devices that only serve their Report Map during
pairing: the first cache write happens too early, and without the value
on disk a bluetoothd restart leaves HoG unable to create the uHID device
on reconnect.

Link: https://github.com/bluez/bluez/issues/2939
Assisted-by: OpenCode:deepseek-flash
Signed-off-by: August Högbom <august.hogbom@gmail.com>
---
 src/device.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/src/device.c b/src/device.c
index 062c99011..63624de31 100644
--- a/src/device.c
+++ b/src/device.c
@@ -6420,6 +6420,12 @@ static void att_disconnected_cb(int err, void *user_data)
 
 	DBG("%s (%d)", strerror(err), err);
 
+	/*
+	 * Persist the GATT database now that profiles have had a chance to
+	 * cache static values while connected (e.g. the HoG Report Map).
+	 */
+	store_gatt_db(device);
+
 	g_slist_foreach(device->services, disconnect_gatt_service, NULL);
 
 	btd_gatt_client_disconnected(device->client_dbus);
-- 
2.56.1

