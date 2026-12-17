Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524344;
	b=N9kj3Mjg1i6SkyEa6F7wsFaOUittqQi2wS2A56ZReALLFXIkdS/6t2xNHl5bxhnrfeIR
	 20BjE2/VOteQwaPCqPCEa+tCk7+hpoDOz9rfLr2X5/mAbbbE2+qy6E5TM48StRATdVpEc
	 hWz++fYKsgeKWV0OrB+UT/QA9NR9+71pSMNAMwnXE6jDZG+y8K1f5r8R4jfvkpVmlgts7
	 cmWo3USazBUt5p7KQly9AAQWXn9jqjreZ6H49MumuJXjP3dKZ0rouAxUeVJYBCN7/4Tan
	 8DXc4fXNlEx3QmbInssWoMnVJrFwAUlqOf4UuHs//DARZD9EeuDS4P3+vrEF9GFgV7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ea9Ayqy/CRNO2rnpzZRkTQ8bRnXAePeh5Z/a9PH8rKs=;
	b=XvvpoZ5NGGDFmGxZ3J7h/Bu9nLkJq5phK6HDqgA7GYfHb/8522z6ys3UeByFqz6yADHI
	 u/6/GEruBeujakgmWo8FXELNBezN/JWwiGUxyvHo4CJM0ehdAsXKrQw80VACRrcxWP5MC
	 tyxCJI1KvroehyZtDcD9kpDkVhS7CUg6rwdZd92YmN+ZSk0KwLwxKbvtEyGy+xre0SJka
	 E9AFtvu0HEMByJFPNheecSKZDhSN9E5IHx4r7d3bvwqKt4ekIFfuSIhlWfnvPyGcoot1p
	 JR303jwmdwr3gzo3yU4lD2upsLflxu59sVY4fb0sbQ4fPqSWwly3OAXe+Z38aQov/iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWSWEFJs;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D552F606A332
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 16:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D552F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YWSWEFJs
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-990703f817fso446008241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 08:19:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524343; x=1798129143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ea9Ayqy/CRNO2rnpzZRkTQ8bRnXAePeh5Z/a9PH8rKs=;
        b=YWSWEFJsh1RbE1zNVxfGVusTxTfYb8akYMDKwf8OUdvp3KRBVTn3wUiwKi2144TPRm
         zc2+lAKdWsoSn0nH3zMnT6XG9OPXha510fX1F9GAr09G/hlgTtF+0VHuI/9sMnUOhRsJ
         HD46Fp5PezTxgFVt9rpt44oATwEkiZNJfaixVxx1Qf26imHIr2PCzwbUA1jkxvM7SVSG
         PjHIGUOr/wgLaEDYqXyR2Xj8LaHyA0KaJuQLmr5kUUm7ZEPP4Bj9w9McMTLPR5KkUSKj
         qTiSLErchG8/LXFpCEzC29h17JKl6jevmpJA4S4Jg1XRqvP5tPUEM4O4VMm9To4VnvIy
         XOIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524343; x=1798129143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ea9Ayqy/CRNO2rnpzZRkTQ8bRnXAePeh5Z/a9PH8rKs=;
        b=R4IBFlndu7cqWy0Kz3hdGZZpAN9yiOJVZ2VYV0mbzk53Wdop8hBh8twXSmyM35ZAKL
         bI2LGBFOfGzEXYj2v1yPVNDGaOy5Q7E2aEikH5DYDCZ5aSG7PISZHusKJ9TGBa0JbIIJ
         KUfs7+ot/duiO/CwEKOnoCu3pmfUhjdNvXXhj4BVqxPGsSjxwOprEokq5sWtDR/RXyzy
         B5UceXzprGPu6iaJ+z4FI248doYpAOSQuVdKy4OEjbtlg3118R9Iwl5uqxHFscoJNT7Y
         Bl4aeq9C7VI0IjTY3FePu8xx3xzmY5NeX3ABkz/wHa72YAqmc2uLHcV5F4ytZfgBgzYY
         EedA==
X-Gm-Message-State: AB4q+uHMOigyff+i2r218TvOUHgGENP7gTTnV5PCqgfZ/PP4ts56STY3
	5wGqQvm/Erqvs6h1l2Ge2XTuaPUeqFZrGM1N+HR+QjA0zwtT/nEq+Ez3trNHubnUqdE=
X-Gm-Gg: AZFdTZcDfse/zUfy4OoV2WJ9GJZWAsLSnQTv8/NUQCgYczq9CaAJjO7wVjIagML8Ehp
	OFYWQzlZpv63zmtzQFiyhGYzZ0w8sWsDhIiIb8r79tOGe/DYBxohuBKsFae/3NYlvTa9O5Wxbrr
	eN4ZDY/GNKgDYCyLMiMNtz5aUW2u0TVWOyUnqw4Ft9adsu2R2Iz6A5Kj3uLPv5isODBHY97tr3R
	6iqXeepFi5yk73FYpH3tIHOwMTira/xG1iR9bLT1Mrh8/Mg18K3xFR0OlA1KPMRtUe9874i0E5/
	CCZAR8QsvmQBHDDmu8V7fdDmhGAmBigZQpSLO76sKMuWktRugTOMIKXhzc6rBPLEMlzCRBb/npX
	WxkUqDrS888mruLJgLl/LT1ymmQG9Pa9zyd9LOWwsqoAXkP1J1kIfgcl8Cij3nZBvwJOa1Gt/H/
	4/F+0OnrFg9xVets+e17m/DJp/orQm+ToAsYyU42M2jAiWLSFV9mWRxdzQApUsyMrfOGvxR4QE5
	78dhlN4HMlQjznbK9wXtHCplM0HYX3qORhmZxcaXKI1JGCIVpiT73K82fOuFmLdAgelmxRlbXG9
	4mS3RoM1eHXP09tG8YvcwBeHZJbDgY1R+AwgOjNX8+7X6kk5dGTR1DM6XjGu/roo7HA8iWnAvnD
	fT6sX1YYdxuxQQIlW5ztffuuWhvG5cGjVTm7s6GZKA7NdtAXkBtFTkUHDkF92SPwCC4uM8lf28H
	kz
X-Received: by 2002:a05:6102:4412:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7dd6c329adamr1232469137.27.1797524342663;
        Thu, 17 Dec 2026 08:19:02 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc07ccfd2sm2829083137.7.2026.12.17.08.19.02
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:19:02 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 4/4] mgmt-tester: Check RPA updates on discoverable timeout
Date: Thu, 17 Dec 2026 11:18:49 -0500
Message-ID: <20261217161849.754040-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217161849.754040-1-luiz.dentz@gmail.com>
References: <20261217161849.754040-1-luiz.dentz@gmail.com>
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

