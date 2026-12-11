Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007175;
	b=JDTCaE9Yj0epKaocLbkQamzrzspbrxQtsBIar8hmTiKbk99siszq1dA5nQN/yfqtRkL5
	 M8VR2q5lRPSWAbaJc9D0oUMMbXeg/HlWPCprdSsXrFveJKQvRGz/DYhxKXo0yKMXupZUg
	 6ttIf7VXVPkUq4aYQNgXJ5lTBBB8bwWObFHAm15Go/0VpwJ/4p1jpQloEahly2rS3N0pU
	 ecx6XtaJk1YZ79+sqHFMRK7jwvF5TK5iznmKqzxHU7Gt595UFhqzB3amGvWF5lRRZ6OcQ
	 60oEojGFIFm0IS7XY2iC3NYffPNiAFYufuCTMvlEPQ7YHFus4i6rnbv++uCZlFR+KIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mn6FryhUuYTnd4+3vHHhN87xA8aHs79OAPkkDM5cp2U=;
	b=4J7nh5GgAhcRDIZYpXgtdu6qrXfTl7EAHudxZ5OAHweC/geHewXFb3tdd6xlWKQVocwH
	 lQPn9Wh0jplIIomPoRL3U0yj2WwQF5VfULH5cNfZOxxdsoM5lCrxD6KIRFmvLDeI1g29p
	 yifyCvb7D1wkSgSuIW4jTPW+YDv/xxovjBE0xx7PcPXkAcjmA/+IKMkJl2XUr4r0XfCvg
	 mebigvTipe0ahDX3dp9+Tzwgqy6afrBVNhVqyHn4hfdx8mnQEgEbILlFX9+jZ5+HORqO/
	 zYeuWR42nem55nlfb1zT/GQyNNuze5py+rKiaO8m7iRrYq7reDURBQh/peSsatodJPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec4ejYy+;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E65606A331
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E65606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ec4ejYy+
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db2037c561so406750137.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007174; x=1797611974; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mn6FryhUuYTnd4+3vHHhN87xA8aHs79OAPkkDM5cp2U=;
        b=Ec4ejYy+ctU5Jpf8SwXpDvRSM7D5nUrmrtk3AV2xdQJ8JO9+y73rV7AyZNVbDPoelz
         4ehtuxt0Wb6HH/vITgGdjQJhv7kbHLJq5ugpetxQiCaEJHnX3N+dH3+ds2+SHCpW7o15
         zuLRZ+brmuEFCQgg+vEkPUOsDYbPxkFis7jqnM0O7q053PGSXgEC9ca+E0ESol2SAUq1
         WUx+oduWAeoKvwQl2E+fp5UnGOrtgOo/ltxkJtR5uQEzNHKuwE1BCsmCOQ3q5HDkOlst
         qKsaq09ri4V1v7mpLh1HZoEy1iBP+keac0lXKQtifCN56wc9hIulN8qeqJbxcDSVbyEW
         dhNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007174; x=1797611974;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mn6FryhUuYTnd4+3vHHhN87xA8aHs79OAPkkDM5cp2U=;
        b=13JxgerPnRLQthhNqrl+EXLJVcKeqQauCDpf4a1oT4NuYGE/B3XFRBBFefkJZ1xMYf
         XSAzvBIVDAs6dJshcmdPQdjuKLrc0QvicjBBDltIAB9ZG7yn1jHfariDpkDETthhF4Jw
         t80+H8y+six2nUHlFn6Q3MyERDydxTm4fONg9+IIW0+LCy9CkfcjTW64p+tH8/D6SNX/
         hfOlEbNc0RrwPVzxK164bmzyoi2l882LAs3XH7WD4QAz1O05E1rq+JgD2PohtSEVKV10
         1z9os8c7jVPO2xmJPnpgUbCjs+SIQSdpD2rtlossJRfmjsrUL9eZaudUjAGZFC7dws3M
         CeOw==
X-Gm-Message-State: AB4q+uEntisp1V5EorKBd0INeEjgu5r+43EoiYeScUZNIty2qkhU7nzy
	UJbo7IPEVPiTVV5bFUqpZ1hn58ZwHL+syn2KkpAFcNalLnmXwindSJ3s3x3L2v3J
X-Gm-Gg: AZFdTZecs10J/vtGd5he5AsZFth55akMDG/1BJIYCK0Wec4FcPx486Zm156V4xp4Dwd
	5HicRCgvW7NpFasjmUpBHS3TI1finTbuePPBTsqLlZx+vPtlk8tYOn8qvdDRzLpsoJxKuZqrdi6
	044+bvOgcpA+FuhVYlx7aKo+Lk73wWUMhBWk0yx3C+GefUpzmp6px+bLfErhciv5npGfHUuswR8
	7nDUgvCg4EJ8uFteuf7cmzb3TFkfJkU6LEKoO0KQ2eCLB8vxScbAMCYL8Cwjlxg8j+0nuR+SKC3
	ls3s8sY/yaVHgsSN1XYSYDOYHCVvfWfCsWS5vyLCfQExYl5rWvBh/JHimmtXM2V4UGB3cq6Z4Oo
	ylDBWgW1WGGScntkLlMaV1CC2PUTAMyjsAZijrt6Ffb68n53Bczf2Or+HExfaWs6xWBCtOOntgn
	GN4Sex00zlFOms5syFDwCfu/EOh2SgoEKYb2a9uKCFh4Pjqnjf87Sa+WlVk/2gte3Jqxnr/KVYt
	6/MSImOHo2sGc02VbZXS03XUQgmL8JddrHHJvn7rNNqTYIyt3B4ekTr71uAOHhDXD41D8n84W2d
	O8Beh8kzJbAWj32JJp96tObpLK5tW9UmIhMm70zTFqwfCqrYG8jh0e3daLlMDgXcaBxACpLMVe/
	4uh9N/jrQzBSXiO+3DxXVq3uUmERlyGWVy7bwVpTNEEwwsIUBT6aNkT3r4YnyoijEkZp4ZjQ2hd
	Xy
X-Received: by 2002:a05:6102:b12:b0:7db:1828:d616 with SMTP id ada2fe7eead31-7db7313e924mr2871898137.11.1797007173653;
        Fri, 11 Dec 2026 08:39:33 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72f12879sm1288440137.10.2026.12.11.08.39.32
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:39:33 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 1/2] device: Add option to auto-accept pairing of set members
Date: Fri, 11 Dec 2026 11:39:21 -0500
Message-ID: <20261211163922.4146035-2-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211163922.4146035-1-luiz.dentz@gmail.com>
References: <20261211163922.4146035-1-luiz.dentz@gmail.com>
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
pairing of devices not already paired whose RSI resolves to a set that
already has a paired member. Since each member generates its own RSI,
the agent is still called if another device advertises the same RSI, as
it can't be told apart from the member. The check is done before
looking up the agent, so it also works when there is no default agent.

Assisted-by: OpenCode:claude-opus-5.5
---
 src/btd.h     |   1 +
 src/device.c  |  11 ++++++
 src/main.c    |   4 ++
 src/main.conf |   8 ++++
 src/set.c     | 104 +++++++++++++++++++++++++++++++++++++++++++++-----
 src/set.h     |   1 +
 6 files changed, 119 insertions(+), 10 deletions(-)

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
index 08a921cef4e5..fd02b38c7423 100644
--- a/src/device.c
+++ b/src/device.c
@@ -7983,6 +7983,17 @@ int device_confirm_passkey(struct btd_device *device, uint8_t type,
 		}
 	}
 
+	/* Another member of the coordinated set has been paired, so the
+	 * user has already indicated the intent to pair with the set.
+	 */
+	if (confirm_hint && btd_opts.csis.auto_accept &&
+				!device_is_paired(device, type) &&
+				btd_set_has_paired_member(device)) {
+		btd_adapter_confirm_reply(device->adapter, &device->bdaddr,
+							type, TRUE);
+		return 0;
+	}
+
 	auth = new_auth(device, type, AUTH_TYPE_CONFIRM, FALSE);
 	if (!auth)
 		return -EPERM;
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
index 451a5281fe7e..063e6853261d 100644
--- a/src/main.conf
+++ b/src/main.conf
@@ -395,6 +395,14 @@
 # Defaults to 0
 #Rank = 0
 
+# Accept Just Works pairing requests from other members of a coordinated
+# set without calling the agent, once a member of the same set has been
+# paired. A member is recognized by an RSI resolving with the SIRK of the
+# set, so if another device advertises the same RSI the agent is called.
+# Numeric Comparison and passkey requests still use the agent.
+# Defaults to true
+#AutoAcceptMembers = true
+
 [AVDTP]
 # AVDTP L2CAP Signalling Channel Mode.
 # Possible values:
diff --git a/src/set.c b/src/set.c
index 4ca2f78c3702..f37b87084dcb 100644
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
@@ -387,6 +391,86 @@ bool btd_set_remove_device(struct btd_device_set *set,
 	return true;
 }
 
+struct member_match {
+	struct btd_device_set *set;
+	struct btd_device *device;
+	const uint8_t *rsi;
+	bool copied;
+};
+
+static void foreach_member_rsi(void *data, void *user_data)
+{
+	struct bt_ad_data *ad = data;
+	struct member_match *match = user_data;
+
+	if (!match->rsi && rsi_match(match->set, ad))
+		match->rsi = ad->data;
+}
+
+static void foreach_copy_rsi(void *data, void *user_data)
+{
+	struct bt_ad_data *ad = data;
+	struct member_match *match = user_data;
+
+	if (ad->type == BT_AD_CSIP_RSI && ad->len >= 6 &&
+				!memcmp(ad->data, match->rsi, 6))
+		match->copied = true;
+}
+
+static void foreach_copy(struct btd_device *device, void *data)
+{
+	struct member_match *match = data;
+
+	if (device == match->device || match->copied)
+		return;
+
+	btd_device_foreach_ad(device, foreach_copy_rsi, match);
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
+		struct member_match match = { entry->data, device, NULL,
+								false };
+
+		if (match.set->adapter != adapter)
+			continue;
+
+		if (!queue_find(match.set->devices, match_paired, device))
+			continue;
+
+		btd_device_foreach_ad(device, foreach_member_rsi, &match);
+		if (!match.rsi)
+			continue;
+
+		/* Each member generates its own RSI, so the same one advertised
+		 * by another device means one of them has copied it and they
+		 * can't be told apart.
+		 */
+		btd_adapter_for_each_device(adapter, foreach_copy, &match);
+		if (match.copied) {
+			DBG("RSI of %s advertised by another device",
+						device_get_path(device));
+			return false;
+		}
+
+		return true;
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

