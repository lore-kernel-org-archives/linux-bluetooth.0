Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921429;
	b=Drs4zWDEBnQILaJKU1ZskMtS7EFn7kLQ7eB1Oy9B95Jlae2jxj12A5MJKAQjJI/IBQPI
	 y3maztMkf72Pps07Nhjx+hu386drQwiRAtgqqoQFYHxO9SdppEu6XIkwMP3sEsy3yVQ3g
	 eR7SHAEZ0YMURJR4veUK7jg3ZL9HhKe/uDusaNo29UTPR1wHwhEdidpx4tSjAO63/oKKe
	 70goizhJNNpaRe+OqCBGwBKFrBO+RrHyILRBQtVFN5yx36rKLu83a6VFeqd/pjJyE6tKX
	 Vsne8+7BE0Y18EMOfuneDNzEB1dQhB7wL9HsUwGE5Pzb9fw0HKF+LWctV9JMUTBHCNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
	b=A/QYSMjOZSq7xdaIZNPVR3S92dAtKUpSp8C36Y4Z0ZMFSPqsE5UqAoG+raRSisWsGsf7
	 haRPiA/x0ITEmIUHFl8T7NLDFecdmXxOS/9PvpYpyj/wGEsQFvmqJR6rBMLwmvRgagYZM
	 RVHVNXtna9mCCg8qzvEOhyLtZSeMEC5MO9aZcvUvKSVJMzBRKRZpwcER54o1HFcLxVYhK
	 oaH4fQ1gQaU+T5KJUrQk2BSoa2HPqRLwcvdMc+lrF7znHrvxDyYqP7EqBSgCZqEuCfSOV
	 p0/4QbCsUtF+cyA6ky7sRUFJZwE3yL9Mg5xG8wCDmFb2gRx4U5qV9vRJeSXILLfQjaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOnZ2Cfg;
	arc=none smtp.remote-ip=209.85.217.54
Received: from mail-vs1-f54.google.com (mail-vs1-f54.google.com [209.85.217.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621A6606A32E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 621A6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOnZ2Cfg
Received: by mail-vs1-f54.google.com with SMTP id ada2fe7eead31-7db2031924dso38279137.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921428; x=1797526228; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
        b=pOnZ2CfgsMzDWkV2vpVtnuOXaCmEqYNDZ3d4NGDT4k369T2nwTiOgsPxkyCrP2zZqI
         aNIa30S/zqLXH6xFPXou9UJ6auuelBe0gItFYcwhEPdD+fJr5GVkPdkkPrsxiVJoGJPM
         ttMus7O+lKQUapC9ZiCE85+bUA+Rmawu8JiFQjubrk0fGbiI/1ANqh91Ei8oSnpCs3j3
         neWNE/0cKeEGTt3TX+aenCRiAdq++dazrkl+KyAPFjqgKivqJ7ktbHtfD3o7um8e22ac
         Dkxu0SJBL4cwuxk6KK2fspgKrQpQFHp4wxK+HfD+TOD1WIKqxGq0VGZQPrqDo7mF2EDf
         bVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921428; x=1797526228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
        b=Y5ldpofaSKkx/rt9wwQhdNmquX8cjoh2S/CgAUXUd7f1MBvuVkBaB0Vb5o/HEK3j9i
         sEIHGA5/JlHalBIBoXqGgegm8N3q1D+xqXsmUl9TlWkTRZgm89C2mtpY3rx8YpDOcuNI
         B7kTU+bNIW5WJt+mZyV2AWcQHTg13cKTy//a87/LTSeMu0arDxptT91ZKOj6xWSTEp7R
         wKDisiuib+k7QDt7+g5sRhpGChn+3vqcRh9CIVX8BwJHDdy62RugEtVRYb8m/qvFSnXu
         1yXrRzR8QaJytfteSHcHBTANgweMUlL5pr9ScTPC3mlrxb/p3ZrpmXKvW4zgKKyKcD3F
         vy4Q==
X-Gm-Message-State: AB4q+uG0WFihQXL8jl9CzhYTmQeMIc3Nh8ZeKFzhkGYn2KfForAagCH/
	v7FP/ViVurtAiHLyA8hzSyBKq1yWv1WGzDFocKFaGfh0wEstSO/uFNM5GDypSX+t
X-Gm-Gg: AZFdTZfQWRLqG5BpCYExJGM80yUBio3peeE0LL+9cGUvqP/nZ6p3reTjLn3x7Nao1TA
	9Ar2BWc99ZMwFop2pwokNqFYpEnhbQnIq/YarXIWCe+T1RJyfY3r7CgyhXN4arGdpNQoByUx+PI
	U52YkqzofAeJmDJzE4xwkLmo0Q0NFvb7NipBeHqBnL4zN7tRpnEGhUip00C1SWswQNKfehJRJrI
	j5oW1SQIBa0eif+HWl43NAS2MCMArg786pdfNgaZvnLM4Bc+516iwtW4xI0qJPdIicRMMvkbDIO
	r0MZFbtcYM38ffLhr6CUpgyNTX0Cl81SUJL8wMkZPIK+clW+v3jfFZkvuIA3UHyXLVtc6MAWUY6
	AuONob6k/Voy99ftHLAIuKNjjxseLrHZ+sUX1WFpu3INk4CqCuXf/WtcmejoNpj3/bzoZseiyZI
	93TChYT49xykDTbcNo5dI1HYJWhIa4A8j7Mn8Hu+Mae2YjWg42pFh6+LJKhPlUgWbEVAegu5Mun
	cmNpjHFSXJ4LN/hRZOA6SLvSrAdistSifZITBl7nTQrQ++SXt2rL1K1sRS8PYuZafaCJOWWy9zW
	aEDf+Ozv6rxmf46uPe9QbF+Zf4tOo9MLEYNQHimj+sekRXkVZEUQE655N+H3e4UzB3yxKUEoM0v
	1vCA3i+gMVJ2EEAy3yigOGrKfZUjYOiHbiIXfRv4SJgsUq/6xRS1TPSg=
X-Received: by 2002:a05:6102:a245:b0:7cc:cb56:bf83 with SMTP id ada2fe7eead31-7db48ea9c00mr3258496137.12.1796921428296;
        Thu, 10 Dec 2026 08:50:28 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.27
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:27 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 15/39] adapter: Power off the controller to switch its mode
Date: Thu, 10 Dec 2026 11:49:39 -0500
Message-ID: <20261210165003.3579200-16-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

BR/EDR can only be enabled or disabled while the controller is powered
off, so if bluetoothd started with the controller already powered, e.g.
by a previous instance or another tool, and in another mode than
ControllerMode, Set BR/EDR was rejected and the controller kept running
in the mode it was found in, e.g. with BR/EDR enabled in LE mode, or
with BR/EDR disabled in dual mode, where discovery then fails.

Power the controller off while switching its mode, and back on after.

Fixes: ef293ef10430 ("core: Add ControllerMode config option")
Assisted-by: OpenCode:claude-opus-5.5
---
 src/adapter.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/src/adapter.c b/src/adapter.c
index 39f51e4734da..b1ce32523bd8 100644
--- a/src/adapter.c
+++ b/src/adapter.c
@@ -10899,12 +10899,31 @@ static void read_exp_features(struct btd_adapter *adapter)
 	btd_error(adapter->dev_id, "Failed to read exp features info");
 }
 
+static bool mode_mismatch(struct btd_adapter *adapter,
+						uint32_t missing_settings)
+{
+	switch (btd_opts.mode) {
+	case BT_MODE_DUAL:
+		return missing_settings &
+				(MGMT_SETTING_LE | MGMT_SETTING_BREDR);
+	case BT_MODE_BREDR:
+		return (missing_settings & MGMT_SETTING_BREDR) ||
+			(adapter->current_settings & MGMT_SETTING_LE);
+	case BT_MODE_LE:
+		return (missing_settings & MGMT_SETTING_LE) ||
+			(adapter->current_settings & MGMT_SETTING_BREDR);
+	}
+
+	return false;
+}
+
 static void read_info_complete(uint8_t status, uint16_t length,
 					const void *param, void *user_data)
 {
 	struct btd_adapter *adapter = user_data;
 	const struct mgmt_rp_read_info *rp = param;
 	uint32_t missing_settings;
+	bool power_cycle = false;
 	int err;
 
 	DBG("index %u status 0x%02x", adapter->dev_id, status);
@@ -10973,6 +10992,17 @@ static void read_info_complete(uint8_t status, uint16_t length,
 	missing_settings = adapter->current_settings ^
 						adapter->supported_settings;
 
+	/* BR/EDR can only be switched while powered off, so if the mode
+	 * the controller was left in, e.g. by a previous instance, does not
+	 * match the configured one, power it off while switching it.
+	 */
+	if ((adapter->current_settings & MGMT_SETTING_POWERED) &&
+				mode_mismatch(adapter, missing_settings)) {
+		set_mode(adapter, MGMT_OP_SET_POWERED, 0x00);
+		adapter->current_settings &= ~MGMT_SETTING_POWERED;
+		power_cycle = true;
+	}
+
 	switch (btd_opts.mode) {
 	case BT_MODE_DUAL:
 		if (missing_settings & MGMT_SETTING_LE)
@@ -11024,6 +11054,9 @@ static void read_info_complete(uint8_t status, uint16_t length,
 			(missing_settings & MGMT_SETTING_FAST_CONNECTABLE))
 		set_mode(adapter, MGMT_OP_SET_FAST_CONNECTABLE, 0x01);
 
+	if (power_cycle)
+		set_mode(adapter, MGMT_OP_SET_POWERED, 0x01);
+
 	err = adapter_register(adapter);
 	if (err < 0) {
 		btd_error(adapter->dev_id, "Unable to register new adapter");
-- 
2.56.1

