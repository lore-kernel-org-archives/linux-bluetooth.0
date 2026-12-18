Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614715;
	b=uVQLj+42X9JPI9OB0Sc3xnjZ8Q3UBaSNC6U4pJcDWQvRFCDW6a3s1mijTSajIygCsXi3
	 ZMvz122H8Ht7FperQcuV+jiwqobcSUP5xPctxUiWFqcylg/+iDP/FniQilaDgYIqK+u65
	 qwqGJeEgrizMvdFoFflMN/iO8owvcrebKjYgjWSvjvFwT9zxP3oHE5kq1AStzj7rspSmx
	 SMT2DLudO86Cbu9Gfu386xrAFNarxXl1sEBn42GYcNO4cGbH70J9iG4CY4JXia+T8382n
	 89gz7s24//n/xmpHz2s4olRuBL9J4U8ju4gIpvwAPI/Qhy/5JjfJBJg6wdnoOtVabWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dRn31JmNsXT8r2zcil9kdANQhon8I+azA3UyL3UuQVo=;
	b=l4BxmzLYC5CVpNGuxWPLSe23eEvr6UYrYnFhf0DDriz5/uHlNYydQeCHJSqOMfbTNB+n
	 /rW6Aka+qiuUXb+8IDg54D8bf6CA9mbFAW1pSfbMJQKieA3Yoe6Hd+P2SUfzavYgPS5cR
	 WzKYYQCaegU+Kmd5VU7qY+tBuWVP2ohijVkQI9sdZqnmWFcnUv1oXe6Q7vew1RCliwoPe
	 IqDXqeaz0o8Yi2KW2vRTA4POw6gqHBdupn9JdYSDAP0pVVuM7DC+ziU1tpgKFxymwxYc5
	 QpzPZDvjXlhfV7H6k6Y1KZNwv84FYDGZwSOfskogdlb1PfYPucmWVzoK/jyZvo2mmsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wv2mfCii;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D2E606A337
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 17:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D2E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wv2mfCii
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7dd7d7a42dcso597675137.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 09:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614714; x=1798219514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dRn31JmNsXT8r2zcil9kdANQhon8I+azA3UyL3UuQVo=;
        b=wv2mfCii2kDMc2oVguTAJ7kdnRcsEhKaUHc4jyMRo3tq+yZrbzoYYUViNG55Sii2/T
         FlNBWEyWPq3aiS+KGANpE8EwPAXf8xhEszohaDg/tLmb42f4ejI5FRLHHKtntg4zNdQ7
         jm7g2n9YXKdeeHV+/N/wtzizE9ZnlNpHnYfvIEK3KVTisWHDkhynLUJ4Q1U3Im0TeLrF
         oMaUeEmIHZYJAFBRvK5UaecbW1O4thp/aiZZ+U9gKQVN5XXPxzzp1qFB+eEbCSscgve3
         5sjqw85mIfdBBsQ/8P/9N1xDKyeT9G3FrkdlmEuB8X+bNh87heT6vd19ck8vHt8ARnyN
         hm7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614714; x=1798219514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dRn31JmNsXT8r2zcil9kdANQhon8I+azA3UyL3UuQVo=;
        b=A+9WVYoRuR/8cCefLgBxyyv15te4PFbh5Jli9MGmxaPhyLH3cc+R5p5CXmEYbfpEBJ
         tSHLG36fLd0LU/h2cBoZEED+S1RgbV2xvuBigkvkwtw29lZ2DL93+KGbq8PvFLMWxJJa
         P6gJm3uL624LHa6O1jvUNUiNwd4FTZGoscUg7CZFOQEgzbfUG+4hD7+jCtdzZKBxa7ZE
         sm+/GzOOFov3lNV20pT22ZinHoLUHq6cBtsbLHhBYU/iyO04GO3EW7D4nTKpPk0+47LK
         lPh9ZKwjqN7rvgVkqa51fDIG12Y9IbakvYV+i9DR4UM/E98KctGUMovtXgnDBWWmy4D1
         HbpQ==
X-Gm-Message-State: AB4q+uHYSTfDYa6CgJDwnwmylt0vwUcSSjJKQAQP/R67yi/RyYxL7Viq
	e3bNAJUXpq38boPPP63ZwVQDDA91nVM7IwkMspnHGYHvhl6cNrOUS9W7adA5CB9d/KI=
X-Gm-Gg: AZFdTZfWSn6puEfvWhl3O4ShCfLqpWfGa65tO9v4Un4LGRlltR0nyw7L9Yu4xiuRPw2
	azI3DWnh1/S2OAbbrVipyonsvd5Kib/9EogjvLdKbXMwfNf/ZYtR+hT/0NqTOaaSH4Pqq/p5EOs
	3tx97xhI24/2AyAfDjsN+LJFW0fF9i+qK1JtvxF1uTOoOwjpnbi/CEmgVm8YQZQ4cWeezEbEKXL
	YnpmKMeRdzku6PaYoHNWOenIbKcbGlx5B4FreF/KpXkPsKNtc0QIPd8O+SMQliQoTmzl7qon0LB
	9a7TU7lLX3tRuKXeFRKo9FD+GhLdeNRFeT4t+XpOc6VCZ8fn7+sBdwqmVDa8921bWKurY3FoUqF
	yP6MEuLu4N4kRDGqBj7zLp7MoetKnTDEvWGAXysLZoK4/Qa56xC/XQsfK6JjeQZ08K+VHOMXtJt
	Uq/3gecJUS1G+KYL2o4I/TN9wJOAOeWoLw0bdv9dwOj4FMVyMvbQ5PJg+T5DVGEYKuSu6t7onGF
	QYk85QHWKRNkRFm7TiQ9crXsMawfp9fIc4JNG15FiHAh+1gxtsZOkT4no+qcQbiVwEq/NxzvhDM
	KGRXI7RHY+LhP0ih+5Nikz4/fPUIEsNFbDP8jeyjkNmeA9XhXw+QYh/bzv5eNoreszpviC4GMP9
	9tcltU+/NVlroJpKevqGPE28NkDy3RJquXlz5oUFxXVH5mCfwvAWxKWDJgAiK6iJf3PGltpdR9p
	RA
X-Received: by 2002:a05:6102:5122:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7dd6beced2cmr3294692137.5.1797614713864;
        Fri, 18 Dec 2026 09:25:13 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm3858860137.7.2026.12.18.09.25.13
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:25:13 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 2/5] device: Probe broadcast announcements after service resolution
Date: Fri, 18 Dec 2026 12:24:59 -0500
Message-ID: <20261218172502.2092634-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218172502.2092634-1-luiz.dentz@gmail.com>
References: <20261218172502.2092634-1-luiz.dentz@gmail.com>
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

