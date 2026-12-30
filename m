Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675143;
	b=mAc2peGEWv9PHeVESzMCfC0ZkYjfRhUN92Irnq+RU4cCk/UB9q9C7R7iX/+lexLY4RIY
	 jMpELaSQWV9hQ286YrBMJAmmDo8OLrf9ygyhuHPuU+cRTRC9Tm/IoSSmlLMezRzJfWgl2
	 qJQlffBgJXM/U1I10/FGAAxuLrbEJg484DrX4Vvg1loPU4KAir+yXoqyVnAVZPVwGBLUu
	 skXyUleutn7o4tw1HBueH/fKre4KVYcgEBaMZngayJRi5318qbXG50b3liuj6ieZTFm9d
	 5USArWO68JG3sjMKfFMUSxr12n6oMF4olkJ/YiwqiZQ1Um+akfrXjwcKLkamFsTK4PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z9z9aumUyCMrU9Q6OhqPHYHrKJFFXuBY38ZgisKxFy8=;
	b=td3PUoaS3RM25QozvxQ2zLmH6Jp03uSPFymOOOrIGVda8uQl8qxeLO4m0vuf/4S5ZGVl
	 1eCtGlLhY1jnE3frJTcbzdODOU3NIKNEAfm7gygiJ7a/HaF5/v9P5PnaXv4JQKTbZ0059
	 +HoSNnH4mv7vEuBzukGIm6/OgFAWRlH2ZcDJKGlTlVXREvlby2ZqFAdTZL5A1FwZJfyRJ
	 FBpEtERBnXlRVVS+BzHX9rYahNJZtNuMlT0EhhA1I7xfP9nZ/4z7Ed/qZGFjHCU+nCHsZ
	 sZ3wNSt0yBSs6AH8n7QMEun0K6DHXSBNv6u/xGP1RUhiqoelT0HVjwImDeb7hYO8flw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDZBJste;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B65A606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 23:59:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B65A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UDZBJste
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so39948575e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798675141; x=1799279941; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z9z9aumUyCMrU9Q6OhqPHYHrKJFFXuBY38ZgisKxFy8=;
        b=UDZBJsteDUY5rXQZz3MlcTGgBaWCSgxDUeD6j9gUGmtczvjmfgXsLUQ7hSZGJ8fkMj
         bJWn2radDYnvpESFyWpnqEm0sHZqk6ldhDF+3BCY1yVCqIDTiuWH1P62Auv4ZzYl6DTX
         ODMAuszCHh4pDnHL+cjHlQg/Cfsp7x672PXGo0rhOgbCzZMjFuPyvzNs05ZaGB0CV0/l
         B8RJXaRuIAsL/jiGdJjLCu9rXoCs69fs0BcWtU8V+34xv0C55HErfgU/ae0Oq6Q3/4TI
         jW478LuSQErv46bIwHhTJgUZ0FC4GQT1vjmsNclf0PcXzkpsdAKeMe9kNFU1EH4b5Fj1
         VrGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675141; x=1799279941;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z9z9aumUyCMrU9Q6OhqPHYHrKJFFXuBY38ZgisKxFy8=;
        b=AHsSjG35DZgIHOlaGoIpfymsvUqTPeCIC+JRfJgzAm4P+oeI2gR1qZZd1jiGPuU5eR
         4iqh1wyoeGeocu2WYJ7TQqdj7LEABAXD8e6mLR/SgMBSEzHG3juqW0nz+7y4gDbsXX0f
         d3zvfKndli6oomn0pMinItpLOIQVWJBqeokDoVPtS/c29GhT6IOFDseM0D3+vorgLuWo
         scgrXlKA36lKF9Z34/hOGDQ2ZTxSKtEUk8QumznQBZ0SnTF1HtA+HHPH/TxbIbSj2awr
         tiRQGh/kpYmFwTu7fyhKIkLvzPsl1fxgH29VAMCI5b18+rgLSbn+RdB4JsWH0j7v1/1t
         Jyiw==
X-Gm-Message-State: AB4q+uEoQcMCysC2rfeAwqjNX5Dxdbtnx9SSDPA8ufF6MGN5Y8bjbPM0
	8KPcW1ZhwGjwrfa86LKkqtuw5vf+UBcxcsPIDUYSV8PAEoapb+6q2Yp0pwSqT9482w8=
X-Gm-Gg: AZFdTZe/SV9zDT+L9ddtEbE+QzmXUjhUSF2VbCQIS7ifRu6Bmkw1HbffUQJZDyURsDH
	cqhuyDLE5Uy5Byyy4QKj4Dc19JhLm+ICgyVTiZAf6c8Ou0ivCH8T8yQiYvmZIMXQehaecULEdDG
	R+TiZGBXPxZ1wzROGO+xUHRXgRTxw7NlCtwLkgju3Z+NAbYj1+8w/2Gv+8zfUMJ1MWIhd8pHW/Z
	NZRoS8Qdi7lG0A5llsVwQN5qrqRRP0vuSq7r7j4e6BLOr9CzNLLa5T/ZlZJrT/9IYcY+F7/3Lll
	20kO/daESviRGZR+zgDt0EcTxpMKkQEEM2D3JSWEy18QjcikIs9//QjU2tNRULxe/xg9LID9EBd
	cjshSJonKqm3dumfLWP5GSmotQ8fYL9LlpOTnbikI7omQbhD4WvwWUeaSotiKopo7ljXTLmCvoU
	qQcvtp2elOrvTym9c/YVFcy8V7xACe+xFc5UyExcykfRRwLlf6rMjEGIblIB+vT2Z4F3U0XQJbP
	Z6AXSGY0KDg7PXIDoiZURZ+Knmf9aW0hl9K0y2D5VVX93+miy9csTt3a+AQVpMNHyO63bI7EjTW
	7BrnNSzVdhz/iepR2Us8ge7c4u6NgPYZrqnF3JBGKwdZKs/pdao5ubgEu9rI5z3+nKnR7epm5UF
	hZYcIMqs6YTyCS3SR5Yw39FImk+WUPtOcEUdWokRFqEqwJTDD63dOIg==
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id 5b1f17b1804b1-4bdd6324795mr415066315e9.14.1798675141510;
        Wed, 30 Dec 2026 15:59:01 -0800 (PST)
Received: from laptop-noidea.tailb97658.ts.net ([5.253.4.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm872603555e9.3.2026.12.30.15.59.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:59:01 -0800 (PST)
From: Juan Gallego Soler <jgallegohijo@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Juan Gallego Soler <jgallegohijo@gmail.com>
Subject: [PATCH BlueZ v2 6/6] unit/test-hog: Add long Report value write tests
Date: Thu, 31 Dec 2026 00:56:48 +0100
Message-ID: <20261230235648.13741-7-jgallegohijo@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230235648.13741-1-jgallegohijo@gmail.com>
References: <20261221120338.89899-1-jgallegohijo@gmail.com>
 <20261230235648.13741-1-jgallegohijo@gmail.com>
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

Add Set Report of a Feature Report and an Output report with values of
ATT_MTU - 2 octets, which are written with Prepare Write and Execute
Write.

Assisted-by: Claude:claude-opus-5-5
---
 unit/test-hog.c | 62 +++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 58 insertions(+), 4 deletions(-)

diff --git a/unit/test-hog.c b/unit/test-hog.c
index be6952984..0f6a4e215 100644
--- a/unit/test-hog.c
+++ b/unit/test-hog.c
@@ -105,6 +105,8 @@ struct test_config {
 	 */
 	bool long_report_map;
 	size_t report_map_len;
+	/* Length of the Report value sent by Set Report or Output, if not 1 */
+	size_t report_len;
 	/* uHID event expected after the action */
 	uint32_t uhid_type;
 	const uint8_t *uhid_data;
@@ -174,6 +176,7 @@ static void test_complete_cb(const void *user_data)
 
 static void uhid_send(struct test_data *data, uint32_t type, uint8_t rtype)
 {
+	size_t report_len = data->cfg->report_len ? : 1;
 	struct uhid_event ev;
 	ssize_t len;
 
@@ -195,15 +198,15 @@ static void uhid_send(struct test_data *data, uint32_t type, uint8_t rtype)
 		ev.u.set_report.id = 2;
 		ev.u.set_report.rnum = 1;
 		ev.u.set_report.rtype = rtype;
-		ev.u.set_report.size = 2;
+		ev.u.set_report.size = 1 + report_len;
 		ev.u.set_report.data[0] = 0x01;
-		ev.u.set_report.data[1] = 0x42;
+		memset(&ev.u.set_report.data[1], 0x42, report_len);
 		break;
 	case UHID_OUTPUT:
 		ev.u.output.rtype = rtype;
-		ev.u.output.size = 2;
+		ev.u.output.size = 1 + report_len;
 		ev.u.output.data[0] = 0x01;
-		ev.u.output.data[1] = 0x07;
+		memset(&ev.u.output.data[1], 0x07, report_len);
 		break;
 	}
 
@@ -547,6 +550,34 @@ static const uint8_t long_map_blob_rsp[HOG_GATT_CLIENT_MTU] = {
 };
 static const uint8_t long_map_last_blob_rsp[34] = { 0x0d, [1 ... 33] = 0x01 };
 
+/*
+ * A Report value one octet longer than a Write Request can carry is
+ * written with Prepare Write in chunks of HOG_GATT_CLIENT_MTU - 5 octets,
+ * then Execute Write.
+ */
+#define LONG_REPORT_LEN		(HOG_GATT_CLIENT_MTU - 2)
+
+static const uint8_t long_feature_prep_req[HOG_GATT_CLIENT_MTU] = {
+	0x16, 0x13, 0x00, 0x00, 0x00, [5 ... HOG_GATT_CLIENT_MTU - 1] = 0x42
+};
+static const uint8_t long_feature_prep_rsp[HOG_GATT_CLIENT_MTU] = {
+	0x17, 0x13, 0x00, 0x00, 0x00, [5 ... HOG_GATT_CLIENT_MTU - 1] = 0x42
+};
+static const uint8_t long_output_prep_req[HOG_GATT_CLIENT_MTU] = {
+	0x16, 0x10, 0x00, 0x00, 0x00, [5 ... HOG_GATT_CLIENT_MTU - 1] = 0x07
+};
+static const uint8_t long_output_prep_rsp[HOG_GATT_CLIENT_MTU] = {
+	0x17, 0x10, 0x00, 0x00, 0x00, [5 ... HOG_GATT_CLIENT_MTU - 1] = 0x07
+};
+
+#define WRITE_LONG(hnd, req, rsp, value) \
+	IOV_ARRAY(req), \
+	IOV_ARRAY(rsp), \
+	IOV_DATA(0x16, hnd, 0x00, 0x3b, 0x00, value, value, value), \
+	IOV_DATA(0x17, hnd, 0x00, 0x3b, 0x00, value, value, value), \
+	IOV_DATA(0x18, 0x01), \
+	IOV_DATA(0x19)
+
 #define READ_LONG_MAP_BLOB(offset...) \
 	IOV_DATA(0x0c, 0x05, 0x00, offset), \
 	IOV_ARRAY(long_map_blob_rsp)
@@ -959,6 +990,19 @@ static const struct test_config cfg_output = {
 	.creates = 1,
 };
 
+static const struct test_config cfg_set_long_feature = {
+	.action = ACT_SET_FEATURE,
+	.creates = 1,
+	.report_len = LONG_REPORT_LEN,
+	.uhid_type = UHID_SET_REPORT_REPLY,
+};
+
+static const struct test_config cfg_long_output = {
+	.action = ACT_OUTPUT,
+	.creates = 1,
+	.report_len = LONG_REPORT_LEN,
+};
+
 static const struct test_config cfg_suspend = {
 	.action = ACT_SUSPEND,
 	.creates = 1,
@@ -1093,6 +1137,16 @@ int main(int argc, char *argv[])
 			"Feature Report]",
 			setup_basic, &cfg_set_feature,
 			ATTACH, WRITE(0x13, 0x42));
+	define_test("HOGP/RH/HGWF/BV-04-C [Write Report Characteristics - "
+			"Feature Report] - Long",
+			setup_basic, &cfg_set_long_feature,
+			ATTACH, WRITE_LONG(0x13, long_feature_prep_req,
+					long_feature_prep_rsp, 0x42));
+	define_test("HOGP/RH/HGWF/BV-02-C [Write Report Characteristics - "
+			"Output Report] - Long",
+			setup_basic, &cfg_long_output,
+			ATTACH, WRITE_LONG(0x10, long_output_prep_req,
+					long_output_prep_rsp, 0x07));
 	define_test("HOGP/RH/HGWF/BV-05-C [Write HID Control Point "
 			"Characteristics - Suspend]",
 			setup_basic, &cfg_suspend,
-- 
2.43.0

