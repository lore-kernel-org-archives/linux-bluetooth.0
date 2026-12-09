Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816544;
	b=clwDVhSlBqrqL1fe5qz83CJRxqwQXvaqKJrGQacmnyWqO0tf7ag2kLC9NVm6PIfGwew0
	 ocejX2O3m2q7Wd4WFJlGLlAliVhWIcqRyXyh44O+qWwfNnvb0tvw18B4WvAOpcyPi2yaR
	 Qa5+2EqfPYogSbN753619xh3LDB1AWapORZyr95Q46TOstlsdKo8yd1AwrAvCuCTHbqJQ
	 RE9JP8tkcsrk9gY0J1zP85rUXsNZcT8YZsJiAnTdE81XnJrK9XmGMBm3S9zT+c5wRyd4M
	 vrpI/GZfUO0FXZJPBoTaP5UYG9jKYC427S2y7nfp0W7t/EpW9DIb56bEops6a0QTxEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LroNyZMm/eSoTchhbrEbLgZR8gGP2V6rFdSyWLQKRNQ=;
	b=f8cqlq4Ni4xHRIJpXQ/KfINvvp6bYXE6nla/ZsfrObkAMlWXoQEdkGpXJtaYeZMoPBE/
	 OwcfLLtoMw7gyQjkg/uL01r38o/iVoYhS5A8fJO2Y6w6T05oonAZEQPpzm7OzvzPeeD8U
	 4kYTAoF2w8xW04kHrjkcn6vXYeWSzBYvRl/Lvv14GKQtOPP5KBL086xln0q/6cKamOXsb
	 V6qzp65sjc4PPeDJb/RQPFDHkMd/i4b6/U5n47TsRPmYy5gBEwkoTSXzs8u4YZvMakTk2
	 i/ENjx9EmDjF+SD/7WB6w/FHhRvOBjmFwU8obEzubW/qPJVA/ycwrE4tm2/24NeS4Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCQf8nvz;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A05606A330
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 11:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A05606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCQf8nvz
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb5f0c5348so329195e9.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 03:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816542; x=1797421342; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LroNyZMm/eSoTchhbrEbLgZR8gGP2V6rFdSyWLQKRNQ=;
        b=rCQf8nvzEeTHJ94COmn17VWU3kBItrqPTjCc1YxM46dJ9F2QBjEzFKWO1pxJoKzQ6w
         mBxGE2pQG8u+C2DXFO2pY40Dm1Wzq8x0QzTfFst1hxNKMW9quMzGBjeBF5/xPTK4qQhI
         NzRy6OO5innbu5U3QCtEk13DShgmt2DGFWHIoWw3laDmlQCFNXjuxBalmJsx7A0Eh4mp
         Cx/A+W1GCrWrFhLap8kNCQDvZXyr6VERZMAwmKboGHZWcJzVQcqQp1ZycUf1NZH0XPSa
         wkYagZLsKPudIT0wWYJYjhE+ePVOYRlPEEaxjsGnl3A+Z/9lhXQ9cY6nIAFYk1QTfHS1
         1daQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816542; x=1797421342;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LroNyZMm/eSoTchhbrEbLgZR8gGP2V6rFdSyWLQKRNQ=;
        b=eF7kk5Ik5dzCOeqi9Myh4N5SWOulgsobRF0lmxFaKdvNOJQmit0cXax/EKFBJmgFPV
         IYn9FxwcSecDX9tjYcxSBxTU1grHT6iQlcCCA9g58Kji9BODv40FqewKIS9LEtCzOi7H
         rkSeKzwcUeQg51chPKA2K59oBYSJZWQPJkLxFrwtKvLp+OXi24IQGBLiEIOCA1ZwV2RT
         1UO678q7LSNnRT5UEBGNdfZ6F3wZZEtATNtGNA29q/CbXTYNuDVUYHr6dJTsp0rh9Kxz
         HOtve8bJuu+szalXFM9hK//NaAkt6E7ZpEQG1mYlB58dpAECaGt7s+/I9MSdDdYZJx89
         QcHg==
X-Gm-Message-State: APuU4Z+mueafCR+3imF8iek39+/EvfuH76q1S6TLuRgfm9DI6x3/ZbRb
	BnuO+ysdKIamIo8GIID9JIvoZADjlYmnGoFi/Nxyf7/ZOD4GK8s8gtGsxSrViTcD
X-Gm-Gg: AZFdTZeta+fCuTWP4zPo75vZ+zbDOQmi58iAplXyRYEfnqq0EcEwzy27OLxK8hrS53o
	rCx0CvaQzyUS7wytr/SilV+X9AbRwAgWH98cM0tAq7TY/2iDQusQr+GRWT7yOahYRw/O6oas9AH
	iIZ8Sdf2d03psZf2t+IpmBxSsigz3Q6sF7Ui58jadd1yep9WREanS+/7vNeZadHYgK1A9nNBOvR
	lyA1zmlqB5VxZpmLOMxGHHCyReoK5dmQ/hWzjdlMJ2nLKp2NtAB1hV4GTtTkD8JPxHMDZElnrjN
	6+nl/PJBzb9glP8YEUMGdzI61rYT1h7sowRuWGpCmXiWqQ0XvXVTGWNuqqPdQcCBjFsMhSh1G7l
	cMnG/pioZPGgZnQd9IyQW8C45GYiaPgxVCrfhAwXocULy+7ETzHfwXl3n+czrYCKKGNSaKtV0cH
	ZXxhwKT4zpUMZpngiG4bwr1tb7eD1i5wGdmzoM0xL1DP6c4XzsXhzod+QxMkMMZHOgT7JVOSmgH
	D3RGNo2MCBUbxDNh6Vyolz9/ncxpPNIxbAtSqFnJi+/s+Mr+taIWl8lyqF7rM0ZepM0YOQ3s6Du
	XuSm1FvSZrnrarsv1U161j9m+TH/eoHq3nol4TqFJ/OVHRNEEW58xg==
X-Received: by 2002:a05:600c:620f:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bc11e2c97cmr18064625e9.0.1796816542320;
        Wed, 09 Dec 2026 03:42:22 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c21:9035:1c71:6374:8d37:f532])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f2468cfsm44566875e9.5.2026.12.09.03.42.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:42:21 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v7 14/14] iso-tester: Add BIG tests with MGMT advertising
Date: Wed,  9 Dec 2026 12:41:57 +0100
Message-ID: <20261209114157.419428-15-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209114157.419428-1-rolandschober1968@gmail.com>
References: <20261209114157.419428-1-rolandschober1968@gmail.com>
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

Remove Advertising is refused with Busy for the advertising instance
of a BIG, and for all instances while one of them is that of a BIG:
the controller does not remove an advertising set which has periodic
advertising enabled. The set carries the periodic advertising of the
BIG and is removed when the BIG is terminated. For all instances
nothing is disabled before the command is refused. The socket is kept
open until the reply, so that the BIG is there when the command runs.

A BIG is refused on an instance which Add Periodic Advertising
Parameters made periodic, and the instance stays that of its train:
its periodic advertising data can still be set. A BIG which leaves
the choice of its advertising set to the kernel gets another one.

An instance which a BIG took while it waited for Add Extended
Advertising Data stays when that command fails.

Assisted-by: Claude:claude-fable-5-2
---
 tools/iso-tester.c | 343 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 341 insertions(+), 2 deletions(-)

diff --git a/tools/iso-tester.c b/tools/iso-tester.c
index bfc905643..7848cfe6f 100644
--- a/tools/iso-tester.c
+++ b/tools/iso-tester.c
@@ -697,6 +697,9 @@ struct iso_client_data {
 	bool pa_bind;
 	bool big;
 	bool terminate;
+	const uint8_t *remove_adv;
+	bool keep_adv;
+	bool fail_ext_adv_data;
 
 	/* Enable BT_PKT_SEQNUM for RX packet sequence numbers */
 	bool pkt_seqnum;
@@ -955,7 +958,7 @@ static void test_data_free(void *test_data)
 	free(data);
 }
 
-#define test_iso_full(name, type, data, setup, func, num, reason) \
+#define test_iso_timeout(name, type, data, setup, func, num, reason, timeout) \
 	do { \
 		struct test_data *user; \
 		user = new0(struct test_data, 1); \
@@ -967,9 +970,13 @@ static void test_data_free(void *test_data)
 		user->accept_reason = reason; \
 		tester_add_full(name, data, \
 				test_pre_setup, setup, func, NULL, \
-				test_post_teardown, 2, user, test_data_free); \
+				test_post_teardown, timeout, user, \
+				test_data_free); \
 	} while (0)
 
+#define test_iso_full(name, type, data, setup, func, num, reason) \
+	test_iso_timeout(name, type, data, setup, func, num, reason, 2)
+
 #define test_le52(name, data, setup, func, num, reason) \
 	test_iso_full(name, HCIEMU_TYPE_BREDRLE52, data, setup, func, num, \
 			reason)
@@ -2141,6 +2148,45 @@ static const struct iso_client_data bcast_1_1_16_2_1_send = {
 	.base_len = sizeof(base_lc3_16_2_1),
 };
 
+/* Remove Advertising for the instance of a BIG, and for all instances */
+static const uint8_t remove_adv_instance_1[] = { 0x01 };
+static const uint8_t remove_adv_all[] = { 0x00 };
+
+static const struct iso_client_data bcast_1_1_16_2_1_remove_adv = {
+	.qos = QOS_OUT_1_1_16_2_1,
+	.expect_err = 0,
+	.send = &send_16_2_1,
+	.bcast = true,
+	.base = base_lc3_16_2_1,
+	.base_len = sizeof(base_lc3_16_2_1),
+	.remove_adv = remove_adv_instance_1,
+};
+
+static const struct iso_client_data bcast_1_1_16_2_1_remove_adv_all = {
+	.qos = QOS_OUT_1_1_16_2_1,
+	.expect_err = 0,
+	.send = &send_16_2_1,
+	.bcast = true,
+	.base = base_lc3_16_2_1,
+	.base_len = sizeof(base_lc3_16_2_1),
+	.remove_adv = remove_adv_all,
+	.keep_adv = true,
+};
+
+/* Add Extended Advertising Data fails for an instance which a BIG took while
+ * it waited for the data: the instance stays, it is that of the BIG.
+ */
+static const struct iso_client_data bcast_1_1_16_2_1_pending_instance = {
+	.qos = QOS_OUT_1_1_16_2_1,
+	.expect_err = 0,
+	.send = &send_16_2_1,
+	.bcast = true,
+	.base = base_lc3_16_2_1,
+	.base_len = sizeof(base_lc3_16_2_1),
+	.remove_adv = remove_adv_instance_1,
+	.fail_ext_adv_data = true,
+};
+
 static const struct iso_client_data bcast_16_2_1_send_sid = {
 	.qos = QOS_OUT_16_2_1,
 	.expect_err = 0,
@@ -3786,6 +3832,106 @@ static void iso_send_data(struct test_data *data, struct tester_io *io)
 	data->step++;
 }
 
+static const uint8_t mgmt_train_ext_adv_params[] = {
+	0x01, /* instance */
+	0x80, 0x00, 0x00, 0x00, /* flags: secondary channel LE 1M */
+	0x00, 0x00, /* duration */
+	0x00, 0x00, /* timeout */
+	0x00, 0x00, 0x00, 0x00, /* min_interval */
+	0x00, 0x00, 0x00, 0x00, /* max_interval */
+	0x7f, /* tx_power */
+};
+
+static const uint8_t mgmt_train_params[] = {
+	0x01, /* instance */
+	0x50, 0x00, /* min_interval: 100 ms */
+	0x50, 0x00, /* max_interval */
+	0x00, 0x00, 0x00, 0x00, 0x00, /* no subevents */
+};
+
+static const uint8_t mgmt_train_ext_adv_data[] = {
+	0x01, /* instance */
+	0x04, /* adv data len */
+	0x00, /* scan rsp len */
+	0x03, 0x19, 0x01, 0x23, /* GAP Appearance */
+};
+
+static const uint8_t mgmt_train_data[] = {
+	0x01, /* instance */
+	0x04, /* data len */
+	0x03, 0x19, 0x01, 0x23, /* GAP Appearance */
+};
+
+static bool adv_disabled;
+
+/* The advertising set of a BIG carries its periodic advertising: it is not
+ * removed while the BIG is there.
+ */
+static void remove_adv_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	tester_print("Remove Advertising: %s (0x%02x)", mgmt_errstr(status),
+								status);
+
+	if (status != MGMT_STATUS_BUSY) {
+		tester_warn("Expected status 0x%02x", MGMT_STATUS_BUSY);
+		tester_test_failed();
+		return;
+	}
+
+	if (adv_disabled) {
+		tester_warn("Advertising disabled for a refused removal");
+		tester_test_failed();
+		return;
+	}
+
+	tester_test_passed();
+}
+
+/* Both LE Set Extended Advertising Enable and LE Set Periodic Advertising
+ * Enable start with the Enable parameter.
+ */
+static bool hook_adv_disable(const void *msg, uint16_t len, void *user_data)
+{
+	const uint8_t *enable = msg;
+
+	if (len && !enable[0])
+		adv_disabled = true;
+
+	return true;
+}
+
+static bool hook_drop_cmd(const void *msg, uint16_t len, void *user_data)
+{
+	return false;
+}
+
+static void remove_adv(struct test_data *data)
+{
+	const struct iso_client_data *isodata = data->test_data;
+
+	mgmt_send(data->mgmt, MGMT_OP_REMOVE_ADVERTISING, data->mgmt_index, 1,
+					isodata->remove_adv,
+					remove_adv_callback, NULL, NULL);
+}
+
+static void failed_ext_adv_data_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+
+	tester_print("Add Extended Advertising Data: %s (0x%02x)",
+						mgmt_errstr(status), status);
+
+	if (status == MGMT_STATUS_SUCCESS) {
+		tester_warn("Expected the command to fail");
+		tester_test_failed();
+		return;
+	}
+
+	remove_adv(data);
+}
+
 static bool iso_pollout(struct tester_io *io, uint32_t cond,
 				void *user_data)
 {
@@ -3816,6 +3962,47 @@ static bool iso_pollout(struct tester_io *io, uint32_t cond,
 	if (isodata->bcast) {
 		if (isodata->past)
 			return false;
+
+		if (isodata->remove_adv) {
+			/* Keep the socket, and with it the BIG, until the
+			 * test is done.
+			 */
+			if (!data->io_queue)
+				data->io_queue = queue_new();
+
+			queue_push_tail(data->io_queue, tester_io_ref(io));
+
+			adv_disabled = false;
+
+			if (isodata->keep_adv) {
+				hciemu_add_hook(data->hciemu,
+					HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE,
+					hook_adv_disable, NULL);
+				hciemu_add_hook(data->hciemu,
+					HCIEMU_HOOK_PRE_CMD,
+					BT_HCI_CMD_LE_SET_PA_ENABLE,
+					hook_adv_disable, NULL);
+			}
+
+			if (isodata->fail_ext_adv_data) {
+				hciemu_add_hook(data->hciemu,
+						HCIEMU_HOOK_PRE_CMD,
+						BT_HCI_CMD_LE_SET_EXT_ADV_DATA,
+						hook_drop_cmd, NULL);
+				mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_DATA,
+					data->mgmt_index,
+					sizeof(mgmt_train_ext_adv_data),
+					mgmt_train_ext_adv_data,
+					failed_ext_adv_data_callback,
+					NULL, NULL);
+				return false;
+			}
+
+			remove_adv(data);
+			return false;
+		}
+
 		tester_test_passed();
 		return false;
 	}
@@ -4974,6 +5161,136 @@ static void test_bcast(const void *test_data)
 	setup_connect(data, 0, iso_connect_cb);
 }
 
+/* A periodic advertising train set up over MGMT on instance 1 */
+static void mgmt_train_data_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	tester_print("Add Periodic Advertising Data: %s (0x%02x)",
+						mgmt_errstr(status), status);
+
+	if (status != MGMT_STATUS_SUCCESS) {
+		tester_warn("The instance is no longer that of the train");
+		tester_test_failed();
+		return;
+	}
+
+	tester_test_passed();
+}
+
+/* The BIG is refused, and the instance is still the one of the train: its
+ * data can be set, which is not possible for the instance of a BIG.
+ */
+static bool iso_connect_cb_mgmt_train(struct tester_io *io, uint32_t cond,
+							void *user_data)
+{
+	struct test_data *data = tester_get_data();
+	int err, sk_err, sk;
+	socklen_t len = sizeof(sk_err);
+
+	data->io_id[0] = 0;
+
+	sk = tester_io_get_fd(io);
+
+	if (getsockopt(sk, SOL_SOCKET, SO_ERROR, &sk_err, &len) < 0)
+		err = -errno;
+	else
+		err = -sk_err;
+
+	if (err < 0)
+		tester_print("Connect failed: %s (%d)", strerror(-err), -err);
+
+	if (!err) {
+		tester_warn("BIG created on the instance of a MGMT train");
+		tester_test_failed();
+		return false;
+	}
+
+	mgmt_send(data->mgmt, MGMT_OP_ADD_PERIODIC_ADV_DATA, data->mgmt_index,
+				sizeof(mgmt_train_data), mgmt_train_data,
+				mgmt_train_data_callback, NULL, NULL);
+
+	return false;
+}
+
+static void mgmt_train_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+
+	tester_print("Add Extended Advertising Data: %s (0x%02x)",
+						mgmt_errstr(status), status);
+
+	if (status != MGMT_STATUS_SUCCESS) {
+		tester_test_failed();
+		return;
+	}
+
+	setup_connect(data, 0, iso_connect_cb_mgmt_train);
+}
+
+/* Start a periodic advertising train over MGMT on the instance which the BIG
+ * asks for.
+ */
+static void test_bcast_mgmt_train(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_PARAMS, data->mgmt_index,
+				sizeof(mgmt_train_ext_adv_params),
+				mgmt_train_ext_adv_params, NULL, NULL, NULL);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+				data->mgmt_index, sizeof(mgmt_train_params),
+				mgmt_train_params, NULL, NULL, NULL);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_DATA, data->mgmt_index,
+				sizeof(mgmt_train_ext_adv_data),
+				mgmt_train_ext_adv_data, mgmt_train_callback,
+				NULL, NULL);
+}
+
+static void mgmt_train_bcast_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = tester_get_data();
+
+	tester_print("MGMT advertising: %s (0x%02x)", mgmt_errstr(status),
+								status);
+
+	if (status != MGMT_STATUS_SUCCESS) {
+		tester_test_failed();
+		return;
+	}
+
+	setup_connect(data, 0, iso_connect_cb);
+}
+
+/* The first instance is made periodic over MGMT, and the BIG leaves the
+ * choice of its advertising set to the kernel: it gets another one. The
+ * instance waits for its data, as the emulator has a single train.
+ */
+static void test_bcast_mgmt_periodic_auto(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_PARAMS, data->mgmt_index,
+				sizeof(mgmt_train_ext_adv_params),
+				mgmt_train_ext_adv_params, NULL, NULL, NULL);
+	mgmt_send(data->mgmt, MGMT_OP_ADD_PERIODIC_ADV_PARAMS,
+				data->mgmt_index, sizeof(mgmt_train_params),
+				mgmt_train_params, mgmt_train_bcast_callback,
+				NULL, NULL);
+}
+
+/* The BIG asks for an instance which waits for its data */
+static void test_bcast_pending_instance(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	mgmt_send(data->mgmt, MGMT_OP_ADD_EXT_ADV_PARAMS, data->mgmt_index,
+				sizeof(mgmt_train_ext_adv_params),
+				mgmt_train_ext_adv_params,
+				mgmt_train_bcast_callback, NULL, NULL);
+}
+
 static void test_past(const void *test_data)
 {
 	struct test_data *data = tester_get_data();
@@ -5705,6 +6022,28 @@ int main(int argc, char *argv[])
 							&bcast_1_1_16_2_1_send,
 							setup_powered,
 							test_bcast);
+	test_iso("ISO Broadcaster Remove Advertising - Busy",
+						&bcast_1_1_16_2_1_remove_adv,
+						setup_powered,
+						test_bcast);
+	test_iso("ISO Broadcaster Remove Advertising all - Busy",
+					&bcast_1_1_16_2_1_remove_adv_all,
+					setup_powered,
+					test_bcast);
+	test_iso("ISO Broadcaster on a MGMT train - Refused",
+						&bcast_1_1_16_2_1_send,
+						setup_powered,
+						test_bcast_mgmt_train);
+	test_iso("ISO Broadcaster BIS auto, MGMT periodic instance - Success",
+						&bcast_16_2_1_send,
+						setup_powered,
+						test_bcast_mgmt_periodic_auto);
+	test_iso_timeout("ISO Broadcaster on a pending instance - Kept",
+					HCIEMU_TYPE_BREDRLE52,
+					&bcast_1_1_16_2_1_pending_instance,
+					setup_powered,
+					test_bcast_pending_instance, 1, 0x00,
+					10);
 	test_iso("ISO Broadcaster SID auto - Success", &bcast_16_2_1_send_sid,
 							setup_powered,
 							test_bcast);
-- 
2.47.3

