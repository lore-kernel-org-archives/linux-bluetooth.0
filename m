Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256576;
	b=j1awYTVZmNgm5CPb09Y7sfLfvQcSgODCEKftHH01o4xsETjbBd3yKP2cjr8Uv3W6wuWn
	 vOOAOBnnwJk/EmSqHZcMdhClHrtWLEjsrxpzjw2ObRgZPpU+3wjnllGgV9RxddFaElTLZ
	 Wz+JyUq0slj1jVxgYhbKi0qGxVBJMSzBI7g/dBKUbD402kFOpmFRcs8/zGVrR9vg842be
	 cE9a1IfqRHcBQwQ5JbLro8sMRpGW5QuBT/6EHI05WOSYGYab8NToEt8hdadTuf5gm2n1c
	 Ieba9A+JzIWwUnrj/3s4ngYmWG+YE/tNVy7xTAZbKMPjzwS1NmP4ZOZtQMVL0Gpmlkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RHl5MwGyjtCD+ue6ZBiONtgDP78vivnUqdN9TOH1pyk=;
	b=e3FQSMsJqSClkDM1TiwTh5+geN1NfcfFH9nuvQUCrWbqgQpBvEpUww7hF8ecMX4lqD7D
	 AVj/Gws7bJ+2OYOOI98StNTxmtEWDMInCTM/jlxMZjjdmriLJSFdKav7uXl010RBaC4yx
	 HXH0TUvJTghbSQ0vO3MTahnD3AlZbSSzZgQJXymvgQQ51K4XCzEUWqNbFATHXzUOWDwbG
	 VWgo9FQ2pOdPCHVPPlC5U1gMQd885qFkxAvooe6EAlG8mY+Vn5riVmGbYHDgSf/2D/GFS
	 7rVzrfe7l4oQ9gg4p+CsdmoyyA7po7adbupv+nJqqLjgLHAVOOQB7QLwhe7GIb7SHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dickson.st;
	spf=pass smtp.mailfrom=dickson.st;
	dkim=pass header.d=dickson-st.20260707.gappssmtp.com header.i=@dickson-st.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ryTsj08a;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB38606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 03:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FB38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dickson.st
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dickson.st
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dickson-st.20260707.gappssmtp.com header.i=@dickson-st.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ryTsj08a
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa42d64daso6311116eec.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 19:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dickson-st.20260707.gappssmtp.com; s=20260707; t=1798256573; x=1798861373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RHl5MwGyjtCD+ue6ZBiONtgDP78vivnUqdN9TOH1pyk=;
        b=ryTsj08abY+gAxmMvI08GHK7g35ZEQN+PvPdDhsQhCLLaIiI5qHhlMBJrPq3DIIdAM
         wdgUe1sXCpX7SIlIJlZsItsPyVuRFD6wS6ACwYRQ7jXFsW5498FrjSVBb6tktz7X0wLM
         LnXj9BoDmH6XUx/4khA5w6CqR6KbvI+vjGUbz4lg8exPxWUVApG/sj8nM7IJA8BREZn7
         2e0185UmHCaBSY4SKZ/UMdBQIAbO8lBZZ2gHajrlLbCo/uEySaO9Zb0auXrbldNdFEgr
         S25kNf8N4bxFApwVKoEBRJjjJFDptK1ojeYDwVwYUDS3s5hnmYW/bef3nAJzjCH3GVto
         CqUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256573; x=1798861373;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHl5MwGyjtCD+ue6ZBiONtgDP78vivnUqdN9TOH1pyk=;
        b=hEWSkNG12mELVtJDYbh/h4hLjFtE6uS7E1IXWt/GDYorYQKti19esQugVB9IbTvS0t
         U7gA3bBdqQ1jYLG3/chcOMOE1YUVht+HACNjzVFVV0d+UITmI1Xi/P0cpHVl2HUkrx3y
         xmvmMZDmotYRO+qz/L9p3kHcLpn12UEs+l4L64Wyw7kxPH41//D7YUPJK8noBrpzH4oo
         uhcPA3VaUDt83rJ1b5B36FXJDaq1/gsb4fAS1b2lVnuDssqroxzZRmqrTPwD8Q9UOsUL
         ZfOVBfjZm4oyj00RtkOLBZts/iffyWcSaksIzohzAcSmMsCNe2uB6kLBnhY2ifzbtFq6
         yj7A==
X-Gm-Message-State: AB4q+uHepCZcBAcvFdpNnak/8qXQ3J6qJe3OnVbjuQcSwCy2yI8X22qD
	869cIaeT+v+JIoQ4nO7HUlHGRC/Px8tFD5cGcedKNRdwG+8hAy/pGORgwq6wkbtUTVJO4mlKaWM
	PMyweRdw=
X-Gm-Gg: AZFdTZc4oA93NzMyEsiy7tLHz4joVxqdpF1xKJuXQbKjBMae0xu6lDlUlKfCeOsKfdS
	4P578O5YdglZzOYjiYGxduQxcxPsiQPe77LjvbqzDX07cxJ6KnD/4UfbHeL7QkzoTkculEJxIkG
	oLfSA6HptFlihjR6KYCz4csbsmCXGuonhyg4GZ8YlIqRuVNODbDXyOLDKdlc1P1i5bl2LDqJpu6
	FAm5jplBPQ9zeORegXvc5pzWo8q507sV9OaUoSI4UddPwzUvMWQpboD/7uYzvpU2BbrRMdDxsq3
	Xe//UUQ8Pk/cEhGKEKlbDFUb4lZSskyKBX+Vm8Hn751jjN6acVFLWyKmQUfTQB9HOknPOOvM7Fk
	SAFjRc6UVkItuYNh90V/NFYB5v1eFF5rrcMJNiRa7f5kLmFksfzWFjEdpVuvhCQBvhnBDkqSE5p
	WzA6q5uX9V7EPe0H5aKygFRIfr3vQ+7zao8eZzeWfFwfRWlsPTb0MZrZsv3oGcyMZhQ5l3MSaPv
	yyrpo+8RmtudLqVvknR4hIN2Od6HOJXE63bfkktb7Wyb/GkQGY1oUBUB5jj1/e4/29rfWfH4GXE
	3Zj5kWx8//DxBzcXXcpue8SPUkXzGY0jN9T2rfffcVXW26X+jbg=
X-Received: by 2002:a05:7300:434b:b0:387:717a:9086 with SMTP id 5a478bee46e88-38b277ec23emr18738720eec.21.1798256573097;
        Fri, 25 Dec 2026 19:42:53 -0800 (PST)
Received: from t560.lan ([2403:5813:85c0::5a4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm13519776eec.9.2026.12.25.19.42.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:51 -0800 (PST)
From: Jason Lewis <jason@dickson.st>
To: linux-bluetooth@vger.kernel.org
Cc: luiz.dentz@gmail.com
Subject: [PATCH BlueZ 1/2] shared/ad: Fix regression in pattern matching
Date: Sat, 26 Dec 2026 14:42:33 +1100
Message-ID: <20261226034234.509114-1-jason@dickson.st>
X-Mailer: git-send-email 2.47.3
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

Without controller offload, advertisement monitor patterns for names and
service UUIDs never match, and patterns for service data only match if
the UUID is left out. A client that needs those has to keep a discovery
running instead of scanning passively.

They all matched until commit bc2ab4ba3c61 ("shared/ad: Make use of
util_iov_pull_* to parse data"), which moved these fields out of the
queue that patterns are matched against. Commit b0656c2cf14d ("Pattern
match on service- and manufacturer data") only restored part of it.

Match the patterns against the received data, field by field, instead of
against the parsed struct bt_ad. A pattern is defined as a type, an
offset and the bytes expected there, which is also how it is passed to
controllers that support offloading. The parsed data can't fully answer
that, since it doesn't keep whether a name was shortened or a UUID list
incomplete, and handling each type separately is how they got to behave
differently.

Adverts that are empty, or that bt_ad_new_with_data() rejects, now have
to match a monitor as well. They were previously let through.

Fixes: bc2ab4ba3c61 ("shared/ad: Make use of util_iov_pull_* to parse data")
Fixes: b0656c2cf14d ("Pattern match on service- and manufacturer data")
Closes: https://github.com/bluez/bluez/issues/901
Closes: https://github.com/bluez/bluez/issues/1176
Closes: https://github.com/bluez/bluez/issues/2110
Assisted-by: Claude:claude-opus-5-6
---
Found with bathroom scales that can only be told apart by their name or
service UUID.

Which patterns match, by version of the matching code:

  Pattern at offset 0         <= 5.68  5.69-5.70  >= 5.71  patched
  ----------------------------------------------------------------
  Flags                       yes      yes        yes      yes
  Name                        yes      no         no       yes
  Service UUID list           yes      no         no       yes
  Service data, with UUID     yes      no         no       yes
  Service data, without UUID  no       no         yes      no
  Manufacturer data           yes      no         yes      yes

So a client that works around the current behavior by leaving out the
service data UUID would need updating. That already doesn't work with
controllers that support offloading.

Tested on an Intel 8260 (no offloading) with one monitor per pattern.
With this patch the scales are reported for flags, name and service UUID.
They send no service data, so I tested that with a BTHome sensor: a
temperature and humidity sensor that broadcasts its readings as service
data, with UUID 0xfcd2. With this patch it is reported for flags and for
service data with UUID, and with 5.82 only for flags.

This leaves bt_ad_new_with_data() used only by unit/test-eir. I can match
against the parsed data instead if that is preferred.

An earlier patch added matching for whole service UUIDs, but got no
review:
https://lore.kernel.org/r/20240825205817.70066-1-uhrmar@gmail.com

The code, tests and commit messages were written by Claude Code from my
bug report, and tested on my hardware.

 src/adapter.c     |  10 +--
 src/adv_monitor.c |  12 ++--
 src/adv_monitor.h |   2 +-
 src/shared/ad.c   | 172 +++++++++-------------------------------------
 src/shared/ad.h   |   2 +-
 5 files changed, 43 insertions(+), 155 deletions(-)

diff --git a/src/adapter.c b/src/adapter.c
index b1ce32523..d3057ea8b 100644
--- a/src/adapter.c
+++ b/src/adapter.c
@@ -7768,7 +7768,6 @@ void btd_adapter_device_found(struct btd_adapter *adapter,
 					bool monitoring)
 {
 	struct btd_device *dev;
-	struct bt_ad *ad = NULL;
 	struct eir_data eir_data;
 	bool name_known, discoverable;
 	char addr[18];
@@ -7790,18 +7789,13 @@ void btd_adapter_device_found(struct btd_adapter *adapter,
 	if (!btd_adv_monitor_offload_enabled(adapter->adv_monitor_manager) ||
 				(MGMT_VERSION(mgmt_version, mgmt_revision) <
 							MGMT_VERSION(1, 22))) {
-		if (bdaddr_type != BDADDR_BREDR)
-			ad = bt_ad_new_with_data(data_len, data);
-
 		/* During the background scanning, update the device only when
 		 * the data match at least one Adv monitor
 		 */
-		if (ad) {
+		if (bdaddr_type != BDADDR_BREDR) {
 			matched_monitors = btd_adv_monitor_content_filter(
 						adapter->adv_monitor_manager,
-						ad);
-			bt_ad_unref(ad);
-			ad = NULL;
+						data, data_len);
 			monitoring = matched_monitors ? true : false;
 		}
 	}
diff --git a/src/adv_monitor.c b/src/adv_monitor.c
index c7de01f72..e3563837d 100644
--- a/src/adv_monitor.c
+++ b/src/adv_monitor.c
@@ -166,7 +166,8 @@ struct app_match_data {
 };
 
 struct adv_content_filter_info {
-	struct bt_ad *ad;
+	const uint8_t *data;
+	size_t len;
 	struct queue *matched_monitors;	/* List of matched monitors */
 };
 
@@ -1876,7 +1877,7 @@ static void adv_match_per_monitor(void *data, void *user_data)
 
 	patterns = monitor->merged_pattern->patterns;
 	if (monitor->merged_pattern->type == MONITOR_TYPE_OR_PATTERNS &&
-				bt_ad_pattern_match(info->ad, patterns)) {
+			bt_ad_pattern_match(info->data, info->len, patterns)) {
 		goto matched;
 	}
 
@@ -1909,14 +1910,15 @@ static void adv_match_per_app(void *data, void *user_data)
  */
 struct queue *btd_adv_monitor_content_filter(
 				struct btd_adv_monitor_manager *manager,
-				struct bt_ad *ad)
+				const uint8_t *data, size_t len)
 {
 	struct adv_content_filter_info info;
 
-	if (!manager || !ad)
+	if (!manager || !data)
 		return NULL;
 
-	info.ad = ad;
+	info.data = data;
+	info.len = len;
 	info.matched_monitors = NULL;
 
 	queue_foreach(manager->apps, adv_match_per_app, &info);
diff --git a/src/adv_monitor.h b/src/adv_monitor.h
index c6bb8a68a..1dfe77b57 100644
--- a/src/adv_monitor.h
+++ b/src/adv_monitor.h
@@ -31,7 +31,7 @@ bool btd_adv_monitor_offload_enabled(struct btd_adv_monitor_manager *manager);
 
 struct queue *btd_adv_monitor_content_filter(
 				struct btd_adv_monitor_manager *manager,
-				struct bt_ad *ad);
+				const uint8_t *data, size_t len);
 
 void btd_adv_monitor_notify_monitors(struct btd_adv_monitor_manager *manager,
 					struct btd_device *device, int8_t rssi,
diff --git a/src/shared/ad.c b/src/shared/ad.c
index c772d4b51..2bca85658 100644
--- a/src/shared/ad.c
+++ b/src/shared/ad.c
@@ -37,10 +37,10 @@ struct bt_ad {
 	struct queue *data;
 };
 
-struct pattern_match_info {
-	struct bt_ad *ad;
-	struct bt_ad_pattern *current_pattern;
-	struct bt_ad_pattern *matched_pattern;
+struct ad_field {
+	uint8_t type;
+	uint8_t len;
+	const uint8_t *data;
 };
 
 struct bt_ad *bt_ad_new(void)
@@ -1322,156 +1322,48 @@ struct bt_ad_pattern *bt_ad_pattern_new(uint8_t type, size_t offset, size_t len,
 	return pattern;
 }
 
-static bool match_manufacturer(const void *data, const void *user_data)
+static bool pattern_match_field(const void *data, const void *match_data)
 {
-	const struct bt_ad_manufacturer_data *manufacturer_data = data;
-	const struct pattern_match_info *info = user_data;
-	const struct bt_ad_pattern *pattern;
-	uint8_t all_data[BT_EA_MAX_DATA_LEN];
-
-	if (!manufacturer_data || !info)
-		return false;
-
-	if (info->matched_pattern)
-		return false;
-
-	pattern = info->current_pattern;
+	const struct bt_ad_pattern *pattern = data;
+	const struct ad_field *field = match_data;
 
-	if (!pattern || pattern->type != BT_AD_MANUFACTURER_DATA)
+	if (pattern->type != field->type)
 		return false;
 
-	/* Take the manufacturer ID into account */
-	if (manufacturer_data->len + 2 < pattern->offset + pattern->len)
+	if (field->len < pattern->offset + pattern->len)
 		return false;
 
-	memcpy(&all_data[0], &manufacturer_data->manufacturer_id, 2);
-	memcpy(&all_data[2], manufacturer_data->data, manufacturer_data->len);
-
-	if (!memcmp(all_data + pattern->offset, pattern->data,
-							pattern->len)) {
-		return true;
-	}
-
-	return false;
+	return !memcmp(field->data + pattern->offset, pattern->data,
+								pattern->len);
 }
 
-static bool match_service(const void *data, const void *user_data)
-{
-	const struct bt_ad_service_data *service_data = data;
-	const struct pattern_match_info *info = user_data;
-	const struct bt_ad_pattern *pattern;
-
-	if (!service_data || !info)
-		return false;
-
-	if (info->matched_pattern)
-		return false;
-
-	pattern = info->current_pattern;
-
-	if (!pattern)
-		return false;
-
-	switch (pattern->type) {
-	case BT_AD_SERVICE_DATA16:
-	case BT_AD_SERVICE_DATA32:
-	case BT_AD_SERVICE_DATA128:
-		break;
-	default:
-		return false;
-	}
-
-	if (service_data->len < pattern->offset + pattern->len)
-		return false;
-
-	if (!memcmp(service_data->data + pattern->offset, pattern->data,
-							pattern->len)) {
-		return true;
-	}
-
-	return false;
-}
-
-static bool match_ad_data(const void *data, const void *user_data)
-{
-	const struct bt_ad_data *ad_data = data;
-	const struct pattern_match_info *info = user_data;
-	const struct bt_ad_pattern *pattern;
-
-	if (!ad_data || !info)
-		return false;
-
-	if (info->matched_pattern)
-		return false;
-
-	pattern = info->current_pattern;
-
-	if (!pattern || ad_data->type != pattern->type)
-		return false;
-
-	if (ad_data->len < pattern->offset + pattern->len)
-		return false;
-
-	if (!memcmp(ad_data->data + pattern->offset, pattern->data,
-								pattern->len)) {
-		return true;
-	}
-
-	return false;
-}
-
-static void pattern_match(void *data, void *user_data)
+struct bt_ad_pattern *bt_ad_pattern_match(const uint8_t *data, size_t len,
+							struct queue *patterns)
 {
-	struct bt_ad_pattern *pattern = data;
-	struct pattern_match_info *info = user_data;
-	struct bt_ad *ad;
-	void *matched = NULL;
+	struct iovec iov = {
+		.iov_base = (void *) data,
+		.iov_len = len,
+	};
+	uint8_t elen;
 
-	if (!pattern || !info)
-		return;
+	if (!data)
+		return NULL;
 
-	if (info->matched_pattern)
-		return;
+	while (util_iov_pull_u8(&iov, &elen)) {
+		struct bt_ad_pattern *pattern;
+		struct ad_field field;
 
-	info->current_pattern = pattern;
-	ad = info->ad;
+		if (elen == 0 || elen > iov.iov_len)
+			break;
 
-	if (!ad)
-		return;
+		util_iov_pull_u8(&iov, &field.type);
+		field.len = elen - 1;
+		field.data = util_iov_pull_mem(&iov, field.len);
 
-	switch (pattern->type) {
-	case BT_AD_MANUFACTURER_DATA:
-		matched = queue_find(ad->manufacturer_data, match_manufacturer,
-				user_data);
-		break;
-	case BT_AD_SERVICE_DATA16:
-	case BT_AD_SERVICE_DATA32:
-	case BT_AD_SERVICE_DATA128:
-		matched = queue_find(ad->service_data, match_service,
-				user_data);
-		break;
-	default:
-		matched = queue_find(ad->data, match_ad_data, user_data);
-		break;
+		pattern = queue_find(patterns, pattern_match_field, &field);
+		if (pattern)
+			return pattern;
 	}
 
-	if (matched)
-		info->matched_pattern = info->current_pattern;
-}
-
-struct bt_ad_pattern *bt_ad_pattern_match(struct bt_ad *ad,
-							struct queue *patterns)
-{
-	struct pattern_match_info info;
-
-	if (!ad || queue_isempty(patterns))
-		return NULL;
-
-	info.ad = ad;
-	info.matched_pattern = NULL;
-	info.current_pattern = NULL;
-
-	queue_foreach(patterns, pattern_match, &info);
-
-	return info.matched_pattern;
+	return NULL;
 }
diff --git a/src/shared/ad.h b/src/shared/ad.h
index 71be8727b..12010b8b1 100644
--- a/src/shared/ad.h
+++ b/src/shared/ad.h
@@ -188,5 +188,5 @@ int8_t bt_ad_get_tx_power(struct bt_ad *ad);
 struct bt_ad_pattern *bt_ad_pattern_new(uint8_t type, size_t offset,
 					size_t len, const uint8_t *data);
 
-struct bt_ad_pattern *bt_ad_pattern_match(struct bt_ad *ad,
+struct bt_ad_pattern *bt_ad_pattern_match(const uint8_t *data, size_t len,
 							struct queue *patterns);

base-commit: fc302ab6774cbf2ad20bd7a020bb0eff353863de
-- 
2.47.3

