Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797594876;
	b=dUrbgAM8zqtJpLQpqje+pfm8yemwVgtTxHa7bDLGj7j0MWH54yInRtX19dXl2zO8nokA
	 5NWtLv1KGCOFXhwGprJhZefxXYCG9z7FxJcTwxbbOuJNODV10pHMgBNOvwlNqx9iCuJKe
	 F/+kk2jjesSOjCeAMroNaTgbH8ykBCCgv3OtEELdQDq4Dzd8rph4PP3SzZwCcbEr/p9xh
	 8mJLtMec1V8P88K5h8W4XjwBomOfkIA0kChLXEwIvsxWNxvJS3rFC9CafXrhHTg4zlqao
	 PCVNDRW6SzKnvpsi37Jxau5Vr5RCxMCL65Js2zj9/bxX/ASjkA0of4hCbmWPJBk79rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594876;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CYb0Go2f0F0PqMbEV6Me8sI2vuUOZN1cYHCv0UuCLx0=;
	b=tf8J4GRMUl3281JN6Eh3j4+yloFH3WvpabHIVBJgzfPEtfzsZmhuOwqsNyj4WMdSK+9p
	 5uAbjPWeBqfW4DX9HaZF5oG11+FGMmEKYFyHiB7OPwxAu4//tbjkPGxK0GZdHX4KXgBXY
	 L54qZLyOu/bkNdo6A/HgBVo1ALBhGcSXLqTHX+Ht942o8dDpy3TLaUDKwtvQsdIHxuBhw
	 qSx6DJfwE3yuN0+JpbLj+pHG3BVM5EMvoOIVh48zgu/fw2TClvvA0AviFAHdBCmROROKP
	 Y+T8V4lPBd8hE1ALHaqEexy84fzcYkPcA6Nqy5sFdvWbZBNcODT76x3X3sGSobgiQ5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkzh7ZdU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5644C606A333
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkzh7ZdU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797594876;
	b=nC/RSl+ROuOobdBzXDe5TDFGIrbL0bJfLbQXy+QT1eFoXzwTP/QA2o1bSPtaF5LMzIFd
	 yBSMpQe+/MlLXy6SmrsTSkmqsxMOFEdBcaBHVtC0wK1w5ylcQ1d82v5G45kZoUN8JiW2/
	 3FdrOhVw7LqmC6+qNym26x9ROlS8I6pl0lJdtXEwZQkHv7Crj5PVyrg2lyZO0PMq+U/2e
	 lk5nKuK4mteT/alvu7T35ht6j96is/2rXzRL+4cOIflzHw3Y8sKgZ2nt/m0o/eyAK0OQ4
	 YMZOp/iKSSzwJy0cDIyxeMveFh5dhdmuAitqGTmMX/nhamOf4FTc2wTqOES6E/TieaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797594876;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=CYb0Go2f0F0PqMbEV6Me8sI2vuUOZN1cYHCv0UuCLx0=;
	b=oa4EYy8C0QlOw/KrftYGku0aQ0enG/lnmllUZVyVutPE4nBtg/9heIo3nBT+u+In48ZQ
	 wOZOpVZW+bNSpAQL3lDq0l2nSgSi1UfsuO0haSPCWcpKEjpp4z8mZzJQCISRgVd5nDYPQ
	 rsJ9D9G75NWtCo3K32TUZymWWJHagSSrf6LnG81+bpnvyZoOFiBxD60HtiZikxH6x8n2r
	 RmlCWmWYGmPINVOgJQmd/hAFaTM614/lA5yRpG9Ba1zy5isH8xc0KQNsp3eVBzK+kn4/i
	 hKG7asKcDszi4adfduc7W30dbmc7SebLzOyT2oJ/Qxrp+OaL6JiEiGfRc8fy60ulG+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8EE2A1F000DB
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594876;
	bh=CYb0Go2f0F0PqMbEV6Me8sI2vuUOZN1cYHCv0UuCLx0=;
	h=From:Date:Subject:References:In-Reply-To:To:Reply-To;
	b=jkzh7ZdUmGnhGMYWhdPAgelx9a/Ao76r53igSpmWBOHAYI4U1YMceFbeX1vpc3jDn
	 oVPBeGvOQ9VIBaSsbOZu7WsavDOqStn2X8hdH8d3oPzgVO2E4/lmlpFotK+7+1x6Z9
	 Pd7KsLmYjvmNgLWoFUviYjFsn73mBM4vaWkSyv/dsrs98dxOWm1gry6+IKIL20kbMO
	 PxRNvgHQjs81VR6JK9i9fIdK6hX1qAadeUiJ+oVB15l+DzClRmpq1DhlIc0XAtwzSd
	 vCYBlzagFehMXHSxKy5mLW4Hte3Oxx2qzd/ittubFckAT12vqa+wsEtElIAD7fEGq1
	 DTsfd7Yyfs+ZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C199552A2
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 11:54:35 +0000 (UTC)
From: Samuel Herdman via B4 Relay <devnull+lk.gzpc0.passmail.com@kernel.org>
Date: Fri, 18 Dec 2026 22:54:15 +1100
Subject: [PATCH BlueZ 2/3] unit/test-gatt: Add test for skipping features
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261218-client-features-v1-v1-2-0d4348f4151c@passmail.com>
References: <20261218-client-features-v1-v1-0-0d4348f4151c@passmail.com>
In-Reply-To: <20261218-client-features-v1-v1-0-0d4348f4151c@passmail.com>
To: linux-bluetooth@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594873; l=2890;
 i=lk.gzpc0@passmail.com; s=linux-kernel-email; h=from:subject:message-id;
 bh=Spco8R0JASqnkEyO4omMj+gToaXiyJY60xdCboeMmeI=;
 b=s1nDJoC3WSV9HLabM1AtJp/AXqaYj8dV2w9baxJQuZUzNTk+QAjFlJWcHx2kOOetucES1veUU
 RYgAXea9eEbDzc44KJge9Z7sowf93Ft2cevWOtgwERxgaalTWKnFN5B
X-Developer-Key: i=lk.gzpc0@passmail.com; a=ed25519;
 pk=tqivbAq+N5SMZTlmU8VfcD5yzezM4r5J8zXeFSl+KIE=
X-Endpoint-Received: by B4 Relay for
 lk.gzpc0@passmail.com/linux-kernel-email with auth_id=1519
X-Original-From: Samuel Herdman <lk.gzpc0@passmail.com>
Reply-To: lk.gzpc0@passmail.com
Content-Transfer-Encoding: 7bit

From: Samuel Herdman <lk.gzpc0@passmail.com>

This adds /robustness/client-features/skip which checks that Client
Supported Features is not written, and that no feature is in use, after
bt_gatt_client_skip_features.

Assisted-by: Claude:claude-opus-5-5
---
 unit/test-gatt.c | 56 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/unit/test-gatt.c b/unit/test-gatt.c
index abb0de9cc..ad62bf3c9 100644
--- a/unit/test-gatt.c
+++ b/unit/test-gatt.c
@@ -2060,6 +2060,42 @@ static void test_client_cancel_features(gconstpointer data)
 	context_quit(context);
 }
 
+static void skip_features_read_cb(bool success, uint8_t att_ecode,
+					const uint8_t *value, uint16_t length,
+					void *user_data)
+{
+	struct context *context = user_data;
+
+	g_assert(success);
+
+	context_quit(context);
+}
+
+static void test_skip_features(struct context *context)
+{
+	const struct test_step *step = context->data->step;
+
+	g_assert_cmpint(bt_gatt_client_get_features(context->client), ==, 0);
+
+	/* A write of the features would be received ahead of this request */
+	g_assert(bt_gatt_client_read_value(context->client, step->handle,
+					skip_features_read_cb, context, NULL));
+}
+
+static const struct test_step test_skip_features_1 = {
+	.handle = 0x0003,
+	.func = test_skip_features,
+	.features = BT_GATT_CHRC_CLI_FEAT_ROBUST_CACHING |
+					BT_GATT_CHRC_CLI_FEAT_NFY_MULTI,
+};
+
+static void test_client_skip_features(gconstpointer data)
+{
+	struct context *context = create_context(512, data);
+
+	g_assert(bt_gatt_client_skip_features(context->client));
+}
+
 static struct context *create_server_context(gconstpointer data)
 {
 	struct context *context = create_context(512, data);
@@ -2942,6 +2978,26 @@ int main(int argc, char *argv[])
 				0x01, 0x18),
 			raw_pdu(0x08, 0x04, 0x00, 0xff, 0xff, 0x3a, 0x2b));
 
+	define_test_client("/robustness/client-features/skip",
+			test_client_skip_features, NULL, &test_skip_features_1,
+			CLIENT_INIT_PDUS,
+			raw_pdu(0x10, 0x01, 0x00, 0xff, 0xff, 0x00, 0x28),
+			raw_pdu(0x11, 0x06, 0x01, 0x00, 0x03, 0x00,
+				0x01, 0x18),
+			raw_pdu(0x10, 0x04, 0x00, 0xff, 0xff, 0x00, 0x28),
+			raw_pdu(0x01, 0x10, 0x04, 0x00, 0x0a),
+			raw_pdu(0x10, 0x01, 0x00, 0xff, 0xff, 0x01, 0x28),
+			raw_pdu(0x01, 0x10, 0x01, 0x00, 0x0a),
+			raw_pdu(0x08, 0x01, 0x00, 0x03, 0x00, 0x02, 0x28),
+			raw_pdu(0x01, 0x08, 0x01, 0x00, 0x0a),
+			raw_pdu(0x08, 0x01, 0x00, 0x03, 0x00, 0x03, 0x28),
+			raw_pdu(0x09, 0x07, 0x02, 0x00, 0x0a, 0x03, 0x00,
+				0x29, 0x2b),
+			raw_pdu(0x08, 0x03, 0x00, 0x03, 0x00, 0x03, 0x28),
+			raw_pdu(0x01, 0x08, 0x03, 0x00, 0x0a),
+			raw_pdu(0x0a, 0x03, 0x00),
+			raw_pdu(0x0b, 0x00));
+
 	service_db_1 = make_service_data_1_db();
 	service_db_2 = make_service_data_2_db();
 	service_db_3 = make_service_data_3_db();

-- 
2.54.0


