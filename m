Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528845;
	b=2RLG8l9XUjORwfiD1nz0mZ0U2Zs1DOdh6H9g4fknKvd0+CmwsrMyIhOVw87UGyOObTva
	 V5NbAN/aFfreoWxZhjwz5b5hhAdVRm/l2qxxQy8jRqxfnrJF4wWh7pyK46qdOCYOqjPrO
	 Cc7n3amLEILwrdgDjwA0zPNWxmVZtLu8uQmiF5eCCtLwRmZY4mSGLo3ACL/sUi+1yvu6/
	 xMbEGulVbDPzfPQxInug5T5RuIDJqqhppXlE0D1HAUSIAPAQhGxJoPk3pdQ0LdXKQMq2e
	 IB74hW9Nb2zhH28O77haxc7en3hAF4EEKlUUOJZKJ1gt01WDp2PJBn/829mjIIcNmLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea9Ayqy/CRNO2rnpzZRkTQ8bRnXAePeh5Z/a9PH8rKs=;
	b=IR+Mweuss2AJxBFxStRlr8bcYf7pFw9fr/pbGVygDlCw6VeyJyvOCdUmV+z2wKBIMjj+
	 pOgQ7yJydpiizz2mxskqno7vFwTZLQwBGgMQAz/jMDlJc3tmTbINp9Rah7b+p19i/xGCa
	 4wjteN/nQeltGoGH3OX1UCP24bb2FxrbzhL9EN4xgVLViJc9vPQRDR6E5qXz+pTy+7tqf
	 qHbgSQI3GeLqKvRRFTwjan8kpJpQtfDtI3hi/ZaytRsJ8K2deohcJ086y24UfrZQi3sr7
	 Yj9UMN5py7foWnSJ17BGfat4sBRDP9RTn5vHJhxwQSVOCUzy/Mf0hU7QuY8oe7hKT6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvJgMQCK;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2D5606A69F
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 17:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D2D5606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nvJgMQCK
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1c957fc1eso24712e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 09:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528840; x=1798133640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea9Ayqy/CRNO2rnpzZRkTQ8bRnXAePeh5Z/a9PH8rKs=;
        b=nvJgMQCK25nej6QrWp5r0W6r1cTnbb3btqU86oqEKVysIR0aqIVos50AtOQX/RwC5F
         OKqrgqg1lftScSu727NW89HTwVG5bntjHAp5ZbTakYOAe3A1l0Gn8taJguKcjjStl77U
         ZZbquiPoKhaptfid+OWbuYSEiyw20C7z8wyNvqjVtFF7BqHA4nbhXlE1Jm91z2FkNPFQ
         V7tjyC8U6gysK1gIrPivX3oZC12f7uwYDxpLkm916fThAG7bAuc5qqbHEbuByL48B3Ez
         LAk5saI0SsOythDJipGMJWb/4JGP88Lt7b+fRZaOfzleP5gg2DJYAPLvkeQLhCx5o+Jw
         Q5iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528840; x=1798133640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea9Ayqy/CRNO2rnpzZRkTQ8bRnXAePeh5Z/a9PH8rKs=;
        b=Mwh7j6x8ColOoDE/aNKGnNRmf2shbhZRbW59NlU0zCFY3sMbekUe7G9SKN74FHyC9/
         6CMTCmUzesmXMdnQ3OsPFcS2AX+aLRkmbOaHkuNU0ZI87Ugejkiy8SavMXP0Xm6/wAJM
         vqZ01j9HJI5xBZo/RihDjj7dg2eaqnyfl7w+kYTT3cdYCu7lckEH3otmOqz246wuDKX3
         lPqpvUoecZaa6kZgoVmziRbnjz9ySvrYO5+YTRfx0Y1WF9oHqqTa5i4cunIonsR+0PA2
         CQRpYjsMC2HbwMg7VmgvYE4qrlLmFxkXM1P/JMNBTPaRPhd/s+2TXeSEJ/oBJG2If9XX
         +ssA==
X-Gm-Message-State: AB4q+uFJQtcmCH8F+t8Bh7e6CV+eRaH+ATkoAuAl8et7mNLp/UgnrNh0
	I8NItgyTF8SUfH7GET2+6CgA+4PcnNf/nHDR8NsRbpmj/P+NOOM9tCj1ThezFb9pS1g=
X-Gm-Gg: AZFdTZd+eHD+8bTyuZ69SlQupT7tf8OlKM2+7oCB5h56sp9DXkSJwZ7a68jRorlazYA
	5cE1KlKZmCkNNT8/XQnI7HAU/flk2FPuJ9t1UhhE9T05tqoJSKugOYo/+IdVxnSphMcEkC/Bpuu
	RQ0Uau8opqI7bBRQO5Sa2we9AFx7/SFrmCc4plESo6F0ftbYyH/frkybzBpGt3gJEJr22boQdSR
	xvjYQ1qTe12R+Gs9WRkGFrYUcxBiLNub/oWVG6qMS7jCW9SjT8wVqHQOSuECAv2NsQKlNXdj/nJ
	WYsl4cL8CD9vxPhFpPNuVhCk6JSAeMonBMVRezBRJLBDuF0MAYcC60QlxRmGNSWT3uIQ0Lwm3qn
	Kcg2iN2xNrjGs1s7xmtMVm+QBlpbk2xlxglRwux3uKWqKSvIHivISuS0u5WxEmbWgE48sRKXBFu
	qCAq2/l9kucOTVhR3ZJm8/bfcoYsyDEgo+6RkveWpqUPzy3eroMBvtJLwjq1q/K/xYpxvZ3C6IA
	Ze9dqHs/jGQe094VIAhVZmNamQe6KBplvp8bQ6HMF/otd2zNRm5+1xeR6b00MBTGkHXQI2pbeXS
	zo9gVKNZ6oZjFNaA08FQXJoq9qWn5NTUCGRB3rMIIe6+BJBM9y4B+aSD0HZBSD8hufOeweYTB96
	dc1kK7MNE0FdsGb0cyFUqbV59P74F9+EljVQ90Z8/L2pjKs43M3/I0jypEDZ7SnF75L3CGMzpjz
	Yx
X-Received: by 2002:a05:6122:32c4:b0:5f0:40d0:a3ef with SMTP id 71dfb90a1353d-5f1bfb31ee1mr1419639e0c.8.1797528839921;
        Thu, 17 Dec 2026 09:33:59 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1c13f8aa5sm551557e0c.4.2026.12.17.09.33.59
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:33:59 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 4/6] mgmt-tester: Check RPA updates on discoverable timeout
Date: Thu, 17 Dec 2026 12:33:45 -0500
Message-ID: <20261217173347.918467-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217173347.918467-1-luiz.dentz@gmail.com>
References: <20261217173347.918467-1-luiz.dentz@gmail.com>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Start with a cached RPA and switch to a static or public identity
address. Require private advertising to restart on timeout and the
random address for extended set zero to match LE Set Random Address.

Expire discoverability during active discovery as well. Check that
resuming advertising restores both sets on a two-set controller and
enables the shared handle only once on a single-set controller.

Assisted-by: OpenCode:gpt-6.3-astra
---
 tools/mgmt-tester.c | 256 +++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 252 insertions(+), 4 deletions(-)

diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index b25037a4aba1..78164d511677 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -83,6 +83,8 @@ struct test_data {
 	bool suspended;
 	uint16_t suspended_cmd;
 	bool adv_rpa;
+	uint8_t random_addr[6];
+	bool instance_enabled;
 	bool discov_expired;
 	bool advertising;
 	bool discoverable;
@@ -7866,7 +7868,7 @@ proceed:
 			0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08,
 			0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08 };
 		unsigned char set_exp_feat_param[17] = { 0x00 };
-		unsigned char *param = simple_param;
+		const void *param = simple_param;
 		size_t param_size = sizeof(simple_param);
 		mgmt_request_func_t func = NULL;
 
@@ -7892,11 +7894,15 @@ proceed:
 			param = privacy_param;
 		}
 
-		if (*cmd == MGMT_OP_START_DISCOVERY) {
-			if (test->setup_discovery_param)
-				memcpy(param, test->setup_discovery_param, 1);
+		if (*cmd == MGMT_OP_SET_STATIC_ADDRESS) {
+			param = set_static_addr_valid_param;
+			param_size = sizeof(set_static_addr_valid_param);
 		}
 
+		if (*cmd == MGMT_OP_START_DISCOVERY &&
+						test->setup_discovery_param)
+			param = test->setup_discovery_param;
+
 		if (*cmd == MGMT_OP_SET_EXP_FEATURE) {
 			if (test->setup_exp_feat_param) {
 				memcpy(set_exp_feat_param,
@@ -14559,6 +14565,235 @@ static void test_suspend_discov_timeout(const void *test_data)
 								data, NULL);
 }
 
+static const uint16_t settings_static_privacy[] = {
+	MGMT_OP_SET_STATIC_ADDRESS, MGMT_OP_SET_PRIVACY, MGMT_OP_SET_BONDABLE,
+	MGMT_OP_SET_CONNECTABLE, MGMT_OP_SET_POWERED, 0
+};
+
+static const struct generic_data discov_static = {
+	.setup_bdaddr = BDADDR_ANY,
+	.setup_settings = settings_static_privacy,
+	.setup_limited_privacy = true,
+	.setup_send_opcode = MGMT_OP_SET_ADVERTISING,
+	.setup_send_param = set_adv_on_param,
+	.setup_send_len = sizeof(set_adv_on_param),
+};
+
+static const struct generic_data discov_refresh = {
+	.setup_settings = settings_limited_privacy,
+	.setup_limited_privacy = true,
+	.setup_send_opcode = MGMT_OP_SET_ADVERTISING,
+	.setup_send_param = set_adv_on_param,
+	.setup_send_len = sizeof(set_adv_on_param),
+};
+
+static const struct generic_data discov_shared = {
+	.setup_settings = settings_limited_privacy,
+	.setup_limited_privacy = true,
+	.setup_adv_sets = 1,
+	.setup_send_opcode = MGMT_OP_ADD_ADVERTISING,
+	.setup_send_param = add_advertising_param_uuid,
+	.setup_send_len = sizeof(add_advertising_param_uuid),
+};
+
+static const struct generic_data discov_multi = {
+	.setup_settings = settings_limited_privacy,
+	.setup_limited_privacy = true,
+	.setup_adv_sets = 2,
+	.setup_send_opcode = MGMT_OP_ADD_ADVERTISING,
+	.setup_send_param = add_advertising_param_uuid,
+	.setup_send_len = sizeof(add_advertising_param_uuid),
+};
+
+static void discov_refresh_cmd(uint16_t opcode, const void *param,
+					uint8_t length, void *user_data)
+{
+	struct test_data *data = user_data;
+	const struct bt_hci_cmd_le_set_ext_adv_params *ext = param;
+	const struct bt_hci_cmd_le_set_adv_parameters *params = param;
+	const struct bt_hci_cmd_le_set_adv_set_rand_addr *addr = param;
+	const struct bt_hci_cmd_le_set_ext_adv_enable *enable = param;
+	const struct bt_hci_cmd_ext_adv_set *set;
+	const struct bt_hci_cmd_le_set_adv_enable *legacy = param;
+	const struct generic_data *test = data->test_data;
+
+	switch (opcode) {
+	case BT_HCI_CMD_LE_SET_RANDOM_ADDRESS:
+		if (length != sizeof(data->random_addr))
+			return;
+
+		memcpy(data->random_addr, param, sizeof(data->random_addr));
+		return;
+	case BT_HCI_CMD_LE_SET_ADV_SET_RAND_ADDR:
+		if (length == sizeof(*addr) && !addr->handle)
+			data->adv_rpa = !memcmp(addr->bdaddr, data->random_addr,
+							sizeof(addr->bdaddr));
+
+		return;
+	case BT_HCI_CMD_LE_SET_ADV_PARAMETERS:
+		if (length == sizeof(*params))
+			data->own_addr_type = params->own_addr_type;
+
+		return;
+	case BT_HCI_CMD_LE_SET_EXT_ADV_PARAMS:
+		if (length == sizeof(*ext) && !ext->handle)
+			data->own_addr_type = ext->own_addr_type;
+
+		return;
+	case BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE:
+		if (length < sizeof(*enable) + sizeof(*set) || !enable->enable)
+			return;
+
+		set = (const void *) (enable + 1);
+		if (set->handle) {
+			data->instance_enabled = set->handle == 1;
+			return;
+		}
+
+		break;
+	case BT_HCI_CMD_LE_SET_ADV_ENABLE:
+		if (length != sizeof(*legacy) || !legacy->enable)
+			return;
+
+		break;
+	default:
+		return;
+	}
+
+	/* Random address, with or without controller address resolution. */
+	if ((data->own_addr_type != 0x01 && data->own_addr_type != 0x03) ||
+			(data->random_addr[5] & 0xc0) != 0x40 ||
+			(opcode == BT_HCI_CMD_LE_SET_EXT_ADV_ENABLE &&
+							!data->adv_rpa)) {
+		tester_warn("Missing or mismatched advertising RPA");
+		tester_test_failed();
+		return;
+	}
+
+	if (data->advertising) {
+		tester_warn("Global advertising enabled twice");
+		tester_test_failed();
+		return;
+	}
+
+	data->advertising = true;
+
+	if (!test->setup_adv_sets)
+		test_condition_complete(data);
+}
+
+static void discov_stopped(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+	const struct generic_data *test = data->test_data;
+
+	if (status || !data->advertising ||
+			data->instance_enabled != (test->setup_adv_sets > 1)) {
+		tester_warn("Advertising sets not restored");
+		tester_test_failed();
+		return;
+	}
+
+	tester_test_passed();
+}
+
+static void discov_refresh_expired(uint16_t index, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+	const struct generic_data *test = data->test_data;
+
+	if (length != sizeof(uint32_t) ||
+				(get_le32(param) & MGMT_SETTING_DISCOVERABLE))
+		return;
+
+	mgmt_unregister(data->mgmt, data->mgmt_settings_id);
+
+	if (!test->setup_adv_sets) {
+		test_condition_complete(data);
+		return;
+	}
+
+	mgmt_send(data->mgmt, MGMT_OP_STOP_DISCOVERY, index,
+				sizeof(start_discovery_le_param),
+				start_discovery_le_param, discov_stopped,
+				data, NULL);
+}
+
+static void discov_refresh_ready(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+
+	if (status) {
+		tester_warn("Setup failed: %s", mgmt_errstr(status));
+		tester_test_failed();
+		return;
+	}
+
+	/* Ignore address writes made when starting active discovery. */
+	hciemu_add_central_post_command_hook(data->hciemu, discov_refresh_cmd,
+									data);
+	data->mgmt_settings_id = mgmt_register(data->mgmt, MGMT_EV_NEW_SETTINGS,
+					data->mgmt_index,
+					discov_refresh_expired, data, NULL);
+}
+
+static void discov_start_scan(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+
+	if (status) {
+		tester_warn("Set Advertising failed: %s", mgmt_errstr(status));
+		tester_test_failed();
+		return;
+	}
+
+	/* Keep advertising paused until the discoverable timeout expires. */
+	mgmt_send(data->mgmt, MGMT_OP_START_DISCOVERY, data->mgmt_index,
+				sizeof(start_discovery_le_param),
+				start_discovery_le_param, discov_refresh_ready,
+				data, NULL);
+}
+
+static void discov_refresh_enabled(uint8_t status, uint16_t length,
+					const void *param, void *user_data)
+{
+	struct test_data *data = user_data;
+	const struct generic_data *test = data->test_data;
+
+	if (status || length != sizeof(uint32_t) ||
+			!(get_le32(param) & MGMT_SETTING_DISCOVERABLE)) {
+		tester_warn("Failed to enable discoverability");
+		tester_test_failed();
+		return;
+	}
+
+	if (test->setup_adv_sets) {
+		mgmt_send(data->mgmt, MGMT_OP_SET_ADVERTISING, data->mgmt_index,
+				sizeof(set_adv_on_param), set_adv_on_param,
+				discov_start_scan, data, NULL);
+		return;
+	}
+
+	/* Require both New Settings and an advertising restart with an RPA. */
+	test_add_condition(data);
+	test_add_condition(data);
+	discov_refresh_ready(status, length, param, data);
+}
+
+static void test_discov_refresh(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	mgmt_send(data->mgmt, MGMT_OP_SET_DISCOVERABLE, data->mgmt_index,
+				sizeof(set_discoverable_timeout_1_param),
+				set_discoverable_timeout_1_param,
+				discov_refresh_enabled, data, NULL);
+}
+
 #define MAX_COREDUMP_BUF_LEN	512
 
 static const struct devcoredump_test_data data_complete_dump = {
@@ -16767,6 +17002,19 @@ int main(int argc, char *argv[])
 				&discov_keep_timeout, setup_command_generic,
 				test_discov_rejected, 4);
 
+	test_le_full("Set discoverable - Refresh legacy RPA on timeout",
+				&discov_static, setup_command_generic,
+				test_discov_refresh, 5);
+	test_bredrle50_full("Set discoverable - Refresh ext RPA on timeout",
+				&discov_refresh, setup_command_generic,
+				test_discov_refresh, 5);
+	test_bredrle50_full("Set discoverable - Refresh RPA with shared handle",
+				&discov_shared, setup_command_generic,
+				test_discov_refresh, 5);
+	test_bredrle50_full("Set discoverable - Refresh RPA with two sets",
+				&discov_multi, setup_command_generic,
+				test_discov_refresh, 5);
+
 	test_bredrle50_full("Resume - Expire discoverable timeout on suspend",
 				&suspend_discov_timeout, NULL,
 				test_suspend_discov_timeout, 7);
-- 
2.56.1

