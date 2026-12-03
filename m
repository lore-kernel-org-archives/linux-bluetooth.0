Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312069;
	b=X5WL9aUcG3iPUgd/0TrX5MBn+trZkAlURVkbuNKYbvJwwPA/j9wvJAuEVmNdrVwawZUf
	 sTZy4C/JOuNJlJVLSdqqol07HtC32mELeECmwxZcIdEaV/KZwYccY1NGTRFk80dqx3Zuk
	 YuMbi8TCHeAaiRJnrxdx8+0UheR9cUQ2izQga1dp9z70s5wv9b1Eg8XyhV+HHbhTKqG3v
	 3s/vXf31v7xOkKuM1EUbJQKBFzrQl/mgvybX8k+GJ+8/U+4+KC74TQVO1J4u6Ldwg9iU+
	 G71bXkTOxSjr+EwdgIBH381J17lZJzydHNBEOrt4USVQOiM/h62f+6XQ0lQPeit7x9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t/SbxvSQhHzijtK6gKqwg62gigt1B6ES4YSCJfRcmgQ=;
	b=uo4SM8Hh/LF1ZzGyE3EXYXPpqkpj0kr+ngC7XgtU/jw3JkHx+Y1lPzaKxr8rrNQmpE8Q
	 /7bHuoep+wmR42CuqeqDXs5OU9RFZr2BFXmcpMRm21kTaMzWXKGsIWrkR0x2xGR6AOOXO
	 t6WqrHdpqDFnoZKAk6Xagm8CS95cXrA4Y2uwq4qkVaPWHSvuOP8cT3S+QZS18Fil8T65E
	 QC8d1+HN4eJbsbBpHOgSDsgSPxqf5YzmYOIsht7iq9JTd94GVStECwbJ+YfQkl/spSsJm
	 HMisCZzkOKzlx/9N8IBCSTYbcRv+Ajj5i7cIjkyao8sGszL5V1mhAnFXsapa1LVK6lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=HbD0duHo;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F4A606A334
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 15:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F4A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=HbD0duHo
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb549so3299347f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 07:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796312067; x=1796916867; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/SbxvSQhHzijtK6gKqwg62gigt1B6ES4YSCJfRcmgQ=;
        b=HbD0duHoI0cZzKLv8T5wdV9vZWLTo1a1HwlTbVZxlNV/jtRHkwriQ70a2HvrVAMKp4
         xv+c0Jv534++m22NePE6KOUV4r6YBfRi3mpP6MYSIqdNTe/foFAauo/JIoXSjpqYiL70
         mrVGssbqSt/0ujvzEPuvzNnAmWO67Qm3weQzQgrBJYy9M8IE/NnaLkXcwNzjuGGFXySQ
         0AtIZ4Bs+Q2yrW4peh1VFSEmt+qP4aOThwwZGduwHPtKiag05nSGEI5EHq0lP83plQFI
         bZ+k88vky6XBIgsZ8N5zlmjLfBJidK6/RIhv3sSXVZcnab6bwpUB+HOXln9zaeNvDZeh
         /qNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312067; x=1796916867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/SbxvSQhHzijtK6gKqwg62gigt1B6ES4YSCJfRcmgQ=;
        b=vBh9HYuMj8ktfn/duIRrwADDVYYo/ANKRc+Bc3XsqrQT4Mqjm44lPaKzWgxEZx9M+9
         s285E+T2GfP6Egsv2W0HY97Cc39aIon4NYaXOW2HcmedabncKDDTq0N9kNq3oUpGfdcB
         D61VAT6hgwphFM+xU03ffnKES8jlizOt+GjJHf8k/HwqDArFplp7hFuHOJpta3Hq6dS9
         zd/7Y55kxbYiJyuhuzHmoefWcuRHWIfrLoovChFf5x+QJlHcXLmU7fWHPkgY8haxy9zQ
         zZWtFi8hQ4KEaqZOaNYe9PsBZhcFWUnZemoXdF1E/BsWUmuQBfxv/TIF3jIkJsJ9unQT
         G2qw==
X-Gm-Message-State: APuU4Z+BPMkONH+vzPkCV2/6LAFqkZ8Idiga9ey/DChODc1H5gLZFgke
	w8VaomuwVhKBr+aHPr1s7I8sm6PspIYIALwGQLtCql3FgYCyKaDSzRh98gAC6icF
X-Gm-Gg: AZFdTZfn/C8mb2Fy0/CSc1HJlecAwtY3R03Imo8itWWHjTVwFoWvfTTq7jk5BWjwvpu
	m41iA04Zy7EF/9tSiU2gk/RQsSCyRwB8cKkedyYfMoWksme5HU6hvpcv1MI3TnxFmUDGopai/Hb
	k/G6Uwl4NyzrZXTJrLVtnbtu8mQuOh1jIi3n8nDqzNmZb1dX9juwc0YG0IJX9wCiPU3kpA1JUMI
	O+rk5Qlkz1TCYTa65m81JmsbXSYwGqnGBr4443Jf9BnWWQSO81tKj05IlmjLtSSlJnCHsoeV94k
	B0sLK1cq+sX6VbXa4U2lhklwoF0gEaHr1KJdt5/4tz2/4XN1y4rrJz0WCnpJ2wzEZBBvYaVgiUk
	eYW5lg4YLtvxUovBizAzXlIuC/sgRkKAtgEPgXW3mWtzseMeFYv6RvmHcGGU7LM2+3cWoml7rul
	aNWr78BEZIyMbR0WH94fBQoQpjRO1D/KXvudkmHVORc951f/fGkV9LD9PiBZ4LRkTiPTV1AFMfK
	ShBEfW9YIAqEOhDSBBuS7nXEI3hZRcTEJyAPu9gGhswmX8AJyXsB80LuO8vlBKS50CQ4kEaZ2Py
	PyZFA8l9dIf35uAMXJ70S/NHbTP0GKc6XGVXD65l8QG1CZorjdoovSX7GA==
X-Received: by 2002:a05:6000:4812:b0:4a9:1b17:4f34 with SMTP id ffacd0b85a97d-4abb57f7036mr78439946f8f.50.1796312066865;
        Thu, 03 Dec 2026 07:34:26 -0800 (PST)
Received: from sp8 (213-146-237-228.ptr.skytron.de. [213.146.237.228])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm83352896f8f.1.2026.12.03.07.34.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:34:26 -0800 (PST)
From: Sebastian <seb.witt@googlemail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Sebastian <seb.witt@googlemail.com>
Subject: [PATCH v3 6/6] unit/test-hog: Add tests for long Report Map
Date: Thu,  3 Dec 2026 16:34:08 +0100
Message-ID: <20261203153408.31769-7-seb.witt@googlemail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203153408.31769-1-seb.witt@googlemail.com>
References: <CABBYNZ+GNO-eVNC5B_4SqCdHOE+OHmXUaW0NwStd_BsbUzx35A@mail.gmail.com>
 <20261203153408.31769-1-seb.witt@googlemail.com>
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

Check that a Report Map longer than 512 octets is read in full when
bt_hog_set_long_report_map is enabled, and truncated to 512 octets
otherwise.
---
 unit/test-hog.c | 79 ++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 78 insertions(+), 1 deletion(-)

diff --git a/unit/test-hog.c b/unit/test-hog.c
index 969e02f44..be6952984 100644
--- a/unit/test-hog.c
+++ b/unit/test-hog.c
@@ -99,6 +99,12 @@ struct test_config {
 	uint8_t mode[2];
 	/* Number of HID SCI Mode notifications per mode */
 	unsigned int notifications;
+	/* Whether to accept a Report Map longer than 512 octets, and the
+	 * length of the Report Map the uHID device is expected to be created
+	 * with if not REPORT_MAP_LEN.
+	 */
+	bool long_report_map;
+	size_t report_map_len;
 	/* uHID event expected after the action */
 	uint32_t uhid_type;
 	const uint8_t *uhid_data;
@@ -310,7 +316,9 @@ static bool uhid_read(struct io *io, void *user_data)
 		g_assert_cmpint(ev.u.create2.product, ==, 0x0001);
 		g_assert_cmpint(ev.u.create2.version, ==, 0x0001);
 		g_assert_cmpint(ev.u.create2.bus, ==, BUS_BLUETOOTH);
-		g_assert_cmpint(ev.u.create2.rd_size, ==, REPORT_MAP_LEN);
+		g_assert_cmpint(ev.u.create2.rd_size, ==,
+				data->cfg->report_map_len ?
+				data->cfg->report_map_len : REPORT_MAP_LEN);
 
 		uhid_send(data, UHID_START, 0);
 
@@ -384,6 +392,7 @@ static void test_hog(const void *user_data)
 
 	bt_hog_set_debug(data->hog, print_debug, "bt_hog: ", NULL);
 	bt_hog_set_sci_mode_callback(data->hog, sci_mode_cb, data);
+	bt_hog_set_long_report_map(data->hog, data->cfg->long_report_map);
 
 	g_assert(bt_hog_attach(data->hog, data->client));
 }
@@ -524,6 +533,56 @@ static void test_teardown(const void *user_data)
 	IOV_DATA(0x0c, 0x05, 0x00, 0x3f, 0x00), \
 	IOV_DATA(0x0d, REPORT_MAP_2)
 
+/* A Report Map of 600 octets, longer than the 512 octets an attribute
+ * value may have, read in chunks of HOG_GATT_CLIENT_MTU - 1 octets.
+ */
+#define IOV_ARRAY(array) \
+	{ .iov_base = (void *) array, .iov_len = sizeof(array) }
+
+static const uint8_t long_map_read_rsp[HOG_GATT_CLIENT_MTU] = {
+	0x0b, [1 ... HOG_GATT_CLIENT_MTU - 1] = 0x01
+};
+static const uint8_t long_map_blob_rsp[HOG_GATT_CLIENT_MTU] = {
+	0x0d, [1 ... HOG_GATT_CLIENT_MTU - 1] = 0x01
+};
+static const uint8_t long_map_last_blob_rsp[34] = { 0x0d, [1 ... 33] = 0x01 };
+
+#define READ_LONG_MAP_BLOB(offset...) \
+	IOV_DATA(0x0c, 0x05, 0x00, offset), \
+	IOV_ARRAY(long_map_blob_rsp)
+
+/* Truncated to 512 octets, once 504 octets are read */
+#define READ_LONG_REPORT_MAP_512 \
+	IOV_DATA(0x0a, 0x05, 0x00), \
+	IOV_ARRAY(long_map_read_rsp), \
+	READ_LONG_MAP_BLOB(0x3f, 0x00), \
+	READ_LONG_MAP_BLOB(0x7e, 0x00), \
+	READ_LONG_MAP_BLOB(0xbd, 0x00), \
+	READ_LONG_MAP_BLOB(0xfc, 0x00), \
+	READ_LONG_MAP_BLOB(0x3b, 0x01), \
+	READ_LONG_MAP_BLOB(0x7a, 0x01), \
+	READ_LONG_MAP_BLOB(0xb9, 0x01), \
+	READ_LONG_MAP_BLOB(0xf8, 0x01)
+
+#define READ_LONG_REPORT_MAP_600 \
+	READ_LONG_REPORT_MAP_512, \
+	IOV_DATA(0x0c, 0x05, 0x00, 0x37, 0x02), \
+	IOV_ARRAY(long_map_last_blob_rsp)
+
+#define LONG_MAP_ATTACH(read_report_map...) \
+	READ_PROTO_MODE, \
+	read_report_map, \
+	READ_EXT_REPORT_REF, \
+	READ_INFO, \
+	READ_INPUT, \
+	READ_INPUT_REF, \
+	READ_OUTPUT, \
+	READ_OUTPUT_REF, \
+	READ_FEATURE, \
+	READ_FEATURE_REF, \
+	READ_INPUT_CCC, \
+	ENABLE_INPUT_CCC
+
 /* The uHID device is created once every request is complete */
 #define ATTACH \
 	READ_PROTO_MODE, \
@@ -827,6 +886,19 @@ static const struct test_config cfg_attach = {
 	.creates = 1,
 };
 
+static const struct test_config cfg_long_report_map = {
+	.action = ACT_NONE,
+	.creates = 1,
+	.long_report_map = true,
+	.report_map_len = 600,
+};
+
+static const struct test_config cfg_long_report_map_disabled = {
+	.action = ACT_NONE,
+	.creates = 1,
+	.report_map_len = 512,
+};
+
 static const struct test_config cfg_multi_attach = {
 	.action = ACT_NONE,
 	.creates = 2,
@@ -1104,6 +1176,11 @@ int main(int argc, char *argv[])
 			NOTIFY(0x0c, INPUT_REPORT));
 
 	/* Characteristic GGIT, the discovery being done by bt_gatt_client */
+	define_test("/hog/long-report-map", setup_basic, &cfg_long_report_map,
+			LONG_MAP_ATTACH(READ_LONG_REPORT_MAP_600));
+	define_test("/hog/long-report-map/disabled", setup_basic,
+			&cfg_long_report_map_disabled,
+			LONG_MAP_ATTACH(READ_LONG_REPORT_MAP_512));
 	define_test("HOGP/RH/CGGIT/CHA/BV-01-C [Characteristic GGIT - Report "
 			"Map - RH]",
 			setup_basic, &cfg_attach,
-- 
2.56.1

