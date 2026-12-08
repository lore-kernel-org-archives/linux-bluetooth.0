Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736509;
	b=JrkFqk6sKM781D3ckp7f1EJHvwiEklZlZq1na55a3trhkzc089uJ8rLt+tzWpSpHhF1U
	 M+ip4wfS4NPJK8zATz9725CJlL9o2miZxVowcwYMah2p0x6prwlB9cXB53RGNyH5w3EOs
	 pFIJvCgf+0Qh2ckel4P/wMStJs+ZWxa2bCbd4pRAoWzG7RGSVpm+6cyZsRVVwjEpnO4zP
	 IwMD3yFexW33n1sAdoMaqcBJ80qt+bc8vpxzHExY4Y6g56cJv1+bIKtx13imu+vLkPvTz
	 banbDy4OWWtGnDI357vmg/nb8AK9rWETRFaB1Rfr6BXjDYAnAdTEPYY5BM4dl/wIEWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lfaKm0GL0s/bLtG8+mEacYq/TDdqe6UYG5BwJ9JpsSg=;
	b=n2iHc9s5JssfzKU+wcua4VIIrHMzm33KOQQ6gwKD/jqqoVk/VGt/SYm8eyamF9VTOPMs
	 XLiJuJKwaj9i1h9opoCQq1Rov82XkwFrNddgTprLTbgzJ6q5hYi+ILY5+i4jztfPaOmiY
	 BFU0pilbRvudM/L6Bye7Jjb+SZfgu6mB9+tDE1dazKaWadKbY6E5SHi8IG10dPtUcYVs5
	 E0Ix2/vsFpKfA3vwLj9TWe1zcpe3igFMQR7he+Cm2Pp7RcXfOKjMaKAFuhp3L8KzsenKn
	 AA1hgO/ez+o/2SrsfDtlQBBMN8YmtfyYNDU7MOKqDyq6JBdoSjkEFDHpibH5o6SCFlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=udRDcLd2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57539606A32F
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57539606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=udRDcLd2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb61185057so26012965e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736508; x=1797341308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lfaKm0GL0s/bLtG8+mEacYq/TDdqe6UYG5BwJ9JpsSg=;
        b=udRDcLd2o9Ee9pmNzFRSh9wa7F8Z16+DmxkGqmmLvLm7Kk1hY/96z9RS1MsYwRYfbD
         LGdBWmwW6xM5ebCm0VZ2TugtZovLNb/iRMu597gCpE6XjJPY7d1UwW1n/vAw22UbivIS
         WpVEbn0hhDUS+BlJrXPWe/bPMRmZI18uzopj0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736508; x=1797341308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lfaKm0GL0s/bLtG8+mEacYq/TDdqe6UYG5BwJ9JpsSg=;
        b=1UlMPMXTpIoOE9yd4lbD7Gt50LpxU4N+S6FZu7RMwwbMNZ8RZ1Jdx9TGjPjHA1pBhR
         t3UKQMGffj0n6Yzb7a7liiluYf/XnOVoXWf9SawKmrdrtAoCQIqXDhcZ899Xw65Y/fgJ
         E3Q6/HbXWgrbIZ/HwifkQvKzPXHpdP1Gz8yHxzmRnvW61ZZRdtcpNEyi59/+gxeXWZiJ
         gzE8oHaY49AalnbC1PQQi3EVsQkQDCU2ExMQ5dxDm3Wtg4wQVbkKqWRDePoYVuCBAL6n
         M2X0skB3yCJudgHgSvjogB/vIiCYK1ggrEcYt42RG16XJPKUwSRVlEvsq4h/iHFBBv+b
         C0rg==
X-Gm-Message-State: APuU4Z8RrQXr+3YjpPbNMQ9TH/vlC8WPb+yPoh0+aQdkWREfFdNktwQ5
	tXxAy8tSNsKZUNNeXO9nQzdVvPE/DrcyBg2rEmb986e2FHTbzFBFEB2nyrtaMXiRDHxiSoVhYDl
	7u9Tj9qM=
X-Gm-Gg: AZFdTZfo+4hBQcyT9Zp6zTZtXtOKbNP/oivCutZ1O5Omt4UQcVBbgC9Ifk46LHX/rWZ
	3HlTaMoOktvQvDFRD1rWKnIMIz3Jr7hip9EAkoFBRTSyJtu1Ykl9ecG2A1pjiheDK5C9kwipdEJ
	JAajSTv1sZTK/aU5Kyf2kLBpns3L+RJyh5Fa4cvNbiMeAFn0+XpQbFyYwIeLtdm1P5OIUv9Jshz
	uXWT6bn5O9a4NKQzn3XLE7XjKIvzAFycVwcZvnPFWBkDaOECnlctPDY0rZZjtu1cfi2OIuJryE/
	8yJDTFOx5Y4/EGTuTkLF5t6v/4hxa+ZaGOY/KnUyGu6J0CBD5aaPsTA7bAB7JwwgxGJcHci0qbP
	U636AqXUQtJhdv5BcolP00UHW4TrxUN+FhcSqrCDZkbMPReg/kufkmIVH+aLf67mze8At5/xRY3
	xkpYGLdxKCEoUOIRvq0tM+cNe31VruRVg+FbR719Xmcfaqj2bv1ao37yzEdG7H/gK+Vl/eAVrzV
	IhUG2om+5e4Gdv6M0Cei8iRRxZPW8GLyKoNnUJ0iWLnbaZBHtsjEqsinqYznNIMegVwUGs1tLU4
	GDQB4Y7n2q4657vsEha53z6OTvXsHph6ugUwrC4+h9ZV+pUvRBVRJRYijwbgc7ruUA==
X-Received: by 2002:a05:600c:4743:b0:4bb:c9f8:adc with SMTP id 5b1f17b1804b1-4bbeb6f0078mr263817195e9.1.1796736507382;
        Tue, 08 Dec 2026 05:28:27 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:27 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 7/9] device: Don't accept LE profiles over ATT on BR/EDR
Date: Tue,  8 Dec 2026 14:28:02 +0100
Message-ID: <20261208132804.1892773-8-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
References: <20261208132804.1892773-1-simon.mikuda@streamunlimited.com>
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

When ATT runs over BR/EDR, every profile accepts the GATT services found
on it, LE only ones included: BAP reads the PACs, VCP, MCP and BASS
attach, MCP creates a player and RAP a ChannelSounding1 interface for a
device without an LE link.

Skip the profiles of the LE bearer when ATT runs over BR/EDR.

Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/src/device.c b/src/device.c
index b1e7a35c6..0d6f2a4ce 100644
--- a/src/device.c
+++ b/src/device.c
@@ -4813,6 +4813,19 @@ static bool device_match_profile(struct btd_device *device,
 	return true;
 }
 
+static void device_accept_gatt_service(struct btd_device *device,
+						struct btd_service *service)
+{
+	struct btd_profile *profile = btd_service_get_profile(service);
+
+	/* A profile of the LE bearer doesn't run over ATT on BR/EDR */
+	if (profile->bearer == BTD_PROFILE_BEARER_LE &&
+			bt_att_get_link_type(device->att) == BT_ATT_BREDR)
+		return;
+
+	service_accept(service, btd_device_is_initiator(device));
+}
+
 static void add_gatt_service(struct gatt_db_attribute *attr, void *user_data)
 {
 	struct btd_device *device = user_data;
@@ -4852,7 +4865,7 @@ done:
 	}
 
 	/* Notify driver about the new connection */
-	service_accept(service, btd_device_is_initiator(device));
+	device_accept_gatt_service(device, service);
 }
 
 
@@ -4914,17 +4927,16 @@ static void device_add_gatt_services(struct btd_device *device)
 static void device_accept_gatt_profiles(struct btd_device *device)
 {
 	GSList *l;
-	bool initiator = btd_device_is_initiator(device);
 	GSList *services;
 
-	DBG("initiator %s", initiator ? "true" : "false");
+	DBG("initiator %s", btd_device_is_initiator(device) ? "true" : "false");
 
 	/* Accept in profile priority order */
 	services = g_slist_copy(device->services);
 	services = btd_profile_sort_list(services, get_service_profile, NULL);
 
 	for (l = services; l != NULL; l = g_slist_next(l))
-		service_accept(l->data, initiator);
+		device_accept_gatt_service(device, l->data);
 
 	g_slist_free(services);
 }
-- 
2.43.0

