Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675142;
	b=lqf73d6R0toSrcgd+pHYzQhik5Mq8hyRqmtZ9j5cV2+2Gm+qBIvuw1uU3XldAMc9l0CA
	 wudA/MC57lwUcq7/j823u4vvhUvgKsd+G2kLMF/OgWsmiYIbTJsWNdEXP/c0SwzxExtLt
	 Vi2mIcnVNP+gRayb1gNArwZ8xc6gRW89eX9Y28UCkgGFZZRmrpZgRuASrjj0ezBVhElwb
	 uzL4EBG4HpdcOeLqPwbWC3qColvP/vqZICOIjTrjnbCcOAhIIjzpLuUC9+mn31dPAe0zq
	 J6FVihoz9oBXO1jtzHb+RpXEbq6f6FNu1+cEn+ao4n2cVH8lP17hoG646Rzp3I864kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mDj1OspoD3jrT1Jz3tZMENq6jIS2mpPoBoGlOJoe+2s=;
	b=CI9ukSS8b0OqyA73mmYKfhniilkEEafcuU3VrPywYsxKEoL8x5Dms3t8+30zn9cD76Yg
	 AglfEeBlYGSlkGujhFH3Cd6v6pBo4oDf9775EojUQkjUHL4jxcd69bVtquCjlSxYLdF3j
	 MA5SfSpoB7EaMjaH0FoKzjFmYY1sF3bLhTx2izx8FViRtZL1CPxlaeOerJn8Cn5fPmKYl
	 pk3ys0gbnz2+52EdVyJGNGnXskpAjhDSlaFIGSoCqPCS4iSnBLeHjGkKFP/lg6nd5W5V1
	 WQQ0HrLtbfgodc4fYNc1FWs37xUOt/TK18KvJrQ1OoV4YJhAugC9oh4b7D8VKGyH7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vnOMybRS;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCD5606A686
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 23:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCD5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vnOMybRS
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so49621285e9.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 15:59:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798675140; x=1799279940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDj1OspoD3jrT1Jz3tZMENq6jIS2mpPoBoGlOJoe+2s=;
        b=vnOMybRSSsyxbVL0GCj+5a6K3vZWnMb3d/WNI21j/+RZpA6r8rCYAqKPYoAQfBgson
         TZvr+mf0IaD2N+v5vj773p5BPMpNy+hbm7Utdg5gj1BFRhYKWkn5mYFuAorhGutzqFI2
         2IFiEfq3Aez3sI6cKRlLh3cZBz58C13exzU+a9ay5psxqZrN/6vwDT/M5O+lVinzo32p
         zurp7xAfdTMd0mbLPIWRjbv/PKz6/QucfWOax7WQudnzbMCw705g/BqbK4lhddpnKbTs
         qJnX8b7g8w7SSWKbUCUCw6XkajqaokYogn9WeEtnbNeRM1X9CrqY+YfyYkDyqgseBP7a
         94cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798675140; x=1799279940;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDj1OspoD3jrT1Jz3tZMENq6jIS2mpPoBoGlOJoe+2s=;
        b=ddI/zL0vmCXiCEm+5koiwzgq52En53raGDUTzzvjS7o+NQe/vox8EiNLUj9Hp/LI2q
         7QKKcHvV5ckJrvgBGfU7GmeaF1G12h1kIsfbs15d9jiH5erxd18EO9yeVB8gAZM9Xrar
         Ub/mfqCvUCf0eyLv773jELJiTpPnW+P1sG5v3JNedM/e+w/zA+2wcz1MvXMjdo+WFdTp
         NKQ1oWAbEcDu8XgJfLtc5uh0WaaltO0BSClwbQ1INihBTud8u8AsBuUVlzhjZEQ4X9VS
         BJ0iaKzj5EswmVAALMUzjVhTYZbjXAYBLa7sX9F3gDsjNF4RtSs8wSUgbwHTBaxaQSt4
         o8ZA==
X-Gm-Message-State: AB4q+uF6pX7uGhkTvpKADTZ2gzeXAlmk7gDpH2JkTxGPfrFSAoBHE1Sr
	BBc2f5wd6ICG9uVS6BOCW529ykuOsEiLEnIHzyeZbju5fLEVUKsBRM0VsMoXXHbO4XM=
X-Gm-Gg: AZFdTZfIgkcw4saRR/oPH3SmGhyAx92H9ZmYsxQZGZv/8W/dchZR9kV0etMAJQwYCcH
	tF5dPU5cSQeQExxz/jBwm6zGV3W6PAO/Us3MCOwekfIr+85WVRb2zFKN2zaBQHdjQZv0DxYhzR1
	yAQ4AEDfVJ0r5vU0O6z4mO2Vrcj/wxnAz1B09KwXeF3PTzza3oEOD3vmLV2Laa65c5082adLif0
	x31nl1tPlt3VekaXfEMVzGjDs1t53gAws+pJS/7fPvylSFzvPflaL6derWrDjHLpbdmUnM2/ABK
	TrxqeHR4+abrK2KwXG4Vn28s9hH1uundUsEnIfg9lg1W+jCKr4behfGco+pTkTy9KIrFHoGHJhR
	ECbTXGXT07y1axSCwfDOChQ7FeGajLqCwzW0c0wm0tXUIyFXngTdV0qbuvm7f0ad7C0khfyGUAT
	izdHfIGBu/MAWd5P3uDkk8yTXJuss3BIIMQYKktUxylk+OpGvPHhKcKHqQ5gL1WbUP2/MlSGEkY
	Jie9d6qqgYhXMSjoSkhvyPxlPpyBvEjpL2c8IHMd2RsltbZCvtUI0A4YJf8qwtsa8OAOP39l8DP
	EUWsHvqKqtxNchO8BG0dnr787I/9s3pb74yLY84Ny9g62MkNDUj8MNE/ypBpTTg1f2HYaUiGLZN
	0JZHw80+E9jhfmhIKqj/GZyLEgVAcuWmLtjPucyCNZWAROOWXcE0tEw==
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr430536525e9.0.1798675139971;
        Wed, 30 Dec 2026 15:58:59 -0800 (PST)
Received: from laptop-noidea.tailb97658.ts.net ([5.253.4.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm872603555e9.3.2026.12.30.15.58.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:58:59 -0800 (PST)
From: Juan Gallego Soler <jgallegohijo@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Juan Gallego Soler <jgallegohijo@gmail.com>
Subject: [PATCH BlueZ v2 5/6] unit/test-gatt: Add long write robustness tests
Date: Thu, 31 Dec 2026 00:56:47 +0100
Message-ID: <20261230235648.13741-6-jgallegohijo@gmail.com>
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

Add tests for a value longer than ATT_MTU - 3 octets written with
bt_gatt_client_write_value, a queued long write, and the cancellation of
a long write whose Prepare Write has been sent and of a queued one.

Assisted-by: Claude:claude-opus-5-5
---
 unit/test-gatt.c | 153 +++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 153 insertions(+)

diff --git a/unit/test-gatt.c b/unit/test-gatt.c
index de6dfe1ad..665a183bd 100644
--- a/unit/test-gatt.c
+++ b/unit/test-gatt.c
@@ -1224,6 +1224,123 @@ static const struct test_step test_long_write_12 = {
 	.length = 0x03
 };
 
+/*
+ * A value longer than ATT_MTU - 3 octets given to bt_gatt_client_write_value
+ * is written with Prepare Write and Execute Write.
+ */
+static const struct test_step test_write_long_value_1 = {
+	.handle = 0x0007,
+	.func = test_write,
+	.expected_att_ecode = 0,
+	.value = long_data_2,
+	.length = sizeof(long_data_2)
+};
+
+static const uint8_t long_data_2_prep_req[512] = {
+	0x16, 0x07, 0x00, 0x00, 0x00, [5 ... 511] = 0xff
+};
+
+static const uint8_t long_data_2_prep_rsp[512] = {
+	0x17, 0x07, 0x00, 0x00, 0x00, [5 ... 511] = 0xff
+};
+
+static const uint8_t write_data_2[] = {0x04, 0x05, 0x06};
+
+static unsigned int long_write_pending;
+static unsigned int long_write_destroyed;
+
+static void test_long_write_done_cb(bool success, bool reliable_error,
+					uint8_t att_ecode, void *user_data)
+{
+	struct context *context = user_data;
+
+	g_assert(success);
+	g_assert(long_write_pending);
+
+	if (!--long_write_pending)
+		context_quit(context);
+}
+
+static void test_long_write_canceled_cb(bool success, bool reliable_error,
+					uint8_t att_ecode, void *user_data)
+{
+	g_assert_not_reached();
+}
+
+static void test_long_write_destroy(void *user_data)
+{
+	long_write_destroyed++;
+}
+
+static void test_long_write_queued(struct context *context)
+{
+	const struct test_step *step = context->data->step;
+
+	long_write_pending = 2;
+
+	g_assert(bt_gatt_client_write_long_value(context->client, false,
+				step->handle, 0, write_data_1,
+				sizeof(write_data_1), test_long_write_done_cb,
+				context, NULL));
+	/* Queued until the first long write completes */
+	g_assert(bt_gatt_client_write_long_value(context->client, false,
+				step->handle, 0, write_data_2,
+				sizeof(write_data_2), test_long_write_done_cb,
+				context, NULL));
+}
+
+static const struct test_step test_long_write_queued_1 = {
+	.handle = 0x0007,
+	.func = test_long_write_queued,
+};
+
+static void test_long_write_cancel(struct context *context)
+{
+	const struct test_step *step = context->data->step;
+	unsigned int sent_id, queued_id;
+
+	long_write_pending = 1;
+	long_write_destroyed = 0;
+
+	sent_id = bt_gatt_client_write_long_value(context->client, false,
+				step->handle, 0, write_data_1,
+				sizeof(write_data_1),
+				test_long_write_canceled_cb, context,
+				test_long_write_destroy);
+	g_assert(sent_id);
+
+	g_assert(bt_gatt_client_write_long_value(context->client, false,
+				step->handle, 0, write_data_2,
+				sizeof(write_data_2), test_long_write_done_cb,
+				context, NULL));
+
+	queued_id = bt_gatt_client_write_long_value(context->client, false,
+				step->handle, 0, write_data_1,
+				sizeof(write_data_1),
+				test_long_write_canceled_cb, context,
+				test_long_write_destroy);
+	g_assert(queued_id);
+
+	/*
+	 * Cancel the long write whose Prepare Write has been sent, and a
+	 * queued one: the queued long write in between is written once the
+	 * Execute Write discarding the prepared value completes.
+	 */
+	g_assert(bt_gatt_client_cancel(context->client, sent_id));
+	g_assert(bt_gatt_client_cancel(context->client, queued_id));
+}
+
+static void test_long_write_cancel_post(struct context *context)
+{
+	g_assert_cmpint(long_write_destroyed, ==, 2);
+}
+
+static const struct test_step test_long_write_cancel_1 = {
+	.handle = 0x0007,
+	.func = test_long_write_cancel,
+	.post_func = test_long_write_cancel_post,
+};
+
 static void test_reliable_write_cb(bool success, bool reliable_error,
 					uint8_t att_ecode, void *user_data)
 {
@@ -4689,6 +4806,42 @@ int main(int argc, char *argv[])
 			raw_pdu(0x18, 0x01),
 			raw_pdu(0x19));
 
+	define_test_client("/robustness/write-value-long", test_client,
+			service_db_1, &test_write_long_value_1,
+			SERVICE_DATA_1_PDUS,
+			array_pdu(long_data_2_prep_req),
+			array_pdu(long_data_2_prep_rsp),
+			raw_pdu(0x16, 0x07, 0x00, 0xfb, 0x01,
+				0xff, 0xff, 0xff, 0xff, 0xff),
+			raw_pdu(0x17, 0x07, 0x00, 0xfb, 0x01,
+				0xff, 0xff, 0xff, 0xff, 0xff),
+			raw_pdu(0x18, 0x01),
+			raw_pdu(0x19));
+
+	define_test_client("/robustness/long-write-queued", test_client,
+			service_db_1, &test_long_write_queued_1,
+			SERVICE_DATA_1_PDUS,
+			raw_pdu(0x16, 0x07, 0x00, 0x00, 0x00, 0x01, 0x02, 0x03),
+			raw_pdu(0x17, 0x07, 0x00, 0x00, 0x00, 0x01, 0x02, 0x03),
+			raw_pdu(0x18, 0x01),
+			raw_pdu(0x19),
+			raw_pdu(0x16, 0x07, 0x00, 0x00, 0x00, 0x04, 0x05, 0x06),
+			raw_pdu(0x17, 0x07, 0x00, 0x00, 0x00, 0x04, 0x05, 0x06),
+			raw_pdu(0x18, 0x01),
+			raw_pdu(0x19));
+
+	define_test_client("/robustness/long-write-cancel", test_client,
+			service_db_1, &test_long_write_cancel_1,
+			SERVICE_DATA_1_PDUS,
+			raw_pdu(0x16, 0x07, 0x00, 0x00, 0x00, 0x01, 0x02, 0x03),
+			raw_pdu(0x17, 0x07, 0x00, 0x00, 0x00, 0x01, 0x02, 0x03),
+			raw_pdu(0x18, 0x00),
+			raw_pdu(0x19),
+			raw_pdu(0x16, 0x07, 0x00, 0x00, 0x00, 0x04, 0x05, 0x06),
+			raw_pdu(0x17, 0x07, 0x00, 0x00, 0x00, 0x04, 0x05, 0x06),
+			raw_pdu(0x18, 0x01),
+			raw_pdu(0x19));
+
 	define_test_client("/TP/GAW/CL/BI-07-C", test_client, service_db_1,
 			&test_long_write_2,
 			SERVICE_DATA_1_PDUS,
-- 
2.43.0

