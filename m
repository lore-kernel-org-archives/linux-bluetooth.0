Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005886;
	b=yqcSwjwSAVqWXPmk4GAJLWO3qZOVbS8C8GXGg52t2MvjreCVufPV+xS0vd6A4ZFAmPbR
	 9slLorUFx0i+ekkgQ2njtrzox2VzZY4442PXOSCPuLnKPL5ibZu298FgzNO4HbQp5X1qO
	 WNPhtqr5clynfHvgV8RdW6/gkjXVBpVnBHFshoF/osmRKaZNyvaInSNOEMjZ6CHraP0sb
	 5xUEZ4eWHvKypS2al6CRD1RhHEWcO0dg3m5+cCRYRBVnkCZtTG4t+nTi1mHbqUwK7L4AV
	 sbdm+TZOePoN/rhGmmpDZJ/f8UFXj4iPZE1SjVYiEs/md9oKOhlQYUbUsaBVedeRhyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
	b=Y0352rlVJ6TcKSf6XjqFuaG67Oyzjhdktczb2qluuSaguTmyNy/URrzE5MUtuFhCbB3r
	 Emt2AaRA48Z6gW4osE0FZHaa5y+prpFshGsv30Heeokr/ZK485wWEavHMDA+r8uNfUTNZ
	 2JKpWtNPtd+0JgVlhVIa7d588/HVPatLalq5D6FJc9XjkM3M0+eLPmOAq5pI3LaB1rfvP
	 vkigI+0kGf77k7vZFq/fChgRUODIYqqbPlb1+OlkmGyefHe9BOmN1Lnm2jw8aD2LCF+xZ
	 O6/gVtWP7g9/TJrKeUSkWn8fWwawm5RnrfQ6JATkc05Ywg8hTgpJRxyatQddCL/FmCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSATyoMr;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D1B606A69C
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D1B606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSATyoMr
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-99071945aa7so493518241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005884; x=1797610684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
        b=NSATyoMr0chkbbSug+h2GokktGn7SmFmJYpEkpJuSb21y7ANsAezR/NRY+mbNp9aBb
         j7g5cxTSZixk7HRJL7pFDZlkwChgwOwuxy1+qwRITImkFP5YAs7VbcKH4R/VTY1eIYAV
         rjl0xkSN4gmX+bkO6MMlueHEYGmaT4gRZAxyEbCxgC3Q47qTKWVCaPTCMLbnrGps+zIp
         RcEih+bcXfLVl/BMa6vdULmY0cIpMCrRH63zDoC4FkL8nKQn5JiDwNCANdP1hiCUrpri
         XQz3j0rbQFm5eBYJoWbSVEgTLZQ/DBHP0X0mMIp8NefJKsriwN56eWxf1rhYVZXUckCW
         iwnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005884; x=1797610684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bDhmnoyuYiQ0ktUB87HZJmyBGeq7K+Olyfs5lkTyzyI=;
        b=gdJ2FtNSjVSajKx/4+S74yhrAvy4ouTjuYzOBXHdV+Q+gzuFamrz9xyxgX6EGraiWQ
         yA8F6yNyUr8DWcCZTCmd0WL6kPMrimS1zLANhzg8uo21R5d61Hm94o7IaKOQfczfg4CP
         SVn5GqYwFO67zeth2Ah8nxkaSmrzZsSVN+w7RGi+/2lVjjeUQErjk7t5pt+DfuUd8rQV
         Tgdl6AVQBrKeBjnQbe/wV9RHveQF6dw1mlt3BI1TKf9a4ef0VAEaMUAVG2Duw+isw5PE
         Ci3E5fi2WoXyouFQPwhHB34fm3wIpglrxwjmqqe/78mTHwPnUDbbBuiStCAUG4NGjyCY
         A8sg==
X-Gm-Message-State: AB4q+uEdY0QmKtp15/oVj5JYVRyTxyfA3TwbTdQEpE36i++JMbqvkPhM
	DnxqbCsbxgTrjENpx1lv/WrWZcHjvay7ndx5QDphW/m73F6YP4tlXQQlVim1hjMb
X-Gm-Gg: AZFdTZe8knIl2yRj4JmdFBUNKjTFdP8e52lVV716NmZP+pgasvNxxNqs7hTku1mjPnq
	8km87wNOxy3PKVZtXYR7bDaFnZ8dWFoiAa/WrTRkbhuOwAVr1RCJBvX8J+atBEWxlECpyfPFu4s
	S9b/s5OpDzvQzSnKotz+J1nOEKDMxpdqZoF8PLlCaq+7zl9VJHEJQ+YbfLFgz0NvvZe84a1af1f
	RwLpfoghdQhLKef5UkKpwL9wXpBEwzhWTcp5wc9tnb3hGeWqTFvVmYym4rXvzm06Aw2Y6s37DDe
	9R7A4JwjinKFjrcR0p9pPW/XhCPRobNbnwlrLEnsXi+jMuL3v9zbB7imtk0ecKP2MfAkqgYHqK4
	g901r2zx5MhKzEQwR3M5XdgAXpjdpLzhRxHicLrnc8cUpA/5ZObCqtwAxuoIbWUZ7OtSJm6Aj1u
	BXD90tOcrrawNbIZrk3RcCq5a0H/RC0Q+8lhdrPYGy7wLNCgEk2QzOU+a/B1obkHBX9mKEoQjwy
	x3RaPwvCMxwK9KgKD2OTB4a7wmnAZMry2JVKAaejHC4hc8L9Ee7zv01TZmrBc9dYo6CaYCYebXg
	NqrX51OqNOu+GOfTfTU4goYFZTzXal5+LOB7SM/BbRqGIluObuQbrVg707lduimJawjkaB93Yk7
	yvuyQTFaLodp2MK5SxJIxEvAnS+yHtrhRixE2riQDt13HXEEuc5YKqXo=
X-Received: by 2002:a05:6102:e09:b0:7c0:c6e3:3b88 with SMTP id ada2fe7eead31-7db732c51a6mr2599752137.28.1797005884528;
        Fri, 11 Dec 2026 08:18:04 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.03
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:04 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 15/39] adapter: Power off the controller to switch its mode
Date: Fri, 11 Dec 2026 11:17:19 -0500
Message-ID: <20261211161743.4125097-16-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

