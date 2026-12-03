Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331337;
	b=BP1If0ZQW8sIbLmJh2nJ0Z4utENPqgYWFScdWhiA1knn7/ePKRIPXzU1DUcRbdOo4B88
	 LOAlsXurQClsYXWRLDWIra9/7w6W7z1Vhgq3sapZ6rIROOmVbdQ0gaIwaQVy5+v9wWQy3
	 mRkZBbQAWFy9CmNTs1lWTikyPRBCw6TKMt/mvFwjkbOIb+QhTcyqfJKlIymuynRMyNX/s
	 9Z4glhKrEIT90wCxSbR4eCjhzg3QP2OAWYN6pdQagCxxTHJm/bwIsANnRpsB+MVIolRGu
	 N4cU30kkY6t2Jd8Bh+zPsUaFmQ+B98Q2rBHrVA/e1/dwYeNDFKZZm053q+WdSfvyYXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Nd1dY/03uNMJlN23jOkPgGlO8jM/X0v6P5gdRM+SEWg=;
	b=Pw/F7V/Vn/LKgfoABQKwtwZbsnI3gPmQNiZsCc+dZrXcnH+GzfMQZpYaYdKcwROV6ANs
	 Jb4YrrDSRGd+44J69RqPprEzLa0pDGgvo8KULzRdr5nVbhM1T25XYFszn34hurwYbjiLl
	 2cCzKyGcd5n3icMptiH2pULjoeF+5M3czeOb9Uxd7v9GgjGe277660Yuuo49kyRtHMURa
	 n1+wCwbpXm3AjselKboI5WzOd1bXjqDnjboAjuBS5sduKMQSNj2pf88Ve4vY4yw3YzceM
	 2I0bJwhFWB9OFxeMw2MeZPxIqZCSFu9Y+2bm1j8uBkqDRq+B2pCmEJt2dO3ynoRBVZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rz8anwYd;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1297606A686
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 20:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1297606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rz8anwYd
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7a6e560f580so221652137.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 12:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796331335; x=1796936135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nd1dY/03uNMJlN23jOkPgGlO8jM/X0v6P5gdRM+SEWg=;
        b=rz8anwYdPBoXuwp6Or2H6VFs+7wSbEtl/Jli4jx/tQjpWn25skxx6BWATz5qS2Uypb
         8ZzMFqH7stM7hIvUk1kaTyjoMsyxPNZz4O5M8Qz+FsuN9un37+yuNFEaXrKAQQoDXMHB
         L09dXGBbzb7ZQhzQf2SOozn+NjFIOZcNrPi2RcpN8uLb3U4bYEwmuDMNYBT/vmXFB9+u
         PgxkcqiVG9ZoRLPbCm6GFAePFmM5s1en7UjmuR2FLrlaz6tu9VoCkk6yIZE9cUE7KKs7
         wkJDWfn7OmwJxF5tpGfvtzCXVaRIpqIIfbcsFvJw0LpK+tL4b1ITtc/55zkoq6vTSf+3
         M0NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796331335; x=1796936135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nd1dY/03uNMJlN23jOkPgGlO8jM/X0v6P5gdRM+SEWg=;
        b=ofBMr7AvdgqJeC/9vfAGkpazZRa2PB+7tbBbxMOiSQj4tYVpMRoxQxbP94BSuniqpG
         vzqBS6PzmM3io3YmK8ajV1vOAUHTqneOULJWjPGlAUY0wQ9NMUa7CkdZdYJWQFc5V4ew
         igI/vPEpm4EgxFHW2f00uuERk5fvIX95LZcx9UR88ovemM1tZJhCkMJK00g/iFJTBUYJ
         OnJP8+IdiQl9PYaaZZtobXzE0O92X/4l3XFBOxwTB9J9eE9R2Lfo4EjSxUBG9rbLwvtG
         wGlhJ+UYqmFlZVBtC0IHJaclkeCrYthNQoHhL0vxpN0YvEhh2gRDzeFgpuQLfCMEN7wa
         is1Q==
X-Gm-Message-State: APuU4Z+dGomU83CKPLecMANYZOGp0MS9OdcO1lc2qDwVYdezQo/V4ekx
	dEi1A2hCvPzoPaKPEvEYjDuc9VsFGgrbHsr/uInRbKHwzTmnYJtuZMrd4jGoS7S9
X-Gm-Gg: AZFdTZeYjrasQCKa+qeiIKvVoAcxdAMtlmMX/UX2aJtymEzx2ogEnBJb10LshzLeeq6
	v4scxtPTf81Hsz9x/zPQVbvWc4e8HoKzUC6IcKcbyR1y7Ym+t1DBqRhYiRaEnbSeCptMKhlpUns
	sSAqHqmxHVY5H3v1XZExAckckwabye3idz2e2b1aqDLKu6S1FbhWEuB96UlxZKanXu/C5hsk89v
	X+uO19cjTTtnfiLhZhGm5DZRWJCkTsOlCjQWtt0B6H25AwAP9S/8dNA6tgW+hA4ohZTQ0u3wtTN
	FrWyCyN+PGVY923y86EiwMSPBhSpEXb/nSEBl/S3ibR4z7AkxGnBFOrxXf+gfmJjTfD4ZMA/V1n
	85p9HKHDJpCIoSMOERG+3vGoqtoqSZBpCPhyDYKe5pe3YAKQiQCufPwI2xJQRhxX4Rrhk/7dTPi
	qSV2LyjpUTgIb5vjapTHqypfziV3C2/mFDXqZeasmuITWB0xKj7+fAa4uiNV3xygHod9bItgNsP
	oNtIttNu9K7M0wFTdZWQzdMPQw0DaTzs2l4MqQVNR5M2lBdoYaLfmJ7uaTTmpMx2Bxau/r46FTt
	Qt2yDuoP1HKNkngCOH52i73YZaTSUQz6jofw9/0DwGbm9KXZHdOpCFEzIl58KoejiBlBlCqGaV8
	KAI4Ju92Wxsg78+UIoeiZjcwLqqRS8uRjHqqs0gVjoNWFr474kQoPxRE=
X-Received: by 2002:a05:6102:f0a:b0:7d0:3eca:a872 with SMTP id ada2fe7eead31-7d7395725f1mr31718504137.27.1796331334698;
        Thu, 03 Dec 2026 12:55:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96e9d30sm49703137.6.2026.12.03.12.55.33
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:55:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1] mgmt-tester: Add test for Device Connected with missing remote features
Date: Thu,  3 Dec 2026 15:55:25 -0500
Message-ID: <20261203205525.950813-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add "Pairing Acceptor - SSP Device Connected" which has the remote
initiate the connection and pairing while dropping the Read Remote
Supported Features Complete event, so encryption completes first, and
checks that MGMT_EV_DEVICE_CONNECTED is still emitted.

Link: https://github.com/bluez/bluez/issues/2485
Assisted-by: OpenCode:claude-opus-5.5
---
 tools/mgmt-tester.c | 68 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/mgmt-tester.c b/tools/mgmt-tester.c
index 18dbd3f89096..acf40b8a2aad 100644
--- a/tools/mgmt-tester.c
+++ b/tools/mgmt-tester.c
@@ -4137,6 +4137,43 @@ static const struct generic_data pairing_acceptor_ssp_sec_level_changed = {
 	.just_works = true,
 };
 
+static bool verify_device_connected(const void *param, uint16_t length)
+{
+	struct test_data *data = tester_get_data();
+	const struct mgmt_ev_device_connected *ev = param;
+	const uint8_t *bdaddr;
+
+	if (length < sizeof(*ev)) {
+		tester_warn("Invalid length %u < %zu", length, sizeof(*ev));
+		return false;
+	}
+
+	bdaddr = hciemu_get_client_bdaddr(data->hciemu);
+	if (memcmp(&ev->addr.bdaddr, bdaddr, 6)) {
+		tester_warn("Unexpected address");
+		return false;
+	}
+
+	if (ev->addr.type != BDADDR_BREDR) {
+		tester_warn("Unexpected address type %u", ev->addr.type);
+		return false;
+	}
+
+	return true;
+}
+
+static const struct generic_data pairing_acceptor_ssp_dev_connected = {
+	.setup_settings = settings_powered_connectable_bondable_ssp,
+	.client_enable_ssp = true,
+	.expect_alt_ev = MGMT_EV_DEVICE_CONNECTED,
+	.verify_alt_ev_func = verify_device_connected,
+	.expect_hci_command = BT_HCI_CMD_USER_CONFIRM_REQUEST_REPLY,
+	.expect_hci_func = client_bdaddr_param_func,
+	.io_cap = 0x03, /* NoInputNoOutput */
+	.client_io_cap = 0x03, /* NoInputNoOutput */
+	.just_works = true,
+};
+
 static const struct generic_data pairing_acceptor_ssp_2 = {
 	.setup_settings = settings_powered_connectable_bondable_ssp,
 	.client_enable_ssp = true,
@@ -13241,6 +13278,33 @@ static void test_pairing_acceptor(const void *test_data)
 	bthost_hci_connect(bthost, central_bdaddr, addr_type);
 }
 
+static bool hook_drop_remote_features(const void *data, uint16_t len,
+							void *user_data)
+{
+	tester_print("Dropping Read Remote Supported Features Complete");
+
+	return false;
+}
+
+/* Simulate a remote initiated connection where encryption completes before
+ * Read Remote Supported Features Complete, by never delivering the latter,
+ * and check that MGMT_EV_DEVICE_CONNECTED is still emitted.
+ */
+static void test_pairing_acceptor_no_features(const void *test_data)
+{
+	struct test_data *data = tester_get_data();
+
+	if (hciemu_add_hook(data->hciemu, HCIEMU_HOOK_PRE_EVT,
+				BT_HCI_CMD_READ_REMOTE_FEATURES,
+				hook_drop_remote_features, data) < 0) {
+		tester_warn("Unable to add emulator hook");
+		tester_test_failed();
+		return;
+	}
+
+	test_pairing_acceptor(test_data);
+}
+
 
 static void check_le_ext_adv_discovery(void *user_data)
 {
@@ -15239,6 +15303,10 @@ int main(int argc, char *argv[])
 	test_bredrle("Pairing Acceptor - SSP Security Level Changed",
 				&pairing_acceptor_ssp_sec_level_changed,
 				setup_pairing_acceptor, test_pairing_acceptor);
+	test_bredrle("Pairing Acceptor - SSP Device Connected",
+				&pairing_acceptor_ssp_dev_connected,
+				setup_pairing_acceptor,
+				test_pairing_acceptor_no_features);
 	test_bredrle("Pairing Acceptor - SSP 2",
 				&pairing_acceptor_ssp_2, setup_pairing_acceptor,
 				test_pairing_acceptor);
-- 
2.56.1

