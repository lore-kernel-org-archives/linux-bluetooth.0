Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736507;
	b=KA+qfJt8l4TMB6Jg/q5nnGH7ew3XFn4HPYvMdqtVGUMzFPqJOLNfHvE/G8IVAc4eyuSa
	 VwsT0H223mtNP19+C1vKegKGSm5Fd4hzQXQekWh0muHADCgggVaCFLsxpmOockj/D5+mp
	 P/5tbYX4Fgoq3ylH/LNQLTx3PZz8p0lMghdc4InnjaRsdLYSo3haphVLNBW5wuNkMsNmC
	 q/7N1oQLa3bQZYPJryGV7z/fUhSXqIpqPZ4rC5A7vtkvfqgk9AxYbXBCFit9XW4XnMe4S
	 zWZu7COKKKr0PwATfE77cWJrUKtDXlUV9L7kQwqSCopBqncP4aonzg/E4GR9gsu80pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0mAJQG8ulHT90AuRb4hTHoYK+0v5iUp9TI0hCYb+ozQ=;
	b=QZQA32pyjbtnFmd4uz/26roaB2TJDUZsMpkdseCoypnd14h397oWFMHkOq87ufAbRw+w
	 Q+SxSFJ6Og5zMRSL50PwDeUBvWA5Qga3e5rOcyz9SJxgRURrO7k6YKvt6zcBTSEC8Tzdo
	 2pBwuBcDai8+wdzmq4vR8YMdPAb2XN8qQb+zNW+rP+j3MG2VDe+gYUcDIROEQke8gIqjp
	 3XMhSMS4SwxZGKzrthtgp6R6mQ1PfrSn6GW3u7dPZQ8D2ZZqL3OaxYGMO4H/Pn5PqFMr0
	 yvK3glyd+AplLevjQjj2XhN/j/3+3+8cDirEwcRPcuLMnJOxsa5WRth/h2y7dqrRejg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=QrnJoGlW;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91485606A330
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91485606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=QrnJoGlW
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so33102525e9.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736506; x=1797341306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0mAJQG8ulHT90AuRb4hTHoYK+0v5iUp9TI0hCYb+ozQ=;
        b=QrnJoGlWGVUCboFSS5eUl02IV3JXdSApBDuXNWYnDIbTBgQCS7B8dLUNfW+f1eYCn1
         ZyDXoqgEi35g2P+P4fMKiZw92MGx4MHii5kDcQQvd34OK45ePuNKNo84Pjxrsvt8y7CE
         LCV+s56+emch3uoVQpyxD/9wy3z4K3llhP5t8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736506; x=1797341306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0mAJQG8ulHT90AuRb4hTHoYK+0v5iUp9TI0hCYb+ozQ=;
        b=1O6ASzfQ2CuzfixQu+Ab+PoxJS+JBKDc2LrrZYW/WSnQCGcKkWpX148PXISyhc3h1i
         mxe4nVJUbnCwp/rXeh4+wbtZfUZ4c0uM+r9LVpnZFl6MBKFwN9/whP4+I+o9JBQORlKt
         ubIWFz92svGJDAia37hFbASGtHqEzXnv+6NRQv0Xjomo4pkmqK6z6iEUbv2sCvdA7H2Y
         GWvAf4CkdA1DQ4LsXoHcWr8XRMbxRzZC9l3SrmT+0dQ7VtYGGHLhRoO8QRyFKtfx4xQF
         ODlGPLG4ixDtJJZ6tl/ssMEbL4wgEl5ogIcdJnQttvO9EFM73oHAjnRhYCCIMtLAoaq1
         pGSA==
X-Gm-Message-State: APuU4Z/QnziE0pbLT1rj/VLqJQhnVsWvwxSsMR17pXRO1yVstGxordFt
	VVJciSt3Vh/rihs4NX+PeZkXeuyorVPnwm6jaI9hsMtIc/mAuH0HIyUOzVeeJxGO6m89ZiY0lM+
	M9TxM9+M=
X-Gm-Gg: AZFdTZeJdIUK6IxNxqKQareSfwMqQXQQEz6PHWO2ToP+/RgYJaiXe9qTIRXEpbQuG2J
	UpOoaIvEsaXm4aw4xVnSk8U9wxxrcytpIXR8JQRDFJUjv9YYsvtbVJul24CXGniToSBvDTpYZwv
	AKAosOsb1EXghzaGJcJM4WK0t6fd7Er1mb+TAVmxfn2lL88S7y75aqImSlCVfsMuIiKzGgT0Xzn
	HTmED+o2PX2cgSHBr2eWrfXM6bgecsMJNyndRbXdpBJScpvWs/SFAHwvXLDKj6U2zrOtfkkbCxn
	Z6FHe5PDzbUX/HiQGtk7+BlvaG/TP8IG5UX7MDNNPlCU9V8E4Y6u0E8cHpiFgCIaTtdRq9a5EB/
	ZYOCdqU/pcTS8qUliMvvi98Ebm0p+WXjKt+QQPIwOK8qDSmZWjJF0xuWFOHoC0G85FgiVcPjIui
	TYvo3Mt61XWw6I+eLut79fcm1MqsVl93e+Fg4iwCk1yJuhU/SGfo++xDy95R3an08ZyQF+DgEE1
	k8xTQwHcJ6Gsn+QxjjS1YNTSeCc2PAFymj3HWPJ9oCVUk1PJMBv9pZFvvW5UADOP1W7uo9aS7Ct
	AyawwTl9fXPVT9pGswv6Fs3nkjLvh/vx0PposRceuPThSXJwS8WxFc1W/ZDvLK3ZEw==
X-Received: by 2002:a05:600c:4505:b0:4af:83ad:8f70 with SMTP id 5b1f17b1804b1-4bbeb8f8339mr279848645e9.35.1796736506051;
        Tue, 08 Dec 2026 05:28:26 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:25 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 5/9] gatt-client: Don't connect EATT on an ATT bearer over BR/EDR
Date: Tue,  8 Dec 2026 14:28:00 +0100
Message-ID: <20261208132804.1892773-6-simon.mikuda@streamunlimited.com>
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

With Channels set above 1, btd_gatt_client_eatt_connect() connects the
EATT channels to the device's LE address also when ATT runs over BR/EDR:

  EATT bt_io_connect(<addr>): connect to <addr>: Invalid argument (22)

Only connect EATT channels next to an ATT bearer over LE.

Fixes: 45219190617b ("gatt: Enable EATT bearer support")
Assisted-by: Claude:claude-opus-5-5
---
 src/gatt-client.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/src/gatt-client.c b/src/gatt-client.c
index 2d58ee2e5..449f85fc4 100644
--- a/src/gatt-client.c
+++ b/src/gatt-client.c
@@ -2361,6 +2361,10 @@ void btd_gatt_client_eatt_connect(struct btd_gatt_client *client)
 	if (bt_att_get_channels(att) == btd_opts.gatt_channels)
 		return;
 
+	/* EATT channels are connected over LE only */
+	if (bt_att_get_link_type(att) == BT_ATT_BREDR)
+		return;
+
 	ba2str(device_get_address(dev), addr);
 
 	for (i = bt_att_get_channels(att); i < btd_opts.gatt_channels; i++) {
-- 
2.43.0

