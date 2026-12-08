Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736507;
	b=BM2DQDJksmZxKe+rvX0qQqs+aMusd3EwxCFPP8BSqSSKx7lZuW234su8kysSQwZT+hEZ
	 RyyUyP44RlxFz9yzo1OfJf7vOfIf28qFT1XxrWj8OVJuXo5rA9MaeoO0Hscdctn9iVlg7
	 QPWXamSF12avYAdSjp9gXSEXsVP8pljt75/qsD0hYwHt5RGNPYh/7U57nuzdJKPbzSc/+
	 l25kJw/NI5c3giCGrTSi1ILMYAygL2VC2gcd+v5/drWNC+b/YCoPjuOB8eW5aMLfohKeO
	 EYixEeaAgRiLnhAcZJAjrmGp5teCW9vFDqcGfQnSbbaDPyhZsmRluyxDdOfWn9wLXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K1w+KrIqFTT0v7ZWv3/2BCSQJRFrNh1/mY/QKu0ij3M=;
	b=Y28xZz8wPI9Ml4NTMxJK72RwYRBXV/1wvJfrKqzQ3JODkrZVMorqAN5K10dbMloCrjq7
	 H8TMHREzarLFhhx9yUgiO3+TSf3wkv1zr/ptf3lHTSfkOPE11IpWqMPRe76Q6zHl5hIDG
	 YP0GPWv9UKvYIYZszYwBywGNdoe6vnz+3JzmkJKDNXewFFRyf4ZXTn/aueQX9btjoJzHR
	 dTtAZIzYiDA3MJnvOmdEwL28Y+ClTUrDxUdzZYxGCQ97TeY8OjjRukzMCsrcYwXapwVRl
	 fd9hOQD6bDR2a3zavQn7+/mX7ckphGxqsqwz6D+pSRgoOn3b6WWGEeaUoSsVS334HwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=qb+VBIf9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377BC606A681
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 13:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377BC606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=qb+VBIf9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so7407965e9.1
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 05:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796736505; x=1797341305; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1w+KrIqFTT0v7ZWv3/2BCSQJRFrNh1/mY/QKu0ij3M=;
        b=qb+VBIf9mktAsaXgk6WFB6lVScJdRysfitxCZSI2ZLuohcKnI5QR91Wz2AjMehkFm1
         H0rt9neQVoq46s99Ylbj9FjVUGdbZ8VYWYRXiUA7bFGp7INOiTzVNlvAlWq6qJtAaNo8
         fgtHqjpoH3tDGI9so1polz3XvRH9WtXcO4TfU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736505; x=1797341305;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1w+KrIqFTT0v7ZWv3/2BCSQJRFrNh1/mY/QKu0ij3M=;
        b=F8uIIN9s0HpsBnosiDtR+5XzmhS2N3zUVdATQQtr39LUHPPvfxtoDUwCpKRD9YXoMH
         NRLk/xoc0hMeJ1P9xK9oXnd5kdyUdQL8+a85Ld1IuA6OQtSPNkA9BfpqbvPc1sMIKuZj
         OPU8+v+5kVT/Z05vh4gIvbHa8AF8hhB1essEYwwkHmEHuvfcjPmU4OAKxJEeWDdIe0GX
         StFF04ZZYSWa9CMcMMODBzIsjp4qLZZZwDZ3U4GokZa2+dhVaFaMw3NuuO7mVZeFfwvM
         +BwOI2eWGmiJcJImZgI2USe+csNEtRZg/XZT8F0Rwqy279PlJYSnX9FVG4F/A9s4ryWB
         fhgQ==
X-Gm-Message-State: APuU4Z/7zzk7DeMm1Pd6EVUl8yOks6lgG/zqp+NESiWDXwEiVP6HbZ+Q
	MKVKJ7QOwJuXSxqvwkuzr6VcDVFbFY7bXh5PkKHFRXeQ3FB342JzoYq1Q5WrWf6UJy29Is0N4Cq
	UJTx/SFw=
X-Gm-Gg: AZFdTZe0rLq+IM6lbaltaDV38ysPcwIclSxxJLjG6jHhi05UTyVk/60zE26ARZZ4peY
	tlPwK0/+xZPCagyhTwMdZ4/YYe9ZPdIkoyuTJnGfzgp8pMvjiDRxLE+puSTWZER40V+mzzZW9cj
	wZTqYqKaAAUf7cKH38nbuckJecfwb8rSwzeTV4Q8K+DwW8302hKd2fRiZ/5q93wG1tR6h9lI21L
	ZHIsCtlHrM16hFtjEKzCn5uZR6qhaVmHMZFwk9qwUX4o6RQzvAzWwdv9IgPXRGhPW5g4CTyFeTq
	qj8tXdsUEXVhB+jSluhJWuQPqpd+tDkIfTT8fLtXI+ORX7bSBQGpBqft0QfPYKQBdldm+9wevp+
	khujB0zIju/IzO5NF/hXTPxiyvrvs3dMAB5hxsgX0OoMobuIN4URdzYHzl17h7lgL2m3Qb0NxHW
	M/f9o2fTkMdYxZ7p/mwzc3Jsbk38BzUCMsIZc0GlUpjLQHgtHYsnMqHlIb8Y3kIfbU5j6Liv7Uq
	TPIWMRU0CgSgLFG1v0n36Hzp9Ter7StYoQCNdfn8/mLFCiPuDiqRjRlBcv9DP5Re18ss3c2ublz
	DeFA6+w/kxN0MDcSNNASWOLJeYNfr+tBKXd9aaJf3DSmY+2U4RvwZRKiCgDqOTLedA==
X-Received: by 2002:a05:600d:8:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc07c424c2mr35957045e9.15.1796736505594;
        Tue, 08 Dec 2026 05:28:25 -0800 (PST)
Received: from SMI-ubuntu.tail1789c7.ts.net ([2a01:390:0:101:c938:714f:97dd:e93e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a2affsm49496745e9.0.2026.12.08.05.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:28:25 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v4 4/9] device: Don't resolve services on GATT over BR/EDR
Date: Tue,  8 Dec 2026 14:27:59 +0100
Message-ID: <20261208132804.1892773-5-simon.mikuda@streamunlimited.com>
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

When GATT discovery over BR/EDR completes, gatt_client_ready_cb() calls
device_svc_resolved() for device->bdaddr_type. For a BR/EDR device this
marks the bearer resolved and runs the device_wait_for_svc_complete()
callbacks while SDP may still be running, so they find none of the
device's profiles. For a device with an LE address type it resolves the
LE bearer instead. iOS opens ATT over BR/EDR right after pairing.

Over BR/EDR, leave resolving the services to SDP.

Fixes: 4b5bb941c380 ("core/device: Use shared/gatt-client for GATT")
Assisted-by: Claude:claude-opus-5-5
---
 src/device.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/src/device.c b/src/device.c
index 288ae92fd..b1e7a35c6 100644
--- a/src/device.c
+++ b/src/device.c
@@ -6430,12 +6430,15 @@ static void gatt_client_ready_cb(bool success, uint8_t att_ecode,
 								void *user_data)
 {
 	struct btd_device *device = user_data;
+	bool bredr = bt_att_get_link_type(device->att) == BT_ATT_BREDR;
 
 	DBG("status: %s, error: %u", success ? "success" : "failed", att_ecode);
 
+	/* Over BR/EDR, SDP resolves the services of the bearer */
 	if (!success) {
-		device_svc_resolved(device, BROWSE_GATT, device->bdaddr_type,
-									-EIO);
+		if (!bredr)
+			device_svc_resolved(device, BROWSE_GATT,
+						device->bdaddr_type, -EIO);
 		return;
 	}
 
@@ -6443,7 +6446,9 @@ static void gatt_client_ready_cb(bool success, uint8_t att_ecode,
 
 	btd_gatt_client_ready(device->client_dbus);
 
-	device_svc_resolved(device, BROWSE_GATT, device->bdaddr_type, 0);
+	if (!bredr)
+		device_svc_resolved(device, BROWSE_GATT, device->bdaddr_type,
+									0);
 
 	store_gatt_db(device);
 }
-- 
2.43.0

