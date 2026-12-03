Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321695;
	b=0FL84vSWVu8docgeL/TtXWAlaocIT0Eldd1WvLMnPdwsT1AYkjiFsB8jgLxxiRVg4qcQ
	 JKXLRY/jlxfV0v8cu7zSlwV47CvFMm5x9+y0lmfjCmKbnLknwflU4uBlTewHe8pg9cViZ
	 LEHz1u+KH0rJHUYyxHZWE7hMfj0zRAwGW1u0hIRM9vMftm1yF5/yt6gf8uDzJ6guHbK4C
	 C2wvc5onIzJtlfZBoQe+4LFXP+LHYVmpV6J8X6YsBl5hFA3H8Ez2lBowXWdHcVsrb1SDz
	 ll0iz192IRyKLJNAyt7GWXYby0CuSoRiVcBJ0UCgD068wVY5rrz88EXZzsj7KPLMDdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yWa5Ns/Q9VIEquf8MXNtvK0wKTKf/ETQH0wgwI93tDU=;
	b=BiTvMa0isYeE6adwk9x71rqA7toT7G5UABBN3n+r7MPosoJKGmHe1IbP72Cv9gjUHcpD
	 eL6QhAf+3Xk4gsuo3coJDbXVmS8AqdfIRqnNmGDGVPo8xr1KUAEMuLcjMse/3Wt4LWznJ
	 2kgMYv2meCEO8ypBWWs8Iy6VzBcq/+KRD2r5PcfCFEzec9Pek4H7hBHowx3JUVrJLZ0Fn
	 iMA5aFepcv9aZ4W69CUlNXQPsB8RIHaneYR4b74umjWpvV8G/n5WzXu/z2A8NV3I6YjDz
	 YOMGpi1qoulQ32tPX4VHl7MpHo7u2m3sz09Z5EV/4GbqAy8NOJ+7a64iLE3a6kDgFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZo0vCK4;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E658606A687
	for <linux-bluetooth@vger.kernel.org>; Thu,  3 Dec 2026 18:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E658606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZo0vCK4
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f0111935d4so8196e0c.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 10:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796321694; x=1796926494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yWa5Ns/Q9VIEquf8MXNtvK0wKTKf/ETQH0wgwI93tDU=;
        b=MZo0vCK4FtSnKxryFjEVQi6gCd48xvXxFB1COG8iwvHK53nEJ2PHoiNPS4jnWKNY3X
         nr7ZKI00ZQP91OlXigZvEWTtD2eqJRGIYGoiyN9zDLxEVQ0FAZiBB6Ky1WJRE143pami
         JTQS0WHgGStZ4I5VCN30/i3N5fXMvVYhUgGsBuiqUwn2kRcv4SQubWBIZaNyp8e1HhED
         pMTQ6W0d0Mea1sb0pl8hAPBnd2SKIwkPCya3w07Zr+tgQV1OTKCwFeTL6xEArQ2tvu76
         PHP23cHD4NdLjX+x1zETRjl7ZdHzDsE1H0gLeIP3a88J6oLh0AkYMnHWucdiXVDUr8Bs
         d9yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796321694; x=1796926494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yWa5Ns/Q9VIEquf8MXNtvK0wKTKf/ETQH0wgwI93tDU=;
        b=luxcvFIsmggHNuuLMgSKoHOVCkoPjDmllyCIGyCmhWpDWYC6Ek6NJsaFa2mrgYj5JS
         n+a0CpupRmsj2LvTp1V4ZBJS6HU5l2MQ3ptg+EH7G8tAVemVoSdO3xEpFdziH0VmIWgv
         UDJBceKH2UpbvCraOzbQQPRSQL3ATanK+6lH/wWMN0dEX8y+7jkF4/qPr9oKN2QGKRPA
         zCS4NInNAuwCgawigUShrRBrb3dQM9xkZJvKQT91nqu2y5/YoWdimMUT+e9bvyjDeQwH
         2jDhfdbOW80gQchKm5H+GsKf1lKAr/K9pkJllqgyhud+gywsw1hKcPfCVqdoy0NJY1xd
         zENQ==
X-Gm-Message-State: APuU4Z9W8TqJVYuiU86+OhQ/rJ4c2xFfDo4OjQ2dRaGD8khmyqTuGoQZ
	SdHz6NzVF4N2IEkwsAdj6U+g4NMFvIYM9lLZZ0vQUKTuACFpKfq52BBFgQ1jpGod
X-Gm-Gg: AZFdTZf+MMw0VR1cYtrSvnC/QucBZuABxzpZnG8P7cxmDDtiqmvwFYLsc6tmd9Enhr8
	YHhl3ddNo3+pi7rQs8JjyRUk0R9rGYRGDAk+RPT9TQ5Ye1PIQP7/XhRfm7fU/0kQt0sp3BvgxZa
	+8j9OfsgrCaxsJeL1Isw0dy7zJQXfb/s+/T1advR8P5f9FuMZmFGZMNjw1MjNtJR6TFmWhYucBg
	EuvZb9O3kFSql5Iax+ar+/LFlbaVuf00UdC74dW9SawT4r+O4E1FvB+oj6N1Upj4NjkXRNd58J2
	8oGZMe+/Fjpc7EFk2b2b01E+ICONdhvqi2ufPdG6KG96fotWLEEmTEnPGjY31eZ3bSZEHGdYHsu
	LY5IRTAT+N5MdX1RagdJANAntHnqr4Hr230NaLkRYlEUnVPZ8GVcTkqeHSrn1DmpoUXNsswRbQO
	dZY2R/TI9Tp22dhP9ubnIx78dWr34UC6MQC1lhbxbYtjbJUJk+SBpkgEgbq3hUZ4U0BE0Mr9UjY
	AzR6zF01MboCE6vVlUHbEbJp9vfIPdI0topTDbBLPo5ymI5PM4SoxRaUKYGolNgAC2Wrnlwd7Hm
	94QZ85B5y7/1nQw5IUrnDEumS98XvVLzieAQyfem3MYALWlMAsFqWsXSj0TF9Hf68DMcdAm1/vK
	mYy1xF5RFC5pND12PDHvSKbxQz6xHfoRspGmsAXHdP+1W/1NBOwgA/hKP
X-Received: by 2002:a05:6122:3b84:b0:5ea:ea07:b119 with SMTP id 71dfb90a1353d-5ee8af7df7bmr33584499e0c.16.1796321694139;
        Thu, 03 Dec 2026 10:14:54 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b653081sm42438243e0c.16.2026.12.03.10.14.53
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 10:14:53 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 2/2] l2cap-tester: Add tests for changing LE security with SMP pending
Date: Thu,  3 Dec 2026 13:14:42 -0500
Message-ID: <20261203181442.774979-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203181442.774979-1-luiz.dentz@gmail.com>
References: <20261203181442.774979-1-luiz.dentz@gmail.com>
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

Add the following tests:

L2CAP LE Client Change Sec - Credits
L2CAP LE Client Change Sec - Data

Both raise the security level of a connected LE CoC while SMP is held,
the first sends credits from the peer and checks that they don't resume
the channel before the upgrade completes, the second sends data from the
peer and checks that it is not dropped while the upgrade is pending.

Assisted-by: OpenCode:claude-opus-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
---
 tools/l2cap-tester.c | 179 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 179 insertions(+)

diff --git a/tools/l2cap-tester.c b/tools/l2cap-tester.c
index ca868e9d72ec..bc80d90c8835 100644
--- a/tools/l2cap-tester.c
+++ b/tools/l2cap-tester.c
@@ -56,6 +56,7 @@ struct test_data {
 	int sk2;
 	int reencrypt_sk;
 	int opp_sk;
+	int sec_sk;
 	int listen_sk;
 	struct tester_io *defer_io;
 	bool opp_encrypted;
@@ -171,6 +172,11 @@ struct l2cap_data {
 
 	/* Change security level to this after connecting */
 	int change_sec_level;
+
+	/* Hold SMP while changing the security level so the peer can send
+	 * credits (write_data) or data (read_data) while it is pending.
+	 */
+	bool hold_smp;
 };
 
 static void print_debug(const char *str, void *user_data)
@@ -1040,6 +1046,26 @@ static const struct l2cap_data le_client_change_sec_success_test = {
 	.change_sec_level = BT_SECURITY_MEDIUM,
 };
 
+static const struct l2cap_data le_client_change_sec_credits_test = {
+	.client_psm = 0x0080,
+	.server_psm = 0x0080,
+	.sec_level  = BT_SECURITY_LOW,
+	.change_sec_level = BT_SECURITY_MEDIUM,
+	.hold_smp = true,
+	.write_data = l2_data,
+	.data_len = sizeof(l2_data),
+};
+
+static const struct l2cap_data le_client_change_sec_data_test = {
+	.client_psm = 0x0080,
+	.server_psm = 0x0080,
+	.sec_level  = BT_SECURITY_LOW,
+	.change_sec_level = BT_SECURITY_MEDIUM,
+	.hold_smp = true,
+	.read_data = l2_data,
+	.data_len = sizeof(l2_data),
+};
+
 static const uint8_t cmd_reject_rsp[] = { 0x01, 0x01, 0x02, 0x00, 0x00, 0x00 };
 
 static const struct l2cap_data le_client_connect_reject_test_1 = {
@@ -3168,6 +3194,145 @@ static void l2cap_write_data(struct test_data *data, struct tester_io *io,
 	}
 }
 
+static bool change_sec_held_done(void *user_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct l2cap_data *l2data = data->test_data;
+	struct bthost *bthost = hciemu_client_get_host(data->hciemu);
+	struct bt_security sec;
+	socklen_t len = sizeof(sec);
+	ssize_t ret;
+
+	memset(&sec, 0, sizeof(sec));
+	if (getsockopt(data->sec_sk, SOL_BLUETOOTH, BT_SECURITY, &sec,
+							&len) < 0) {
+		tester_warn("getsockopt(BT_SECURITY): %s (%d)",
+						strerror(errno), errno);
+		tester_test_failed();
+		return false;
+	}
+
+	if (sec.level != l2data->change_sec_level)
+		return true;
+
+	if (!l2data->write_data) {
+		tester_test_passed();
+		goto done;
+	}
+
+	/* The upgrade completed, the data shall now be sent */
+	ret = write(data->sec_sk, l2data->write_data, l2data->data_len);
+	if (ret < 0 && errno == EAGAIN)
+		return true;
+
+	if (ret != l2data->data_len) {
+		tester_warn("Unable to write: %s (%d)", strerror(errno),
+									errno);
+		tester_test_failed();
+		goto done;
+	}
+
+	data->step = 1;
+	bthost_add_cid_hook(bthost, data->handle, data->dcid,
+					bthost_received_data, NULL);
+
+	return false;
+
+done:
+	close(data->sec_sk);
+	data->sec_sk = -1;
+	return false;
+}
+
+static bool change_sec_held(void *user_data)
+{
+	struct test_data *data = tester_get_data();
+	const struct l2cap_data *l2data = data->test_data;
+	struct bthost *bthost = hciemu_client_get_host(data->hciemu);
+	uint8_t buf[64];
+	ssize_t ret;
+
+	if (l2data->write_data) {
+		/* The credits must not resume the channel before the upgrade
+		 * completes.
+		 */
+		ret = write(data->sec_sk, l2data->write_data,
+							l2data->data_len);
+		if (ret >= 0 || errno != EAGAIN) {
+			tester_warn("Channel resumed with security pending");
+			tester_test_failed();
+			return false;
+		}
+	}
+
+	if (l2data->read_data) {
+		/* Data received while the upgrade is pending must not be
+		 * dropped.
+		 */
+		ret = recv(data->sec_sk, buf, sizeof(buf), MSG_DONTWAIT);
+		if (ret != l2data->data_len ||
+				memcmp(buf, l2data->read_data, ret)) {
+			tester_warn("Data dropped with security pending");
+			tester_test_failed();
+			return false;
+		}
+	}
+
+	tester_print("Releasing SMP");
+
+	bthost_release_smp(bthost, data->handle);
+	timeout_add(50, change_sec_held_done, NULL, NULL);
+
+	return false;
+}
+
+static int change_sec_hold(struct test_data *data, int sk)
+{
+	const struct l2cap_data *l2data = data->test_data;
+	struct bthost *bthost = hciemu_client_get_host(data->hciemu);
+	struct bt_security sec;
+	int err;
+
+	/* The socket is closed once the connect callback returns */
+	data->sec_sk = dup(sk);
+	if (data->sec_sk < 0)
+		return -errno;
+
+	bthost_hold_smp(bthost, true);
+
+	memset(&sec, 0, sizeof(sec));
+	sec.level = l2data->change_sec_level;
+
+	tester_print("Changing security level to %d with SMP held", sec.level);
+
+	if (setsockopt(sk, SOL_BLUETOOTH, BT_SECURITY, &sec, sizeof(sec)) < 0) {
+		err = -errno;
+		tester_warn("Can't set security level: %s (%d)",
+						strerror(errno), errno);
+		return err;
+	}
+
+	if (l2data->write_data) {
+		if (write(sk, l2data->write_data, l2data->data_len) >= 0 ||
+							errno != EAGAIN) {
+			tester_warn("Channel not suspended with security "
+								"pending");
+			return -EINVAL;
+		}
+
+		bthost_send_le_credits(bthost, data->handle, data->dcid, 10);
+	}
+
+	if (l2data->read_data)
+		bthost_send_cid(bthost, data->handle, data->dcid,
+					l2data->read_data, l2data->data_len);
+
+	/* Give the kernel time to process what the peer sent */
+	timeout_add(200, change_sec_held, NULL, NULL);
+
+	return 0;
+}
+
 static bool l2cap_connect_cb(struct tester_io *io, uint32_t cond,
 							void *user_data)
 {
@@ -3197,6 +3362,12 @@ static bool l2cap_connect_cb(struct tester_io *io, uint32_t cond,
 		return false;
 	}
 
+	if (l2data->hold_smp) {
+		if (change_sec_hold(data, sk) < 0)
+			tester_test_failed();
+		return false;
+	}
+
 	err = check_phys_and_sec(data, sk);
 	if (err < 0) {
 		if (err == -EINPROGRESS) {
@@ -3437,6 +3608,8 @@ static void test_connect(const void *test_data)
 	struct tester_io *io;
 	int sk;
 
+	data->sec_sk = -1;
+
 	if (l2data->opp_encrypt) {
 		data->opp_sk = -1;
 		hciemu_add_hook(data->hciemu, HCIEMU_HOOK_POST_EVT,
@@ -5071,6 +5244,12 @@ int main(int argc, char *argv[])
 	test_l2cap_le("L2CAP LE Client Change Sec - Success",
 				&le_client_change_sec_success_test,
 				setup_powered_client, test_connect);
+	test_l2cap_le("L2CAP LE Client Change Sec - Credits",
+				&le_client_change_sec_credits_test,
+				setup_powered_client, test_connect);
+	test_l2cap_le("L2CAP LE Client Change Sec - Data",
+				&le_client_change_sec_data_test,
+				setup_powered_client, test_connect);
 	test_l2cap_le("L2CAP LE Client - Command Reject",
 					&le_client_connect_reject_test_1,
 					setup_powered_client, test_connect);
-- 
2.56.1

