Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452879;
	b=Ab6tPbnRPkBf8IHrqFACNquAx+F6V9Z83qgyofQ+8xlr3+9GkUmhoy3/agHMpDf+00wY
	 erUJ53RZs+lqvZJ2TlqJDtOrKgnp4KsPWFfMbu9OEhK8oO6gc4fc4SKJflfqm9tYzIyHJ
	 dgxuafw05Z6a3O13+C95wluUNrHb2ETpPbtGWBDmxaKdLQcQjUO8cyGy/PGrLPUXLFDyx
	 hUgapTEgCGmRdB5yJbNCoibUZCebfwhjETX8Er3SiBDna53WTwknP35UG74Dw+G6QyQdv
	 7cP7+uZ773XYA7IS254pAK8r9/mXcgtDxpdjHm+rs2GbAcXIWWOndgqAjSW5tkma+pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NyFDP84F9Jjyvi9Y0CiX+8t4MckjIbQ79bkTiJ4lTsM=;
	b=FyVc8Quudkta9ALNNJZBHqfPefF9TUcKmLBCCcyYtwN2aK/vPfmFCrtb78GKOYFeJHaD
	 cNB9GQXZLSvf7WbxxMnUlrPktTzCoSzrcR5kJLlURTwsQgQetlz0RuXkTK/adJIvqiQV0
	 nyOZCFUC0jN5DKTu1RfNow0qinkbpLXEBTVcmIbYYf5G/e87sgBxEd/vyMPP6kFDdEONs
	 nGjtyZM5OlHTAzlXvelGRIJotsxHUi6nux2j42cC6twjJ2k3WtkvyUemWD690BKuZ1HGz
	 Sl39zuLIJcMfLc/tnbLdG1RUoLW5/TxutBRXtRkU5KeUHVktZ/schLMb9q7ABCTDB3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnNuF6Gg;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F0F606A68B
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 10:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F0F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnNuF6Gg
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c598e30a5a8so729091166b.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 02:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798452878; x=1799057678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyFDP84F9Jjyvi9Y0CiX+8t4MckjIbQ79bkTiJ4lTsM=;
        b=KnNuF6Gg1pjT1p8v3UPTHqaOd2i8a/aKstkpiIKke5HUQms2st1hn68V4SP10AVrxe
         wpNldO7GVs5DRi5ZgamlPCPv0CfNpLCSPithQrxaD9NMgF1tlVvuITibkw8U2GvWuzi2
         JBhsSI4LZs4F7JPcjlFlpBtGaGkhJNPT4HsY62lKoDK8N5x/HPjA1mMqIm1xGKjmOt3v
         AZb6PUgdXyat8TpCHiQVdW6J66f3Bvhv86pOQ6Ffunk0RFvGflW0gWk54sSMx9FIlxnH
         ZJ+NlkF1OYuiiWuJm0MSfd6wXiqKb/oyp+V8o76KtG6rHnud7fACcXMRZ6SOFobwAqvz
         /KAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452878; x=1799057678;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NyFDP84F9Jjyvi9Y0CiX+8t4MckjIbQ79bkTiJ4lTsM=;
        b=kneYERLsVC8XXTSK4S2W/N2GZpd7XGIzHJcjD0eqQhsi+Kh7+MMjmhvDg2UHEn/R94
         dbyc8lDC/Ay8n5HBj+XVCRi/hYkOVzTf9JwJOCe20Xti3I6pnQUOYHllk+NQXUPNCRUD
         RVZwGwGtzGPFp3ak5QDoo1gyIVnpy2psNy+dPBN0jCkF0Z/+zWzUqX1JHE6UV9OcmBlY
         DSqPiieWNkmnJr/18HdSA8j+QylMRa6tvoNFpYz6SLBQtX0C6oerZGztzsLn9/C7j5df
         EiCsfJXCObgI5AFumMXZLDtAfAGH1wzmkax4h3MpEFUyr8KQUEhb5Hr1NsiL0jqIPob/
         ycqQ==
X-Gm-Message-State: AB4q+uFgkLrpdHnAvLZIwtMy4nwLT3xtlC4Rq5bOsWr/f+bVGlsxaFN0
	VQbZ6gfnkd3+V+EqgiDA312toXJ8QwEOUddRGq8lP9ehHjErRrQmlyLIMhKMd3sb
X-Gm-Gg: AZFdTZeMoJB6UDK4NlDr4BITwmLj0F0tpEVs1hns1R8udkFVwZCXMkOc3PPh+3om/ju
	AP9vs6JX38ucpqUQg1eSFPIPgVNQcSdXYwFmHTXrq4NtTmQfyosWH28oV2+4efTbI/rhuhPwD7W
	eQWN9hpz+bGV2chuVrMYdDYGioi8Tyo+KPzqbng4BFa6bsbo2VKNzFljpavKAGbxrGhkzFqvftD
	bootnzeD26terIoFNZ4eKxskRVU9GjFPt2GI9z7ja5X1cHllQbwZ5prjY3ju4OGqpx2uZSM4Fq7
	wrucPMGrcofecQIgAUjV1ke43UNT/q7NU33jc32FHX7+znbcOs40vsnrId3RzDBl+UMzz5TyrXU
	WH0lKewh1E8t67BuH9EasFEN6T6DJDZ1ejPZCWKHKs1bHPxrwOQFA/7FzNeNcT15NUOiPxFujIi
	KrsVydHXN+b44QOfl02ncJ43RBI5ZFX65TTQadZJKweJY/MulmFFCs/J057SEy5DJhRh3XVFngh
	Ua00dALLx8DN/7OEIS2PzrQSQPxj0S0hhOgzUOHQivUc2+Q2vhbPVT4GzpMEgbrecAwgq0kvh+s
	yks+rpGR4w7LBzqCT2Dzq8DGnTThJsCUPAgN1/yErDGXqSUd2y0RqyfO3uMGnlgkZXgg4EDlZn/
	U94jHVTXwndw=
X-Received: by 2002:a17:907:8692:b0:c55:fb80:dbbc with SMTP id a640c23a62f3a-c59ea5e33cemr1197746866b.3.1798452877202;
        Mon, 28 Dec 2026 02:14:37 -0800 (PST)
Received: from andromeda (h-155-4-132-88.NA.cust.bahnhof.se. [155.4.132.88])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm752844266b.62.2026.12.28.02.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:14:36 -0800 (PST)
From: =?UTF-8?q?August=20H=C3=B6gbom?= <august.hogbom@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	=?UTF-8?q?August=20H=C3=B6gbom?= <august.hogbom@gmail.com>
Subject: [PATCH 1/2] settings: Persist HoG Report Map in GATT cache
Date: Mon, 28 Dec 2026 11:14:25 +0100
Message-ID: <20261228101426.343515-1-august.hogbom@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some HID over GATT devices, such as the Acer Nitro NGR300, refuse to
serve the Report Map characteristic (0x2a4b) again on a bonded reconnect
after bluetoothd has restarted. The read fails with Insufficient
Encryption and the HoG profile cannot create the uHID device, so the
controller connects but provides no input.

HoG already caches the Report Map in the in-memory GATT database once
the uHID device has been created, but the cache file only stores the
attribute layout and the Database Hash. Store the cached Report Map in
a separate [ReportMap] group, keyed by value handle, and restore it into
the GATT database when the cache is loaded. The group is cleared and
rebuilt on every store so stale handles cannot be restored after the
attribute layout changes.

Link: https://github.com/bluez/bluez/issues/2939
Assisted-by: OpenCode:deepseek-flash
Signed-off-by: August Högbom <august.hogbom@gmail.com>
---
 doc/settings-storage.txt |  11 +++-
 src/settings.c           | 119 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 127 insertions(+), 3 deletions(-)

diff --git a/doc/settings-storage.txt b/doc/settings-storage.txt
index 8bd677e24..5d3fc9dca 100644
--- a/doc/settings-storage.txt
+++ b/doc/settings-storage.txt
@@ -184,7 +184,7 @@ Cache directory file format
 ============================
 
 Each file, named by remote device address, may includes multiple groups
-(General, ServiceRecords, Attributes, Endpoints, NameResolving).
+(General, ServiceRecords, Attributes, ReportMap, Endpoints, NameResolving).
 
 In ServiceRecords, SDP records are stored using their handle as key
 (hexadecimal format).
@@ -231,6 +231,15 @@ how to interpret rest of value:
     value:uuid
     uuid
 
+In [ReportMap] group the value of the HID Report Map characteristic (0x2a4b)
+is stored using its value handle as key (hexadecimal format). Some HID over
+GATT devices refuse to serve the Report Map again on a bonded reconnect, so
+the cached value is restored together with the GATT database.
+
+Sample [ReportMap] section:
+  [ReportMap]
+  0026=05010905a101...
+
 Sample Attributes section:
   [Attributes]
   0001=2800:0005:1801
diff --git a/src/settings.c b/src/settings.c
index 3f92573af..e2b8b622d 100644
--- a/src/settings.c
+++ b/src/settings.c
@@ -13,6 +13,7 @@
 
 #include <stdbool.h>
 #include <errno.h>
+#include <string.h>
 
 #include <glib.h>
 
@@ -30,6 +31,10 @@
 #define GATT_INCLUDE_UUID_STR "2802"
 #define GATT_CHARAC_UUID_STR "2803"
 
+#define GATT_CHARAC_REPORT_MAP_UUID 0x2A4B
+
+#define REPORT_MAP_GROUP "ReportMap"
+
 static ssize_t str2val(const char *str, uint8_t *val, size_t len)
 {
 	const char *pos = str;
@@ -44,6 +49,21 @@ static ssize_t str2val(const char *str, uint8_t *val, size_t len)
 	return i;
 }
 
+static char *val2str(const uint8_t *val, size_t len)
+{
+	char *str;
+	size_t i;
+
+	str = g_malloc(len * 2 + 1);
+
+	for (i = 0; i < len; i++)
+		sprintf(str + (i * 2), "%02hhx", val[i]);
+
+	str[len * 2] = '\0';
+
+	return str;
+}
+
 static void load_desc_value(struct gatt_db_attribute *attrib, int err,
 							void *user_data)
 {
@@ -306,6 +326,55 @@ static int gatt_db_load(struct gatt_db *db, GKeyFile *key_file, char **keys)
 	return 0;
 }
 
+static void restore_report_maps(struct gatt_db *db, GKeyFile *key_file)
+{
+	char **keys, **key;
+
+	keys = g_key_file_get_keys(key_file, REPORT_MAP_GROUP, NULL, NULL);
+	if (!keys)
+		return;
+
+	for (key = keys; *key; key++) {
+		char *hex;
+		uint16_t handle;
+		size_t hex_len, len;
+		uint8_t *buf;
+		struct gatt_db_attribute *attr;
+
+		if (sscanf(*key, "%04hx", &handle) != 1)
+			continue;
+
+		hex = g_key_file_get_string(key_file, REPORT_MAP_GROUP, *key,
+									NULL);
+		if (!hex)
+			continue;
+
+		hex_len = strlen(hex);
+		len = hex_len / 2;
+
+		if (!len || (hex_len % 2)) {
+			g_free(hex);
+			continue;
+		}
+
+		buf = g_malloc(len);
+		if (str2val(hex, buf, len) != (ssize_t) len) {
+			g_free(buf);
+			g_free(hex);
+			continue;
+		}
+		g_free(hex);
+
+		attr = gatt_db_get_attribute(db, handle);
+		if (attr)
+			gatt_db_attribute_write(attr, 0, buf, len, 0, NULL,
+								NULL, NULL);
+		g_free(buf);
+	}
+
+	g_strfreev(keys);
+}
+
 int btd_settings_gatt_db_load(struct gatt_db *db, const char *filename)
 {
 	char **keys;
@@ -328,6 +397,8 @@ int btd_settings_gatt_db_load(struct gatt_db *db, const char *filename)
 	}
 
 	err = gatt_db_load(db, key_file, keys);
+	if (!err)
+		restore_report_maps(db, key_file);
 
 	g_strfreev(keys);
 	g_key_file_free(key_file);
@@ -353,6 +424,24 @@ static void db_hash_read_value_cb(struct gatt_db_attribute *attrib,
 	*hash = value;
 }
 
+struct attr_value {
+	const uint8_t *value;
+	size_t length;
+};
+
+static void attr_read_value_cb(struct gatt_db_attribute *attrib, int err,
+				const uint8_t *value, size_t length,
+				void *user_data)
+{
+	struct attr_value *out = user_data;
+
+	if (err || !value || !length)
+		return;
+
+	out->value = value;
+	out->length = length;
+}
+
 static void store_desc(struct gatt_db_attribute *attr, void *user_data)
 {
 	struct gatt_saver *saver = user_data;
@@ -381,10 +470,10 @@ static void store_chrc(struct gatt_db_attribute *attr, void *user_data)
 {
 	struct gatt_saver *saver = user_data;
 	GKeyFile *key_file = saver->key_file;
-	char handle[6], value[100], uuid_str[MAX_LEN_UUID_STR];
+	char handle[6], vhandle[6], value[100], uuid_str[MAX_LEN_UUID_STR];
 	uint16_t handle_num, value_handle;
 	uint8_t properties;
-	bt_uuid_t uuid, hash_uuid;
+	bt_uuid_t uuid, hash_uuid, report_map_uuid;
 
 	if (!gatt_db_attribute_get_char_data(attr, &handle_num, &value_handle,
 						&properties, &saver->ext_props,
@@ -396,6 +485,31 @@ static void store_chrc(struct gatt_db_attribute *attr, void *user_data)
 	sprintf(handle, "%04hx", handle_num);
 	bt_uuid_to_string(&uuid, uuid_str, sizeof(uuid_str));
 
+	/*
+	 * Persist the Report Map if it has been cached in the GATT database.
+	 * Some controllers only serve it while pairing and reject reads on
+	 * subsequent reconnects, which prevents HoG from creating the uHID
+	 * device.
+	 */
+	bt_uuid16_create(&report_map_uuid, GATT_CHARAC_REPORT_MAP_UUID);
+	if (!bt_uuid_cmp(&uuid, &report_map_uuid)) {
+		struct gatt_db_attribute *val_attr;
+		struct attr_value rm = {};
+
+		val_attr = gatt_db_get_attribute(saver->db, value_handle);
+		if (val_attr)
+			gatt_db_attribute_read(val_attr, 0, BT_ATT_OP_READ_REQ,
+						NULL, attr_read_value_cb, &rm);
+		if (rm.value && rm.length) {
+			char *hex = val2str(rm.value, rm.length);
+
+			sprintf(vhandle, "%04hx", value_handle);
+			g_key_file_set_string(key_file, REPORT_MAP_GROUP,
+							vhandle, hex);
+			g_free(hex);
+		}
+	}
+
 	/* Store Database Hash  value if available */
 	bt_uuid16_create(&hash_uuid, GATT_CHARAC_DB_HASH);
 	if (!bt_uuid_cmp(&uuid, &hash_uuid)) {
@@ -508,6 +622,7 @@ void btd_settings_gatt_db_store(struct gatt_db *db, const char *filename)
 
 	/* Remove current attributes since it might have changed */
 	g_key_file_remove_group(key_file, "Attributes", NULL);
+	g_key_file_remove_group(key_file, REPORT_MAP_GROUP, NULL);
 
 	saver.key_file = key_file;
 	saver.db = db;
-- 
2.56.1

