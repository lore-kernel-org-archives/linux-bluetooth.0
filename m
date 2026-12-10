Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934876;
	b=VKaFl8vDl1knq1mohEXYR9Ea3qLZZ0It3PBVEKyA02o2M0ANDB3M724UIGfjXrpbP28F
	 ZAeOBx6ThFShyz1d0VD68FvgdTd8qrW2vExI+tsWMKO680p+mqLULQNp821ONFtGshOVP
	 tYopXA8TZQ6X28oU11QOpOzUYrYZzYTGJYxNE+pTcjTpfiJiyMzovZ49oDmaQ87z0MDM+
	 e4Qtw8EO+YS2w7lZkBYMpLifgpMxYohGKZycdHVCist9WK4vyIdWgY85X8Ytkvh+3AhD+
	 4olaKMiy1evPqCr2f/0ap5F0SAtlotuiFSmSQBjPDGzMoz4JSX+dOKTpW1iSO7xByyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SkLYZH82qGewxnWotncSX5b8RwE3GcTmYvq4RO5n2Zc=;
	b=G9dPYHUWt5F75a0CsEnLhL/2PRdKiCeWhuafFeCR+uRWIxyaRTuUHYo0zldzJF5JmFE8
	 CRWRunXv+KauJN4eeuK7wXO17V8nbgt5P4zDYAtoxubQeP8FSrmeKsH1rsaJo75CDWAQx
	 j/9kvDPX6KS4aXCMpUXbSWDRp+qAZvO3pvoJOBpGQZlUmqqX+iwCNk5hhre8I2vwJ0I7m
	 d6iH9lfQEqImjL2M96QvGBgCxv87M64AEwXcqXwQuIBszz/v45nyNMWuQhT8LvUEvIBYx
	 KEBZJEOPU5U81iT4EC/RfL3CoYImCWFNteQoBWOFXU2hXxxaTnhnxxE/8hen72hY57w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2q9e51K;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0C5606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 20:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F0C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2q9e51K
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so81083241.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 12:34:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796934874; x=1797539674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SkLYZH82qGewxnWotncSX5b8RwE3GcTmYvq4RO5n2Zc=;
        b=Q2q9e51KRQoFHVnVUsjhA+r0V9R0N+moqvL3xTTEEw9CIfLGRRgpuNayn5T4uO9PIz
         1jO4uvy15ovMtYckUEM4bKcJ3KeRJAofkJVmKfLnGJoKBHT2CXjxn4X2PxC4AApCnowj
         VKuTVH4Q0EFt6qZxcuo+kYfYOdXkZ+2KAlAAl4whp6OD4/ckl7NpUP94gQRHaaDrIIXl
         8y5Kk3eBoZELXhEaAY55qTzRl17bcIaJPIuZIl6d3PkYIzFTNeAHVFSGTMWuitoKeG3e
         S1l4jsREjeM5YLGDtPPrNMkdq+ckeAUwl+uqMT/e5db1MrhURXiZAwa1xEkJ7es8H1Sa
         oGcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934874; x=1797539674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SkLYZH82qGewxnWotncSX5b8RwE3GcTmYvq4RO5n2Zc=;
        b=gNOYv1Wfr/+BdoFprXzZmH2OTKpwRFO9H9Hyk6UMwX3F1IHO0ssFhrBFqWFggrBZMj
         x46vn4KxcDf7hwccE22OMt6gDxvunrWQkUEbEjpp7HaHscl7Ts8cLTRTZBp3fFC6TQvX
         h4Cyc1MDqMjE0fbkBOaaVFoAx++QwQLnsnUDxDVHNztpqW0lcOSVzzBt0kctKw3r09AU
         qXrkL7tV8h0r+ZnaV3xn9Ha5mHlqaIIquUV/calepQNZUI9IeWrau4YbQ50U9hCASYux
         2DdCxDI725ThMfUTOjmp1mT2KVYXuxtodCyKXi//rBx2M7WAMwIDlFomzKaEAz0qgLFn
         FYow==
X-Gm-Message-State: AB4q+uFnifl5k3dZ0uOcDRUjtvp+C37bCnCivKfjd+ZmGWun0iMeKUnx
	Wf8OcWaKmZS2WJa7CWoSKChW97iUjzjKPUMrCZTALkfBQ75Xrp1YIw9LH7ABWyOi
X-Gm-Gg: AZFdTZfIw/iybmKjt/V+YUIBtFTsYiCQ/Yt6V5V4Q4Tvk+6amr0OcNVir9C+zvKsLEH
	9IVSzpTtT77hd8w9h/2w8k/M3FYrY64vVcYg9gF8RhdBB4pg6HuSSmInlqpJUbII0CUpFHbDPtZ
	jQPkyFXX7bKUjDxECY/owo1Qeza+QfZ1azvE3l6KAdHBWo89Z+cNB8BMREILTTS9wuPX3Lc6pM2
	zL39KhysAGC5YNxQHfJQ93D1DEri6BFYLvnNHmD+xLv6ZFDe8jmOCPQunVALZDyHkQ0hTWGJxiH
	OSbs9fyfOnbj2REvizitQqu1pxGFsF5OTqb/NQ5d8pIkAlhsxGU5AlvCMFFxY7wStDqKlhGlosj
	BEoLVY48/vkIb+TdY6l4hvKetVSkhsr7lcXYv15mTpoyD6Khrns14N2VXweVDbjfV13QxJLlCnS
	9OmNLPVCox59socRyvZCElfXav7t1ceULCU/0y0cm4GmQWSU/OjkFEhrxwraT43rh+esjqeHXKn
	l44mApfxtO/bsuOhoXZmqxwPhJGhH00ORDTqg63BscOa6vYY/9GbvasZXVa3RkAXezXBppNTaVm
	W4qY1NlXmMqaP8lraqvXmgqmDzfQr/Nzqq6eeG55L7dZ1qYWHCN5Di7mPyx3dwR2/Jq1LWcxynX
	D3V0FITh83TlaEzmDI1hOWfx88ODtaQ3EkcQ7ajDtyEGx3D3ILU/x3Zk=
X-Received: by 2002:a05:6122:ec7:b0:5f0:5058:ec8a with SMTP id 71dfb90a1353d-5f0676510b9mr596883e0c.15.1796934874523;
        Thu, 10 Dec 2026 12:34:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a742afsm182729e0c.7.2026.12.10.12.34.33
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:34:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 1/2] device: Add option to auto-accept pairing of set members
Date: Thu, 10 Dec 2026 15:34:22 -0500
Message-ID: <20261210203423.3800647-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210203423.3800647-1-luiz.dentz@gmail.com>
References: <20261210203423.3800647-1-luiz.dentz@gmail.com>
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

Once a member of a coordinated set is paired the remaining members are
connected and paired automatically, but since no Pair call was made for
them their Just Works confirmation goes to the agent, which has no
knowledge of these devices.

Add [CSIS] AutoAcceptMembers, enabled by default, to accept Just Works
pairing of devices whose RSI resolves to a set that already has a paired
member. Other methods still go through the agent.

Assisted-by: OpenCode:claude-opus-5.5
---
 src/btd.h     |  1 +
 src/device.c  | 10 +++++---
 src/main.c    |  4 +++
 src/main.conf |  6 +++++
 src/set.c     | 70 +++++++++++++++++++++++++++++++++++++++++++--------
 src/set.h     |  1 +
 6 files changed, 78 insertions(+), 14 deletions(-)

diff --git a/src/btd.h b/src/btd.h
index 378c567c3127..45d107434c45 100644
--- a/src/btd.h
+++ b/src/btd.h
@@ -114,6 +114,7 @@ struct btd_csis {
 	uint8_t sirk[16];
 	uint8_t size;
 	uint8_t rank;
+	bool	auto_accept;
 };
 
 struct btd_avdtp_opts {
diff --git a/src/device.c b/src/device.c
index 08a921cef4e5..27c1f9a82366 100644
--- a/src/device.c
+++ b/src/device.c
@@ -7990,10 +7990,12 @@ int device_confirm_passkey(struct btd_device *device, uint8_t type,
 	auth->passkey = passkey;
 
 	if (confirm_hint) {
-		if (device->bonding != NULL) {
-			/* We know the client has indicated the intent to pair
-			 * with the peer device, so we can auto-accept.
-			 */
+		/* We know the client has indicated the intent to pair
+		 * with the peer device, or with another member of its
+		 * coordinated set, so we can auto-accept.
+		 */
+		if (device->bonding != NULL || (btd_opts.csis.auto_accept &&
+				btd_set_has_paired_member(device))) {
 			btd_adapter_confirm_reply(device->adapter,
 						  &device->bdaddr,
 						  type, TRUE);
diff --git a/src/main.c b/src/main.c
index 8c7e5206f1db..d7b878f698da 100644
--- a/src/main.c
+++ b/src/main.c
@@ -170,6 +170,7 @@ static const char *csip_options[] = {
 	"Encryption",
 	"Size",
 	"Rank",
+	"AutoAcceptMembers",
 	NULL
 };
 
@@ -1273,6 +1274,8 @@ static void parse_csis(GKeyFile *config)
 					0, UINT8_MAX);
 	parse_config_u8(config, "CSIS", "Rank", &btd_opts.csis.rank,
 					0, UINT8_MAX);
+	parse_config_bool(config, "CSIS", "AutoAcceptMembers",
+					&btd_opts.csis.auto_accept);
 }
 
 static bool parse_cs_role(GKeyFile *config, const char *group,
@@ -1540,6 +1543,7 @@ static void init_defaults(void)
 
 	btd_opts.advmon.rssi_sampling_period = 0xFF;
 	btd_opts.csis.encrypt = true;
+	btd_opts.csis.auto_accept = true;
 
 	btd_opts.defaults.bcs.role = 0x03;
 	btd_opts.defaults.bcs.cs_sync_ant_sel = 0xFF;
diff --git a/src/main.conf b/src/main.conf
index 451a5281fe7e..502f6bcf3bd2 100644
--- a/src/main.conf
+++ b/src/main.conf
@@ -395,6 +395,12 @@
 # Defaults to 0
 #Rank = 0
 
+# Accept Just Works pairing requests from other members of a coordinated
+# set without calling the agent, once a member of the same set has been
+# paired. Numeric Comparison and passkey requests still use the agent.
+# Defaults to true
+#AutoAcceptMembers = true
+
 [AVDTP]
 # AVDTP L2CAP Signalling Channel Mode.
 # Possible values:
diff --git a/src/set.c b/src/set.c
index 4ca2f78c3702..36105c20ac9a 100644
--- a/src/set.c
+++ b/src/set.c
@@ -258,28 +258,32 @@ done:
 		set_connect_next(set);
 }
 
-static void foreach_rsi(void *data, void *user_data)
+static bool rsi_match(struct btd_device_set *set, struct bt_ad_data *ad)
 {
-	struct bt_ad_data *ad = data;
-	struct btd_device_set *set = user_data;
 	struct bt_crypto *crypto;
 	uint8_t res[3];
+	bool ret;
 
 	if (ad->type != BT_AD_CSIP_RSI || ad->len < 6)
-		return;
+		return false;
 
 	crypto = bt_crypto_new();
 	if (!crypto)
-		return;
+		return false;
 
-	if (!bt_crypto_sih(crypto, set->sirk, ad->data + 3, res)) {
-		bt_crypto_unref(crypto);
-		return;
-	}
+	ret = bt_crypto_sih(crypto, set->sirk, ad->data + 3, res);
 
 	bt_crypto_unref(crypto);
 
-	if (memcmp(ad->data, res, sizeof(res)))
+	return ret && !memcmp(ad->data, res, sizeof(res));
+}
+
+static void foreach_rsi(void *data, void *user_data)
+{
+	struct bt_ad_data *ad = data;
+	struct btd_device_set *set = user_data;
+
+	if (!rsi_match(set, ad))
 		return;
 
 	/* Attempt to use existing gatt_db from set if device has never been
@@ -387,6 +391,52 @@ bool btd_set_remove_device(struct btd_device_set *set,
 	return true;
 }
 
+struct member_match {
+	struct btd_device_set *set;
+	bool found;
+};
+
+static void foreach_member_rsi(void *data, void *user_data)
+{
+	struct member_match *match = user_data;
+
+	if (!match->found && rsi_match(match->set, data))
+		match->found = true;
+}
+
+static bool match_paired(const void *data, const void *user_data)
+{
+	struct btd_device *device = (void *) data;
+
+	return device != user_data &&
+		device_is_paired(device, btd_device_get_bdaddr_type(device));
+}
+
+bool btd_set_has_paired_member(struct btd_device *device)
+{
+	struct btd_adapter *adapter = device_get_adapter(device);
+	const struct queue_entry *entry;
+
+	for (entry = queue_get_entries(set_list); entry; entry = entry->next) {
+		struct member_match match = { entry->data, false };
+
+		if (match.set->adapter != adapter)
+			continue;
+
+		if (!queue_find(match.set->devices, match_paired, device))
+			continue;
+
+		if (queue_find(match.set->devices, NULL, device))
+			return true;
+
+		btd_device_foreach_ad(device, foreach_member_rsi, &match);
+		if (match.found)
+			return true;
+	}
+
+	return false;
+}
+
 const char *btd_set_get_path(struct btd_device_set *set)
 {
 	return set->path;
diff --git a/src/set.h b/src/set.h
index 2307218c4a0b..8b2933c4cee9 100644
--- a/src/set.h
+++ b/src/set.h
@@ -18,4 +18,5 @@ struct btd_device_set *btd_set_add_device(struct btd_device *device,
 						uint8_t size);
 bool btd_set_remove_device(struct btd_device_set *set,
 						struct btd_device *device);
+bool btd_set_has_paired_member(struct btd_device *device);
 const char *btd_set_get_path(struct btd_device_set *set);
-- 
2.56.1

