Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612269;
	b=3AmCfnAoWqmgCDlntvWtfbw2Ibfevg0tiqiRYxJS0hFMzHN4dHRgn6TDifRVXkBula2/
	 KzDXczvr4dB2JPBGnui2tpOTFOXX6TJv0f2jtNEnREmRSrutCk7RLz/AO0JdURUDxoaMc
	 nZrXi4HE6W2IjibS5vgn+Nmgkq72OGNpCTxT5Xx2uP8ezeUbbwHyNAaxC+HCVe4ExCHVX
	 ep7X3OyL8ko7RbQ3waEc0TORCTH+NcZTLL8r1p+kC6JpP+I2AIDZTCNjQAuaqDi1ByYpl
	 e6TlAKyYW2yv5BQIAzjQFZxA99m6z4p7KdlqUpH9BsqqZmbXSGgugkGTmC4cfOw6LKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dRn31JmNsXT8r2zcil9kdANQhon8I+azA3UyL3UuQVo=;
	b=us6t6q3643P2LrP2nf/CjK0tY5RYl7HSPqTIkrdkSRxBp3JrRFP3s4gfU/4ghWCJ3wbc
	 zdWvF2QmKAMeXkitCd/C6RsraecHBADjQLYuOaI9G43YCOjqXJ+OKKZmIS3cT/HlGMvWV
	 uz73oQzR7bdeje5ONsloYXHZMJmwDeNYnWU844zWGyaeinCo6GhIxrYElCIeoTIHIPYUb
	 UI/ZOEkWpAlhKva3BxCH4Z6puvlfwSM5QvoviK8pJmCZKxA02e9Xu5vZ9N9Y4WDgIH6f4
	 WnivHDVVyisiTul7zznVlgttJYQYgMqp33x8fQbNgDM0CINcMK26nBs5vO6ghA/SO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0MUrwgs;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47589606A33B
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47589606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0MUrwgs
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9a195718253so1050093241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 08:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612268; x=1798217068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dRn31JmNsXT8r2zcil9kdANQhon8I+azA3UyL3UuQVo=;
        b=g0MUrwgs9/wzKJj3nQUREP0vXaVXoKWzTF049USo5lkCCLPATw4dO1llip9fwhWwva
         dR+MQ2xRTO6RTVMNH/IMW+jDo3reU1kp2gzWp3VA2A8PVG5ZAEl7ytnt/8T4LY+VJAR7
         Yav76F7vhwFLoCb2J2QPLco3hTspwcmVLwOUexpTYuKRuyA5VekQPNle1I4KL/jtnEc5
         mXrqBaXxgXP70aMEyk+CSa+NT3/WNFoRzUWaMYDA2N6S5kgBm+t87HnWC3p8EDfi3ZN9
         tDvwcLv3Cx6h04M1X1ENjLt8+lNuwjgN78q4Iknvc1+EIOG4z7hXJpgOHuTjCwkka6B8
         eJbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612268; x=1798217068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dRn31JmNsXT8r2zcil9kdANQhon8I+azA3UyL3UuQVo=;
        b=dNfzQ7L+QbMJwy2XdvCEga4cm0xZuJ28xz9wAFLdwt6YKur5B1TwOJ6LglZGoAFQfx
         hwB3NZa+7L53pIYPv5T1bI9fG6wHs3Xr34WoDoddEemBXUy5FmS76cer79GSfGMcnkCx
         yKjaA9nJZQAoM13oOxbnwSYwIJvbN/Jph2s9CtNXd/hr1w+QWjpORonKtChOeaFS8lT8
         eOQXZ6AbqqS3Qjp5A6RsYg9gVkYZmilVTyQ1ZskZGV6KYAxsCqzW8e8UWBN9JYKic02m
         vk8GFdihlbjHqDbzCz/Cxr6eVlBy3l7Xl2NKDskvAbfhZXB9iSL3oDwm2+qo2LhvZBC5
         WhvQ==
X-Gm-Message-State: AB4q+uHOeo2/Gft7+pcv1kR6wu3ouhMRCUdh3ydLl7qsHwr22pIbujtU
	rykW2bqciz8k3i5xVLSqAx6gAnGfDKa7SmqpWYLbk8jR95TrrUBlRONZyHY9fG/c5uI=
X-Gm-Gg: AZFdTZcPwUqB7IO0kXf3unKl+gFm3I7mRm+htR/0H02sftOkC7axPDl99iYGU8cILO/
	lQb2X3XHLkHfjRzp4U0vZpRLcUnt5g+//49DVAcmfafgyiAIujy/W/GtW2FNT0zofB2/vh1uqbN
	RoV5lfxaIXj3OcB49/n7nxKbOOc+d3fttPaxuzrvl/jHnbIITAMezGVIDNNKINd4eooCTeH9PAn
	B2/mgahTy57YeQNCPDE/25uyuak9Woh1E+Bn9F8fKhacD44Rpoy7STezPXk4oKmI2n5mij5VdLQ
	1nASgL0egeiJLU3/Ay73cD3KDKowkw49pK9A/WnLiqXp/egPJxj0Yh6ZOLdunt/EHQ+Xwfjodcn
	+1GeXfpiWI0zobqOo948RpAa2PqCKW1WlJUFAj1fIwddcz3xrDzjCJ3tni3cKs1DW4kEv7cU5SH
	YuNluNnME2H2igL/dYS6FBoBGlnmHNAGJeFV6zbRMxEG2swQCSJnqFdcINoVnh/F4bu2GvNqSH+
	jzcZZ+s/uShya6ySbeFGinA1djeXXPA32xsD5HX6ZvD9J00lhOhayAvhDnq7SAS6YvbNJQRg0mZ
	8yVytmK1MFTy7WahylOgHUUTZoEwyBAKVUw3VjQOIZlYU8U//kAt4oCb4iPtRXA60jntkp9y0BN
	a3fEDjAzoKNvkh3yZtJrvWd4c86svcSedrHkzFWnCLWpoc7dwy7HJPZfAgxEnp5HvdQS1ghxW5L
	nm
X-Received: by 2002:a05:6102:2906:b0:7d0:6f1c:b3fc with SMTP id ada2fe7eead31-7dd6bd42700mr3153793137.0.1797612268244;
        Fri, 18 Dec 2026 08:44:28 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd7b1be82csm950769137.1.2026.12.18.08.44.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:44:27 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 2/4] device: Probe broadcast announcements after service resolution
Date: Fri, 18 Dec 2026 11:44:14 -0500
Message-ID: <20261218164416.2030520-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218164416.2030520-1-luiz.dentz@gmail.com>
References: <20261218164416.2030520-1-luiz.dentz@gmail.com>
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

A receiver that has already resolved the services of a unicast
peer ignores its Broadcast Audio Announcement when the peer starts
broadcasting. As a result no BIS transports appear.

Probe the announcement from Service Data even after SDP or GATT
resolution since neither can discover this advertising-only service.

Fixes: c7850975b0d0 ("bap: Add support for BAP broadcast sink")

Assisted-by: OpenCode:gpt-6.3-astra
---
 src/device.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/src/device.c b/src/device.c
index 2d385ed04404..0216a02b8960 100644
--- a/src/device.c
+++ b/src/device.c
@@ -2569,7 +2569,6 @@ static void add_service_data(void *data, void *user_data)
 	struct eir_sd *sd = data;
 	struct btd_device *dev = user_data;
 	bt_uuid_t uuid;
-	struct queue *q;
 
 	if (bt_string_to_uuid(&uuid, sd->uuid) < 0)
 		return;
@@ -2577,10 +2576,19 @@ static void add_service_data(void *data, void *user_data)
 	if (!bt_ad_add_service_data(dev->ad, &uuid, sd->data, sd->data_len))
 		return;
 
-	q = queue_new();
-	queue_push_tail(q, sd->uuid);
-	device_add_eir_uuids(dev, q);
-	queue_destroy(q, NULL);
+	if (dev->bredr_state.svc_resolved || dev->le_state.svc_resolved) {
+		/* Broadcast Audio Announcements are only advertised, so
+		 * resolving SDP or GATT services cannot discover them.
+		 */
+		if (!bt_uuid_strcmp(sd->uuid, BCAA_SERVICE_UUID))
+			btd_device_add_uuid(dev, sd->uuid);
+	} else {
+		struct queue *q = queue_new();
+
+		queue_push_tail(q, sd->uuid);
+		device_add_eir_uuids(dev, q);
+		queue_destroy(q, NULL);
+	}
 
 	g_dbus_emit_property_changed(dbus_conn, dev->path,
 					DEVICE_INTERFACE, "ServiceData");
-- 
2.56.1

