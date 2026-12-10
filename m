Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937131;
	b=gFsChn1lIgpU6piN0M1nMrLMa8JtH2l0jaHKqozpWOqynYW1nhBY7Cxac0UzraYJdsL2
	 6wvsVT9jHHSdwd2SRmkNiRvLJ6trPFO0FlxpAmz/4MgoXlNCbD/WYkRQ3rqGZ/IYUjH3P
	 AOtMKxaK5mEoQR9DJFRdHugGM6ruahhn04aXwRkMaksnxpzrGGOJcsKAFlmBKlugvyh7N
	 TgpCvmdZOOiVimLKqHwM7BNCOYdkYIaycA5zkSCPxvk91c5gvTb3k1rsxnTyX+Lp4Misg
	 MoxyEvd0VbL0deYDoIkHfImX+5zqZPu3TjKfCmNj6Yjre7J5NA9YSMgL98yzM/9VHyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
	b=PLD0larF68ldz30uqMvDGOlAAvcz4wWvA12PoV1PGZHktY01mna1bXB/wuKGceWQZKaZ
	 F4mUQIbIPOhNNzU+3TdfYHn5k9WXijjhHZDrAOkYsW8+JI8M1UKJXP7ChouedDuF6jNvc
	 fKBqRAT0BQcrplTU14BLPcEjELNe3wcoQ84GBQmM1h3shsPR/C7pYiWIDJ2GGpy+ER15C
	 78XxYvymQcMVWDCl47XJh/8ddARXJMunfCqWnw7emtqfNaGskV86MQgXG4u1V1AWONCaz
	 C5OPhvZot3CJrZwRswigabhahFWJqC7ksO3nIpTUKTSczjEDm0DyEF4wCO43iFWZtOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMtumcgY;
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9619F606A32E
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9619F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMtumcgY
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5f034f191cbso150785e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937130; x=1797541930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
        b=FMtumcgYhI2Ylda3/hd32x5Q4/mILzHCgdMpcVF45iH9TL8R5gl2bZYCd4HS8GDXWG
         aQP6orYCooNDQsgxvx4x5meN1x9wUzu1ikhA5shZYYYOPPHMZzvgFK5KtsMPfE0ruVmW
         3VjwFeTl094/BprodnpDtEr6jiQIlp1OuZq6qB+3TaqhxF7J1filY3IWXI+l4AFS1Qi+
         1KtWATOefZ+yu3zOR4tGppT4HB7kGMYMGd3GjcepdxU757MmPtayai/96U0q7lkpmSRq
         64hEM2zQ4zjys/OZ2Okgs3894rbiyXtmWji2tyw1k0d28cQHuegvc4m0i6YjJ/f+bqS0
         XuZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937130; x=1797541930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
        b=fwPcB9N3QmzCdI6LWDn3tMvBFiOzJQ3nf5cPBb6HUWZLWBtJbL91EMN1tB8ktW79QV
         AFbkQDHSCnixK0pOcjwtR1PfBah/IoB8An4MYlMhvnSc2fRc3nOfYzaXCM2B3adgeMgm
         rId7kl4Ieb10Ce+TzwYeb5oLNLfA/m1zSBMOcdPZw5RTXOHi6xafEV4VX59g9Kx6XzBz
         +cVGWlYEbJaZW4NFmCq2DStfGqTIcPV+dh6YfJZjY1JopVzDui8xamTMKf+ByYee5Dt3
         NozTtAFuG/pt1nNgbLJNR+FmH9w9L7aC5dlVH8dYriDzqVMPTAaZX6jbhYCrGR3sWmC6
         Ogmw==
X-Gm-Message-State: AB4q+uEOmVhP8ThxCVNCdJTRUI9/wOu/heLzjbyri/WriLKrg7xoCXgM
	5jCK//2bvrRpEWCBrwWS3Q4KakdCX6tFZWYnAI+EJrmukTF9aVMmxeRpREt44b0I
X-Gm-Gg: AZFdTZdU7D23BJjN9h6Z6aatCbQ/6pv2yTPQZt5XwqRUJ+uCJ3THDU7jqtniIovobap
	n8dPMqOfjdp9rBYEmzLfbQnloMFmhDscLeEOqy03oj8iVpS7KjtTTzTXtzYGZlupk9odSfVjdQG
	0INYnWWzplKh54Noy0B38s0uSrb4x52+VlGxkBlJjnCkqXBa2aaAxGZ/l2reLhaHH3aHoVRARLP
	3uoct4tH6zCjp0woM9yjOF8iRoFj0IZw2yDdMLA/b9o3Gudxoojin+8hykqHS8dHTuM9MNPGQIg
	WNMRSpmkjPthKiu1CH207Vb9NbaN6KflWGPFmU+f+6vFlVvhIDemEvry2Gxta0gjWA6N3hNvfVy
	+wcGTEW/GKVBUK1l8lXAkVubi6aU6hejYeitoIiuMSDP/r1/GgT3ZpTctaU5Q5nFKgFyeN3lBmp
	EqHT8BPZoK//P7wCen5pdK/g48rXtYGRCu2NERwXpDbhWGmXK/LaAwxmWopZsye79VQbzlKVuLd
	bDWfz8II/obJp3bt5lav6nnqjoluXgTonzidjeD9g2auMbNNo/k5GiPmTjNgcN1Kr6rL5Clnk2P
	Rd/kOR75lRX/zJ+yQeKkjTxFawZSL+HMQfjWK8fHlzvBsGlfPRLuFTVOyPMMG/bIqRgzW5mKdpu
	aadE4eu1oELGv1bFWR1EIz/ceblUJ2Zk6Cvp0WvbV00fwvrFsSasS22X1GpiI4LwzMs+/NoYM9X
	cQ
X-Received: by 2002:a05:6122:e243:b0:5f0:42e1:d0b2 with SMTP id 71dfb90a1353d-5f067e6977bmr309145e0c.1.1796937130502;
        Thu, 10 Dec 2026 13:12:10 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.09
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:09 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 15/39] adapter: Power off the controller to switch its mode
Date: Thu, 10 Dec 2026 16:11:23 -0500
Message-ID: <20261210211148.3821870-16-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

