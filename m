Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269599;
	b=hXNuXnMzAT8OfJMqwAdxdkQMM4hphmR0EQ2uhkKRPFENLWyIM16mDg1zqYziv98KOZJW
	 5oynYIXhBm90UUk+ZMC3g/joBU0tV3+uKaAe5OF52GzCaU0kGUUfAhvDmS+OXZPjenXMh
	 672WK/Ag3H+WXJDRIQ3F2NQkIKw1Q6uUMRE0cVQXTKm+/HquQUU5ukwvVJJHGPq89qH3H
	 rAhr2OBIPW/tEPuUrY8neqMt6iULI9gbA0I+pDbhoXGhCRyUpzXneOMKCQc1O3poA2+ue
	 Sl+0ABA10KdzqeIPlptGMtISPmnPt9OXRtO+zjdBmgtBuL+5prFvb9v3yMXvWP5gtmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
	b=vjLgXNYXEFDHtaFwrIZX9tPPXO72VeE4hGiooEGMUTH84OYhjyPdeFWD1NVSmeu67wx+
	 ovUllpH2DW57FzbwB3KwAVWRsoWO7MAV7YO1lj4d/69MMpY88Hve55fu8o0ULp0e5Oizx
	 HD6o4afHqiCs7jfaYNKrZGX78OMQyhgu3zsRDmxf5RI7rQMghDaMJqW4vXk1ab8/e6ada
	 wTifIMcwsbH1oIjHH9PVc2fZx2/RpG2/wQE5R8pO4yR5mRPIvRZR7DaF1EmlFfWkHk1u8
	 RmX1sEo/8cUNUip/3iZrhfwWiu89xu5rRs8IfycxOvPsZiGMEAMqKSfEE3OR5OH2cgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSvr5z26;
	arc=none smtp.remote-ip=209.85.217.44
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com [209.85.217.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A33606A686
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A33606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSvr5z26
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7db135ccd09so1860700137.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269597; x=1797874397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
        b=pSvr5z26oafB2Vi8tox+djMZRXWjAXAA/CcZByZYgSPSbzWIQH09x4CPdqBvxX52Hv
         IllCGBRIu0GU+hDtSgH21zLNUuatNCd5ESS+S6V0QeSF0KEMaNZJSkgdQLDFJeYi4UFm
         q6vuKxYc19H17uIx0K158Pt97RXmUqh9JFIivCGLaL8m3Gt6uCCO6xph/6/3Ac/WNyIM
         dnmyFnjUnHxu7HkFBMEUhDl9I9cu8Pa7RSddWC58F7FTx/kaiVQX8SdIIrug46caeiEx
         p2rGcbxOkPGB7kdNogABkq8bSqSvLcVFx/CWteOQnK2QkprpYFGFnyi8tkQLRMj/Ylev
         YvJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269597; x=1797874397;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
        b=2uDd/RiiK5fvi44mYNnA2kfVCk8VsL9ZcFzIiWvfdOZMGGJMpTPF3l2rYOrqzxEWhk
         Lox6tW+IdsHKUSVxLEgH6UFYG84kRthdgiEJfyXwml4TvEV/Nu7LaYNYvZUAMickkgy/
         3Hl/H4steTKAa08Md0bMeCtAJSHVNXgoZYXqTd6u+MGOZwrRwA3kMD/psTMA5xGW3bv6
         6REJcKPoi4YB9TEx0apWzFIbbUjlRSks4Qv4mSgOEYHRu5dn48DPgR5MH1NnNg0BDdor
         gbzDo35lPbKp0FC4ixWyCxlDK/mH5xlZaE96p5V06OFekV1unVMfCOrxBcP6wolairpj
         F2/Q==
X-Gm-Message-State: AB4q+uE13VTGxfdjrYYEtaq8sMgKf3kJjl1o1cO0UvxOvnfkZzTJjsMq
	730xYfTqHWZMLYtjUk+Qw4XjwWPH8nUhMMgY9XkPBioJ/IQsdeXl+/wJdZ479Yy9
X-Gm-Gg: AZFdTZfBeGC67/Z9NJe7+uk/RYshFtIpJMfZY6MW9i5JXoxlaVFIRnMxQsF0KH93p2c
	2DtdZ+qNYmzfhA6fB9edwAtIvYKW7JBfO/oXlUoFF9jjT0t/Ewoj87HUH00xaOxvEj53v0DtLhQ
	XkAKQPjcOtq6dk2QLaHhtO6Wj2p3zn91XL5fL8h9o0U468CHZZxxNCCccFk1uPv3hjxjnV1sYrA
	ez806pLBdLwvjlAvWiQGOytsAbG1wtEnczN694UOgajlv/wy4dwyYSrfL6G0WRteT6KMZ4tYCZb
	IYKO0ltmt9UIVm32DN5M/4GsgDeX3hMorhGF2k3fKKVz41cku7KFXrej31JNTAH0B9LWDt3hiwD
	8OY7oq4k1Df9k/7kpC81WNNg6d5p+KVaAkNNgUV2OfZpUd9K1udhrGR+VVJ7VzIDYn8DoBj4Sr0
	kzJiiv0RzjjvWl1JTTGVjF++kdHBsFl7ifndbZqEuvjZxSIc2F2KsLgqEolpLmJQ+5AV7okTbye
	tGwOZikrCON5ChIPYHz200n6ROmgcU1iBZiX2qLxN8atPQVDd7Co4zpYa2x7pn6ESjapYYIvMe3
	wg5iGb0pAZrcZT8Rwaw16wS72xvjtzgmFjNVkAQIzFT4kulrxBlHhImCepp1z6yOGKvfhimZYQA
	9t5OWG9KgJMN4xb2CDOlJPqD6rAnfXoVXDHd6wy9NM6w5yhyII0WP1YI=
X-Received: by 2002:a05:6102:1608:b0:7cc:9a7:7b83 with SMTP id ada2fe7eead31-7db88cc614fmr4526375137.15.1797269597468;
        Mon, 14 Dec 2026 09:33:17 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.16
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:17 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 15/39] adapter: Power off the controller to switch its mode
Date: Mon, 14 Dec 2026 12:32:30 -0500
Message-ID: <20261214173255.1070867-16-luiz.dentz@gmail.com>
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

