Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854681;
	b=QU1TfMG5QKbdbJnpo7yRmkW5LwVzXVlX6KRNdp6vF5WgSXrRO5RtCQX6NilqdHNw2KHz
	 d/GONxjnO6Cey0l1JLY8KOpr71lr5cZqtjfBNTwCUPXqXSz3fBWtWwbUoq09Ekxnmokoi
	 td8Qa+G/Zp9wsXUlNMHLeRqr03cEStdtS7oruMTzd24JXO+HO8I2DIk6iBwyAsKCOJqBe
	 wVIF5MH3tCVqjK1rJlqhwZ+C2cZoodcwBQ1sXH6aANoDv8HYwHTGwHQZ6fy2dZftMimu6
	 sRuGRAfpKjDFLRTN1+XxHBYET+hUCikIJUWNdW42D5BszyMJVTHJO9PdC1KxzhH+Mbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z9z9aumUyCMrU9Q6OhqPHYHrKJFFXuBY38ZgisKxFy8=;
	b=EF7vDuTFXhvY/3Anj6+nHl8o2j0LFSwq6ZhUn+Bo0qIp2BWP8v+q7UwnlOmdoXoFPDc5
	 FZYt2ca9g5kurerIV0CM4WstA9SygXLV1RtCsZlopemJd3/g4vh5qRsYqetrC/ab7Ev1e
	 MOFR+Nni5M1kQTmY4V1fGgaLLnY3oAqiLs7+jR1fG9hrJK+28pxoL4deMIMcuSISUgTYh
	 LSZGr10B6J2o0wZkAIu5lTLhokPUSSLaByXqzwTx4hKLw/9mjmXilXJQW1hAmzXSWcJPf
	 u6JuuMiCU9v4eHkS2963dX08MeoOv4TAiGqYjzfofO6HQpdXFdrKBNArl/tOXj1kfQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SznMk5Q+;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703E7606A336
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 12:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703E7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SznMk5Q+
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd999df950so29478225e9.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 04:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797854680; x=1798459480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z9z9aumUyCMrU9Q6OhqPHYHrKJFFXuBY38ZgisKxFy8=;
        b=SznMk5Q+a87uQT35Zl/s3HBdUOPEAveISdNQtplEeCRnILAt8PDxotYIZY7nObgmb0
         vdpw6vitxzC4WlOjhqGNN3O7yrhpOuydAplVWui2JmMhEBorpJu7CeDXB5t5yqjia1yc
         YLuEd+NaoofB2PEETbhQEHCD0f+p208RiVBHBC85N5uXu4S2NQZ907cWktlQES2+qytQ
         FWn/ZQ1kU0Pmf22E/rizWr3hpaag9nMKhWtjORzpzydE8W56YrN6URDerWFxu9d0X/Y7
         vIPYa/VbJR8TN9RJZmrSc1DPuUeXxOo3VGo1cba3cz3YX3ICPJGqORAedZEgGni7qkky
         oXvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854680; x=1798459480;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z9z9aumUyCMrU9Q6OhqPHYHrKJFFXuBY38ZgisKxFy8=;
        b=lsElZTEt4QcPvb+rkjlN0KBWcrR9sJb8rk5+qpjYaxxLJx84HV2+sisTr+BY+7xYQ0
         g0yydBQdNkf5lY12dIRwWATf4Yns2AnC+W38TNO1YGzcmTYOaNMJnEXGLPCU49ugOhYk
         KRCiib5zEi/6jcMOGX32GbiNcl5TCXhce321yA4Dx2Xh/75NswjV8kCPv0aZvbFxXoC3
         6BHcUMzyPmD/u46WJ98r+pSIiKQu5GanScrbAl3CfvhaccSZwZLIe6EY3eygmk81FZ5R
         H7GTm7nwXpGozX6skRTuFrl3BNB8BLDVCm0ldZo6gs2RAwfwaSWZZiia+tHkxdFFEUm4
         XdwQ==
X-Gm-Message-State: AB4q+uEl7+HCFnQkpnavmh1sbL6d3LOqNZvUiYsQwAs50m2ke6exXGas
	0hTqR7n6AT9dJoAT7urFMHgPektDudfX1kaS3IflagFjKHalr6Kgl/h78hSdPdY21To=
X-Gm-Gg: AZFdTZfrh3dHap7hRI3ytWwtJQWcTpcPpuSXC2wZn8y6bkT93DZA/riBPuB3Q8+JpqT
	+2x51bZCO3eufrQ9XiyQnepI8lB4mVYy8ruvWXnZgYGBzbZI5pgLEMX6Vs3ifkJtNDh4+cnpFVW
	hClDcYBKyXhLEaK+uYJmb2m4jPt4sLaX4VqjeN2+5guZ9CNokYgPft/Rcw57F9TMLNKea0eQYPL
	IuSuoaVb483uw+7nI4+MtgYrHIPErcKrI5kFXfricuH7LRWdkxHNj6kAkF0xvUgQP3FhvtRAhL+
	2Q+knaCUa+vl+DpHftWy9e23j3pui2O3g7VG2KTo1VOa6yRgqC4RndBrT/WMFKWZRrntFs0stbV
	sWg6A1ytJBfNCxzxUD7dsAI5Y0s6TzCyT/XrDs4hst9xi419/HKiduH+7im4EjWI6D+5CU4LedX
	sHFz4jKorjFpO0zdRtNwaz0oZrQlf9fHvH9+bhja9h3+yJ4wuBqrlgzP9BMio0W17xp8F0XVrnL
	bcUax8FBKa8Zqy7SbvSsyLeFHrCdeRuVQ3Da2ItVzteN9XOJF1s3rS6ca6b/VPTjmSqITQJ5TYW
	+zkm58jgU6lk/jZuiMMiXAjVGk7HE9WZqymmEDpLg8jBXtP2weRQWktN8eHgS2NDCZFNIM4NnGz
	gXmcxMPGYdz/97OBOwgJ/jPqtMSPZljryMg==
X-Received: by 2002:a05:600c:c171:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bdb2546849mr117779625e9.19.1797854679421;
        Mon, 21 Dec 2026 04:04:39 -0800 (PST)
Received: from laptop-noidea.. ([5.253.4.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm197499755e9.5.2026.12.21.04.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:04:38 -0800 (PST)
From: Juan Gallego Soler <jgallegohijo@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Juan Gallego Soler <jgallegohijo@gmail.com>
Subject: [PATCH BlueZ 2/2] unit/test-hog: Add long Report value write tests
Date: Mon, 21 Dec 2026 13:03:38 +0100
Message-ID: <20261221120338.89899-2-jgallegohijo@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221120338.89899-1-jgallegohijo@gmail.com>
References: <20261221120338.89899-1-jgallegohijo@gmail.com>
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

