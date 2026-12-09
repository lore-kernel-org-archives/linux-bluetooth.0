Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821019;
	b=A/+yzProHTxLpM6RMqOcYiaXSaEeQke3f7X7kpvGJbRhulVGmL/a3/b/Q2foEyN5dj+L
	 KOpfLncEtNfzLZmp/4BqZZYKdDNCkintfAr+hiBx/vfcRwiky36e2TrZtrai0/8w9gUjd
	 EcvAtMmlrM0wCE0/CWA+PW2QtHxKUpAcHg0OW8OtfrgPgXI3V1aad8AdhxUa0AK8uOkbq
	 CY0w+sHv+9yyzFkfz/70f0/zv0oz08uATroB2mEBDsss6+vqqZKCYOEM+nRvgnHrpvEry
	 3iDbzYl4wGD8KpvlAuIoW8+sfJXShi8s+Ork+AyWeV/+Nbsj07p/ZJKpX65RgzI2U9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L1sp3+yD2TeCTSKcp1ae2xNl4aIQMwiyEcZWOsVAa5s=;
	b=QCBCj1vOrhk9p8D+AgJr/meDKGa7P2C8MCWJfJ8KqE8McfZ1CGb5XyhdXEFOYK5+HxW8
	 q2ZZoAz43D6jsZfNKQtOm7wN1SUQwFWm1YP0O4hJNXOCc5GAs6MN3KGHIofDF9R6ytY/L
	 OBXXiVOQO7/EiTpi4fnDiLjsFwVE2M3+EiVcI1jjBAMSeGNC33KefjjyHbzOLGIfgZvpv
	 Uh4N1YCtjd/N7Icg5Hb5bQ8nVxR+mL0L4Y6iP5pLb17T0Ymui99ydf+Dw2guQXigtqaq5
	 xKE0Q+2U3mDY3lEPLqvi1M2pBtZRbJXWzEf2TkH/0E/xIv1A7i4LCwZtkQluOpJJ/9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UghCycHz;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95121606A32F
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 12:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95121606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UghCycHz
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-49355a50d11so59880f8f.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 04:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796821017; x=1797425817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L1sp3+yD2TeCTSKcp1ae2xNl4aIQMwiyEcZWOsVAa5s=;
        b=UghCycHz4AetdnJGXGYxNAzEvPOhNbg/W5ZONxC6X8WNPMDt24GmpCszi/XGlZdh+b
         RrYKSunGancWqjm/EnBZcm5m8MgjWlrrUgmyKl4DCWYwHmXTamD0892Q0WRNwOEE83NN
         VQAmPvMSEpOnFmyGzbsJGnEkSzo7kG0xMcyYiHRPK+jQUArsRl5R+nHugbEsX790/jRY
         ctWSy4gViTG61aqN36dor/qDH7p/7OUHh3iQphgKfyz8Sb2ne6DlgR0JiXeaoHjxKwQp
         H9DIW9e1ET0KLO2kFHGd1ZntmliYltJSKe6vDeBDOoGwiPyDIbXqiPXPnhAlWwjogQe1
         fvBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821017; x=1797425817;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L1sp3+yD2TeCTSKcp1ae2xNl4aIQMwiyEcZWOsVAa5s=;
        b=uHU5lyb5vu3elRw1gFdAJeQA2HM6Mpq9Qqi3By5aBe7IEdTiF6+cwM3OLk65td5aqG
         JVyeoPnXnuqv5OL/LXWrs/hM65lS6wwR6mhKtXLtyORKXmXh7UOtSzHlBFB9Lw74euKd
         pmFVMNXRpwe4Ns9TO1G8AMN7aKeGUOJJr/FDMLRT5wuURNEcqWzFRfdb6ITFyDvTOzMe
         Gl2bd8E3bPUu+3lHW/nXVfRnnMamVfK9s6epoI4bXmo1/4PjS7pCrUzfBzNV+1ANP4Ck
         mItUeAC9Oxo7RbayGHbQbivCOM93dRsjlQbecbHuYKgpHHIfYs+sPlM5j25MCmBe6IHf
         eqyQ==
X-Gm-Message-State: AB4q+uH9tAhR7HeiNlhU2CsI+0NgW5F9Z/6V1hlYB8Pc2zzooYN9kkaa
	cguvvANUoU6uMnpD0E2+bZ6GC5rLdNp+4e7GrqoL8+QaiYLj7syUebFRqjKbo6hcqxTNUA==
X-Gm-Gg: AZFdTZcFcOO0SuOGjO1dKtj38FhcNJZTi1Rh44XC874Dz3iO2i4d+QfoQRKDXKA2Ex1
	X+lYueBjzDAXYX2Y0PO3BsUTivC5rnPp2i6O1yHe1LvGNUYLe+oGBfu9kmj71sZTxd16qr845yw
	C/GooyTtXmUZ73qt+97d+c+z4QZ69Dd7BZfaMGOTduREsd9IWLdpJs/10e0Zo+220aVrVhqLYa4
	gAGpi4MILwVKQSD+JaDVH7ZnV7eRg/C0Eh2dW1wfp5U4vg1b3mDlWIvXI08vpa49eigOP9Ok7Ak
	PXvX3mbcRdg8rhZYocWTo3+dzWgUdfntGaUa0yrW0lvtvuMdEW0cY4JUPtsD90Y5z/9f7RhwHYO
	XtooRVP8LvAHRrpT+d2nDIL+7wvBlC7nlN7gyY0QRC5lz0cb+evPSCHxIeDT29n/qoQuRH8Wz4Z
	QMrtfAqMyvj3c2WyVtOBSF6nb1v1mGUAWW76jK6kFFaNz96deP/HaFYOUpA9rfO95kmDrxfBxM7
	yai4UM9xAMz98aDAiKmmb+DWNU/jy1xPX7c4ti4H90UPBGwx+cvFXeul6G8/BEFV5w4H62kpj5u
	VphQ2oShfeMq4xn49LvQT1hWdJzQgtxcwWXh5dzl+FHXR6OCl/ZZ
X-Received: by 2002:a05:6000:2689:b0:4cd:6af4:aff9 with SMTP id ffacd0b85a97d-4e0f947b8efmr2644246f8f.6.1796821016799;
        Wed, 09 Dec 2026 04:56:56 -0800 (PST)
Received: from localhost.localdomain ([2a01:599:c22:9fef:ea71:3360:4de9:2d77])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6575952f8f.54.2026.12.09.04.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:56:56 -0800 (PST)
From: Roland Schober <rolandschober1968@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Roland Schober <rolandschober1968@gmail.com>
Subject: [RFC PATCH BlueZ v8 14/14] iso-tester: Add BIG tests with MGMT advertising
Date: Wed,  9 Dec 2026 13:56:31 +0100
Message-ID: <20261209125631.602766-15-rolandschober1968@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209125631.602766-1-rolandschober1968@gmail.com>
References: <20261209125631.602766-1-rolandschober1968@gmail.com>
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
its periodic advertising data can still be set, and no command for
its advertising set is sent. That also holds when the kernel chooses
the advertising SID of the BIG, and for a BIG on instance 0x00 of a
controller with a single advertising set, which instance 1 uses. A
BIG which leaves the choice of its advertising set to the kernel gets
another one.

An instance which a BIG took while it waited for Add Extended
Advertising Data stays when that command fails.

Set Powered off with a BIG terminates the BIG before its periodic
advertising is disabled and the advertising sets are cleared.

Assisted-by: Claude:claude-fable-5-2
---
 tools/iso-tester.c | 522 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 520 insertions(+), 2 deletions(-)

diff --git a/tools/iso-tester.c b/tools/iso-tester.c
index bfc905643..7bb1cdecc 100644
--- a/tools/iso-tester.c
+++ b/tools/iso-tester.c
@@ -462,6 +462,11 @@
 		0x00, {0x00}, {}, \
 		QOS_IO(_interval, _latency, _sdu, _phy, _rtn))
 
+#define BCAST_QOS_OUT_1_0(_interval, _latency, _sdu, _phy, _rtn) \
+	QOS_BCAST_FULL(0x01, 0x00, \
+		0x00, {0x00}, {}, \
+		QOS_IO(_interval, _latency, _sdu, _phy, _rtn))
+
 #define BCAST_QOS_IN(_interval, _latency, _sdu, _phy, _rtn) \
 	QOS_BCAST_FULL(BT_ISO_QOS_BIG_UNSET, BT_ISO_QOS_BIS_UNSET, \
 		0x00, {0x00}, \
@@ -492,6 +497,7 @@
 #define QOS_OUT_ENC_16_2_1 BCAST_QOS_OUT_ENC(10000, 10, 40, 0x02, 2)
 #define QOS_OUT_1_16_2_1 BCAST_QOS_OUT_1(10000, 10, 40, 0x02, 2)
 #define QOS_OUT_1_1_16_2_1 BCAST_QOS_OUT_1_1(10000, 10, 40, 0x02, 2)
+#define QOS_OUT_1_0_16_2_1 BCAST_QOS_OUT_1_0(10000, 10, 40, 0x02, 2)
 #define QOS_IN_16_2_1 BCAST_QOS_IN(10000, 10, 40, 0x02, 2)
 #define HDT_IN_16_2_1 BCAST_QOS_IN(10000, 10, 40, BIT(4), 2)
 #define HDT_IN_2M BCAST_QOS_IN_EXT(10000, 10, 40, BIT(4), 2, BIT(0))
@@ -697,6 +703,11 @@ struct iso_client_data {
 	bool pa_bind;
 	bool big;
 	bool terminate;
+	const uint8_t *remove_adv;
+	bool keep_adv;
+	bool fail_ext_adv_data;
+	bool power_off;
+	uint8_t adv_sets;
 
 	/* Enable BT_PKT_SEQNUM for RX packet sequence numbers */
 	bool pkt_seqnum;
@@ -824,6 +835,7 @@ static void read_index_list_callback(uint8_t status, uint16_t length,
 					const void *param, void *user_data)
 {
 	struct test_data *data = tester_get_data();
+	const struct iso_client_data *isodata = data->test_data;
 
 	tester_print("Read Index List callback");
 	tester_print("  Status: 0x%02x", status);
@@ -852,6 +864,14 @@ static void read_index_list_callback(uint8_t status, uint16_t length,
 		return;
 	}
 
+	if (isodata && isodata->adv_sets &&
+			!hciemu_set_central_le_adv_sets(data->hciemu,
+							isodata->adv_sets)) {
+		tester_warn("hciemu_set_central_le_adv_sets failed");
+		tester_pre_setup_failed();
+		return;
+	}
+
 	if (tester_use_debug())
 		hciemu_set_debug(data->hciemu, hciemu_debug, "hciemu: ", NULL);
 
@@ -955,7 +975,7 @@ static void test_data_free(void *test_data)
 	free(data);
 }
 
-#define test_iso_full(name, type, data, setup, func, num, reason) \
+#define test_iso_timeout(name, type, data, setup, func, num, reason, timeout) \
 	do { \
 		struct test_data *user; \
 		user = new0(struct test_data, 1); \
@@ -967,9 +987,13 @@ static void test_data_free(void *test_data)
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
@@ -2141,6 +2165,80 @@ static const struct iso_client_data bcast_1_1_16_2_1_send = {
 	.base_len = sizeof(base_lc3_16_2_1),
 };
 
+/* The kernel chooses a SID for the BIG, which no instance has */
+static const struct iso_client_data bcast_1_1_16_2_1_send_sid = {
+	.qos = QOS_OUT_1_1_16_2_1,
+	.expect_err = 0,
+	.send = &send_16_2_1,
+	.bcast = true,
+	.base = base_lc3_16_2_1,
+	.base_len = sizeof(base_lc3_16_2_1),
+	.sid = 0xff,
+};
+
+/* The controller has a single advertising set: instance 1 uses it, and so
+ * does a BIG which asks for instance 0.
+ */
+static const struct iso_client_data bcast_1_0_16_2_1_send_1_set = {
+	.qos = QOS_OUT_1_0_16_2_1,
+	.expect_err = 0,
+	.send = &send_16_2_1,
+	.bcast = true,
+	.base = base_lc3_16_2_1,
+	.base_len = sizeof(base_lc3_16_2_1),
+	.adv_sets = 1,
+};
+
+/* Power off terminates the BIG before its periodic advertising */
+static const struct iso_client_data bcast_1_1_16_2_1_power_off = {
+	.qos = QOS_OUT_1_1_16_2_1,
+	.expect_err = 0,
+	.send = &send_16_2_1,
+	.bcast = true,
+	.base = base_lc3_16_2_1,
+	.base_len = sizeof(base_lc3_16_2_1),
+	.power_off = true,
+};
+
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
@@ -3786,6 +3884,192 @@ static void iso_send_data(struct test_data *data, struct tester_io *io)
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
+static bool hook_adv_changed(const void *msg, uint16_t len, void *user_data)
+{
+	adv_disabled = true;
+
+	return true;
+}
+
+static bool hook_drop_cmd(const void *msg, uint16_t len, void *user_data)
+{
+	return false;
+}
+
+static bool big_terminated;
+static bool adv_before_big;
+
+static bool hook_term_big(const void *msg, uint16_t len, void *user_data)
+{
+	big_terminated = true;
+
+	return true;
+}
+
+/* The periodic advertising of a BIG is disabled, and its set removed, after
+ * the BIG is terminated.
+ */
+static bool hook_pa_disable(const void *msg, uint16_t len, void *user_data)
+{
+	const uint8_t *enable = msg;
+
+	if (len && !enable[0] && !big_terminated)
+		adv_before_big = true;
+
+	return true;
+}
+
+static bool hook_clear_adv_sets(const void *msg, uint16_t len,
+							void *user_data)
+{
+	if (!big_terminated)
+		adv_before_big = true;
+
+	return true;
+}
+
+static void power_off_callback(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	tester_print("Set Powered off: %s (0x%02x)", mgmt_errstr(status),
+								status);
+
+	if (status != MGMT_STATUS_SUCCESS) {
+		tester_test_failed();
+		return;
+	}
+
+	if (!big_terminated) {
+		tester_warn("BIG not terminated");
+		tester_test_failed();
+		return;
+	}
+
+	if (adv_before_big) {
+		tester_warn("Periodic advertising ended before its BIG");
+		tester_test_failed();
+		return;
+	}
+
+	tester_test_passed();
+}
+
+static void power_off(struct test_data *data)
+{
+	unsigned char param[] = { 0x00 };
+
+	big_terminated = false;
+	adv_before_big = false;
+
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+				BT_HCI_CMD_LE_TERM_BIG, hook_term_big, NULL);
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+				BT_HCI_CMD_LE_SET_PA_ENABLE, hook_pa_disable,
+				NULL);
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+				BT_HCI_CMD_LE_CLEAR_ADV_SETS,
+				hook_clear_adv_sets, NULL);
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_POWERED, data->mgmt_index,
+				sizeof(param), param, power_off_callback,
+				NULL, NULL);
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
@@ -3816,6 +4100,57 @@ static bool iso_pollout(struct tester_io *io, uint32_t cond,
 	if (isodata->bcast) {
 		if (isodata->past)
 			return false;
+
+		if (isodata->power_off) {
+			if (!data->io_queue)
+				data->io_queue = queue_new();
+
+			queue_push_tail(data->io_queue, tester_io_ref(io));
+
+			power_off(data);
+			return false;
+		}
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
@@ -4974,6 +5309,155 @@ static void test_bcast(const void *test_data)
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
+	if (adv_disabled) {
+		tester_warn("Advertising set of the train changed for the BIG");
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
+	/* The refused BIG leaves the advertising set of the train alone */
+	adv_disabled = false;
+
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+				BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE,
+				hook_adv_disable, NULL);
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+				BT_HCI_CMD_LE_SET_PA_ENABLE,
+				hook_adv_disable, NULL);
+	hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_CMD,
+				BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS,
+				hook_adv_changed, NULL);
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
@@ -5705,6 +6189,40 @@ int main(int argc, char *argv[])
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
+	test_iso("ISO Broadcaster SID auto on a MGMT train - Refused",
+						&bcast_1_1_16_2_1_send_sid,
+						setup_powered,
+						test_bcast_mgmt_train);
+	test_iso("ISO Broadcaster BIS 0x00 on a 1-set MGMT train - Refused",
+						&bcast_1_0_16_2_1_send_1_set,
+						setup_powered,
+						test_bcast_mgmt_train);
+	test_iso("ISO Broadcaster Power Off - BIG terminated first",
+						&bcast_1_1_16_2_1_power_off,
+						setup_powered,
+						test_bcast);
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

