Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312067;
	b=LISh/C4Sa4+2VjTmHCVxDyXxM20+aCdVoXEDVzYQPjSLY7MrSZtPgVvycaGYwj3iGi7r
	 5+XE1+Hka2A8t5Om28dNvjNK08AXHHza3nnNYX9Ll9moP4yYmjke4MuRtYyQPTksLFbAF
	 RFXOOcYnsmCBAHgF4Vw2VnbLDKm5l0FZs76YJrn+srVbYyU4JHXJhyfXnvihRUOYzz3OG
	 +dTU7zYadLOD2VlqBmnLUAMo07euIhtLLZvDaJe7r9Us4ELQ9iJ1HVTagrsQDQdysVJsP
	 +NZPOBR5PN0AL4leapnjrIwhMb4cfexhqceOBSy4ejDVkgSLR5OtjN7sKTnJ4YQl3qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4rJw/yvy89HXDxUVu04+rQnC4CdJlK3FWa0oxR8CY34=;
	b=HBXSszovU3VoHWLL8EFujLB/DR5z9oeOnGqmFn77004K80FAnNNp3zvw2qfIYi3x46qp
	 icQb99kBRjNGehjpeByUFlbhp7V8WglASoqm08uw8gs9SI0z2zRtE3BvI0CLi+2SuyBkF
	 Ib0NIM8cM6YjMqt2dXGg4Dn4gfNdWCfreuDGIB5PvCcd1KGNtAb++T9G/yX40big3hL9j
	 yPPIFH1XWxpQP8Hu434UbrpHkx2qy58bH7W1DycPEWZ0mT8ozXPU5hJndnRDo7nJFdo9f
	 Wcr9pHJvLR88ftTbfXiNUGIXvZxP3AP8aLhOf1u3ztvEETQ1cQLmpI4Dus3vK+bULJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b="Zb1Eyv/K";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DB0606A333
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 15:34:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DB0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=Zb1Eyv/K
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e3b22e971so7459751f8f.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 07:34:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1796312066; x=1796916866; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4rJw/yvy89HXDxUVu04+rQnC4CdJlK3FWa0oxR8CY34=;
        b=Zb1Eyv/Kxiw98DTuna04GuMVjivV3K3e6PtqCLXEI2ih4f8opzzt8beRakc9pMVlUm
         4SpQWl/hURGhyhqAAbgaHt32johU+PaBBJJTYNBzVVTzHUYdU2f2YfTUMEUV8o2MIbhu
         enu8yJ/vBYx31ssUNk2NM1xuktdTpUppL33UVwGhnClx2shEhWQI0dD72MhcvPfOJ8QA
         RHBEIJpELN6YcQwfbWx+VtKo7K3H87r3Rham1dWUq6gCDJooCZPvAuetuhUIsGtSV9Iw
         sIcsSlNpleqLM+leJhJoy7HaM+YpX8CWiBs8VMrtDwPVe8ovr16ONbc1Oo+RbAXubSgK
         Tm4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312066; x=1796916866;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4rJw/yvy89HXDxUVu04+rQnC4CdJlK3FWa0oxR8CY34=;
        b=2wefUQLvQFaXEtKW1zA6q7kERkQen7hW8qyszbPlMq2U93/GFz9QI7FzjZnd3fh4mm
         9+TyCGmvuqZyajXNT0l7ccsUhgVpXJVGnEXNnPHVRq0NIzFiVl6PAHgSJvvQYpx0MmEv
         Im6KTB7+HhcAeivgUkqbkaL1CFEJf4rW2iEIuGjYSNS0yRPvGpK+MtUsxglKP1mSPMqJ
         XsOziWA/LxNsCef2mrDhh213iYsox043Qs7//YzI1NTLfphnMsmuQhOYWkoP2iwgiVvB
         kDe5DpKgybvAynObPHzXduc9k6thZrZb+IaJ0cgtG+qDbAHDOW+l44CdkFi5AxBczjLd
         xNdg==
X-Gm-Message-State: APuU4Z9yq3mIiu+pnyvufvgBYbuACooCOzU9mIY0Us2hsatBbOaGv00J
	7JLhmETVlBxFUYzEfXha082RBmgFt9p7WhAI6HAsI23XLKdQgjHfGuYWL/yNuMcJ
X-Gm-Gg: AZFdTZfZsTmrvR8OoIoLvkgNbzzSXQ/3U6sll4V+rUewftFdKm3Lg9y17bsh4MvsFP8
	xOXGRxnS97SCHcn+Um9hwC5tqD6DfvY692ju3ouzvPS7uj3kNRd+dBpMvIX00MCRfMzr6u02hf4
	W4kQG0H+IQPVNFqzPgJ02QbZJWcN08IrN29ntmJkfS7z5ZbsvITnESh0lX2jNeOi7qisgU1DgtZ
	/VuvY0YUjTXyhlo8ZpH2Pf6su0p100C+cofvW99Dfg9RGHnGE/MeMPhdodXvAQWOyeKthYyoYbt
	mkvPgNx6bt7hG1HJttr6THVlgh8MXTkWgWFpIP1DrCTrOymvN7vUUbmF+fLDNB+EQ9VrTye5yZS
	cOgzkR0B7NQ9+pDbEKsr3LYpANMHiN2xlGwATKH225bho+7v0c5k/AIVd1O9ElSH+iyEa96nERp
	McMCNuwL3ivd/CqUZgSYQeri+wuXyrsz2VxN+qtxHvdxHbBgaiEAoc86+GzpLvLqVk6EI824xvX
	PIEKGKcfZ3/4Lkv1z2KIU5dxX6mlbfuEzsx5tipICk7Oxn9T1zZEQtP7eMY/4VN71ZirA6CCryJ
	mOaBlfyazoZ5e9fCsKvavbvJat1TswV+JGPhKoK1oKhLePW2VvIzR/dsPA==
X-Received: by 2002:a5d:5c86:0:b0:4cf:dbb:7fa with SMTP id ffacd0b85a97d-4cf0dbb0afcmr4681657f8f.54.1796312065854;
        Thu, 03 Dec 2026 07:34:25 -0800 (PST)
Received: from sp8 (213-146-237-228.ptr.skytron.de. [213.146.237.228])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm83352896f8f.1.2026.12.03.07.34.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:34:25 -0800 (PST)
From: Sebastian <seb.witt@googlemail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Sebastian <seb.witt@googlemail.com>
Subject: [PATCH v3 5/6] unit/test-gatt: Add tests for long reads beyond 512 octets
Date: Thu,  3 Dec 2026 16:34:07 +0100
Message-ID: <20261203153408.31769-6-seb.witt@googlemail.com>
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

Check that a value longer than BT_ATT_MAX_VALUE_LEN is truncated by
bt_gatt_client_read_long_value, read in full by
bt_gatt_client_read_long_value_max_len and truncated to the maximum
length given, and that reads starting beyond the maximum length are
refused.
---
 unit/test-gatt.c | 96 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)

diff --git a/unit/test-gatt.c b/unit/test-gatt.c
index 3a35ccbc1..70edf6c14 100644
--- a/unit/test-gatt.c
+++ b/unit/test-gatt.c
@@ -71,6 +71,13 @@ struct context {
 
 #define data(args...) ((const unsigned char[]) { args })
 
+#define array_pdu(array)					\
+	{							\
+		.valid = true,					\
+		.data = util_memdup(array, sizeof(array)),	\
+		.size = sizeof(array),				\
+	}
+
 #define raw_pdu(args...)					\
 	{							\
 		.valid = true,					\
@@ -373,6 +380,7 @@ struct test_step {
 	uint16_t length;
 	uint8_t features;
 	bool init_fail;
+	uint16_t max_len;
 };
 
 static void destroy_context(struct context *context)
@@ -2496,6 +2504,66 @@ static const struct test_step test_long_read_8 = {
 	.expected_att_ecode = 0x0c
 };
 
+/* A value longer than BT_ATT_MAX_VALUE_LEN, as exposed by some
+ * non-compliant devices, read with a Read Response and a Read Blob
+ * Response.
+ */
+static const uint8_t long_data_600[600] = { [0 ... 599] = 0xff };
+static const uint8_t long_read_rsp_600[512] = {
+	BT_ATT_OP_READ_RSP, [1 ... 511] = 0xff
+};
+static const uint8_t long_read_blob_rsp_600[90] = {
+	BT_ATT_OP_READ_BLOB_RSP, [1 ... 89] = 0xff
+};
+
+static void test_long_read_max_len(struct context *context)
+{
+	const struct test_step *step = context->data->step;
+
+	g_assert(bt_gatt_client_read_long_value_max_len(context->client,
+						step->handle, 0, step->max_len,
+						multiple_read_cb, context,
+						NULL));
+}
+
+static const struct test_step test_long_read_max_len_1 = {
+	.handle = 0x0003,
+	.func = test_long_read_max_len,
+	.max_len = 4096,
+	.value = long_data_600,
+	.length = sizeof(long_data_600)
+};
+
+static const struct test_step test_long_read_max_len_2 = {
+	.handle = 0x0003,
+	.func = test_long_read_max_len,
+	.max_len = 550,
+	.value = long_data_600,
+	.length = 550
+};
+
+static void test_long_read_offset(struct context *context)
+{
+	const struct test_step *step = context->data->step;
+
+	/* A read starting beyond the maximum length is refused without
+	 * sending any request.
+	 */
+	g_assert(!bt_gatt_client_read_long_value(context->client,
+					step->handle, BT_ATT_MAX_VALUE_LEN + 1,
+					multiple_read_cb, context, NULL));
+	g_assert(!bt_gatt_client_read_long_value_max_len(context->client,
+					step->handle, 101, 100,
+					multiple_read_cb, context, NULL));
+
+	context_quit(context);
+}
+
+static const struct test_step test_long_read_offset_1 = {
+	.handle = 0x0003,
+	.func = test_long_read_offset,
+};
+
 /* Descriptor test data's */
 
 static const struct test_step test_long_read_9 = {
@@ -3703,6 +3771,34 @@ int main(int argc, char *argv[])
 			raw_pdu(0x0a, 0x03, 0x00),
 			raw_pdu(0x0b, 0x01, 0x02, 0x03));
 
+	define_test_client("/robustness/read-long-512", test_client,
+			service_db_1, &test_long_read_2,
+			SERVICE_DATA_1_PDUS,
+			raw_pdu(0x0a, 0x03, 0x00),
+			array_pdu(long_read_rsp_600),
+			raw_pdu(0x0c, 0x03, 0x00, 0xff, 0x01),
+			array_pdu(long_read_blob_rsp_600));
+
+	define_test_client("/robustness/read-long-max-len", test_client,
+			service_db_1, &test_long_read_max_len_1,
+			SERVICE_DATA_1_PDUS,
+			raw_pdu(0x0a, 0x03, 0x00),
+			array_pdu(long_read_rsp_600),
+			raw_pdu(0x0c, 0x03, 0x00, 0xff, 0x01),
+			array_pdu(long_read_blob_rsp_600));
+
+	define_test_client("/robustness/read-long-max-len/truncated",
+			test_client, service_db_1, &test_long_read_max_len_2,
+			SERVICE_DATA_1_PDUS,
+			raw_pdu(0x0a, 0x03, 0x00),
+			array_pdu(long_read_rsp_600),
+			raw_pdu(0x0c, 0x03, 0x00, 0xff, 0x01),
+			array_pdu(long_read_blob_rsp_600));
+
+	define_test_client("/robustness/read-long-offset", test_client,
+			service_db_1, &test_long_read_offset_1,
+			SERVICE_DATA_1_PDUS);
+
 	define_test_client("/TP/GAR/CL/BI-17-C", test_client, service_db_1,
 			&test_long_read_8,
 			SERVICE_DATA_1_PDUS,
-- 
2.56.1

