Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745772;
	b=bamEFgW7KWi9s0mGycGkmthtRb55rqoyGO8vswbM3r6yPWGVwS8eWjoMNxKPd3w64nrr
	 ZqXhmf/Xj3McpBel64yC0xuv/lin0n9/FcjiqqA8fMPcm/IenElxzgLqdzEnvc3Ar9qbQ
	 bEY6l4q5YK5kx92oEC8IxTqbhi4/QD632cahOTMc1jC2NEOQMBLP+WVf9G821JF5gtbZd
	 un96XCm5FJ7upcdJJk/tRgPDm5ke1rfIYrwolSUP/cl45TpNTPB+RhL4HGXCZr75AX0cv
	 68ok4nUHndmrYd3eFlmX6QC2EHG+Q+g15Z6hdtSWJnKucS1D3RaMzq1zOHBwmgPRpiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+DXTFvNrGPUUdoJuWVcGdyJuookIhzhcZ4jypO3do+8=;
	b=tPMSoRMP1msFsMx0MAQk+PJj1ELWQgim6qoUyfzfUXnHyS8jc0HYsUJEINkxhLEM7FO7
	 mj0p+XJibl4ZfSI77eRDx4OB0JBshJ1Ljl7s5jOhVCasjEWGKPOqezJAHx2sgFGma/Bk5
	 7WnXKuXxBlayo5VRwK5Q9ahPaI/N5m23rVGxj9xLf6K3HrGG7F3ZzMkdrL65VD0tULFkC
	 7bPkWgSLg801svWAwelztwLoRNOv0SkLOIHEcPkluKvyofcFG3YLlLxlVjY9yOls61ADa
	 7z8odnqDWa1ROYZR00pTESC3cBDW4NvVtnSX0iMN7U8+WtLiU7sb0F+h5XTcVJB9ebw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFHtbPi3;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3B0606CFBF
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3B0606CFBF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jFHtbPi3
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7d65662077cso2527014137.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745771; x=1797350571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+DXTFvNrGPUUdoJuWVcGdyJuookIhzhcZ4jypO3do+8=;
        b=jFHtbPi3/XMuhnD1kuFYnCiEIe/zTXUTumF8vmawzuNziW6kmMisPfpXU7ArSeT8+t
         rPnfpbxHusa5VJg57kd1zGHMzXucNQ/E60Q5iJlUQf+trWkplzIrg4GAqVEZB9scWFgN
         coUpmWi1IfJ+MPMnzsNfWlEtrckaR3azO+2TPuHnVUTQA59q5MQFlUgPzU7EllbG7b7N
         O2JtU6t73h6ZTyrhxEkxYKrH06WZgvtM+qU+pYusvEKp4Thj2JNKxChtXJ7h2TlOA7bN
         OiAhFe929hngdvqhCXNYIwsrHCGJ1dvyZvd1to4OaMA1aToHS6EW3PKcTzWxaSQC0VNy
         D2ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745771; x=1797350571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+DXTFvNrGPUUdoJuWVcGdyJuookIhzhcZ4jypO3do+8=;
        b=0HMEmfostyw25oUVaRxJUJ7oMkAfs1lWxv01J0fJ/+huwCXgI95+AM7R6fC5GF6PyZ
         /hPG0Nr0M+LpXng8E69IxNggMDPDmVrgL/Uq8mWQIHk0ew3sIMhUJncVyiqy91j5Z3s1
         nAUgEAlvpb5bXedTfe0C2aFOIYsZX9llx8mWWJJwPHFHhhbxfLYgXLIuH9Z7BXMJv6z0
         lbBjpaMG3ZZ0rv8CTmVXiKHqb/U9iHe2kS7nSB+WQv01ddWhk7gGVZCacHgIgL7gwdGk
         cl1sj3FAl4BAvfdfNRGoF6AXPsNYcgtj7NrmuMNRStXMxJXyg8iWZIXJnmQasHjXN2lQ
         nnyg==
X-Gm-Message-State: AB4q+uHgXp/+hPbhkluEJdz5LQYkKhNdn+8/LiKe6yBSEvEzoxIESVHa
	uabehYxFqmbAa+3hkOum/t+sxLsNi5s2jOe+dLpR+1zLNvXxQpOvxQJvNnhIhK7z
X-Gm-Gg: AZFdTZfCXMrAAtxzVRRJP4QZG1i2kl3VDOcDXfGllHUSM2ns8wyIXIHGC1RV3GUV+cy
	wiZ/CzrgHBKVlml+qfBtCxDXdHP/EMpNgf9tRmgCwbxD4w64BOgI0tHrLX/6wBrz48Ln8Htou0j
	8GXxjvWoZrwRqvP2VwD9ol4g1nVAqMNzmvAU+UpM3qVegO+KM6icxpDbEIyRY2uPi3HeMBvfnMJ
	70fJ6c2CZS4vxXvc5GND0G93xod+3B4o6erSbt2SgBxs0WafAn/hl+gyunDIy7nRfp4JHpQe3In
	u+KbbWKk05HPK8GNGdSZM2b9YSV4TDUAxBTPjOA2SlzEwpOQx0dhEUk5qvqG3FqxTKe7imUFxkc
	L2rvU9G05md2/+7mzAfQhBY3/H25hqsFpWzzQvAJXRR9Flqhs3EsiBIM5pmR+/C3TXtxV5URtJ8
	BoQ5MCd0JCyD173IBVt2wBjpDU2sk7XjtSrjUnjnJYe8RZr1xtUsgMtE6UffvB3hVjfKgMxKwcb
	uWjcoRVz5Yb7om9TunD1wbXuRyFKofxeYEWeXK7Csntch9+O0f9nYMn6pVxM8d/Yz2lDV/JdbGR
	zwfQSRSu5TT9AdBMuM0ZZbHc5BqGQjxauWSVwgPD+O/PZAah5+8uRA1ctHaNn+P9R5V6rVrHUBk
	ctxI20lK1+pJ7+lDPjdLluoMib9Dw/6gfyP3OZOJcShh+Fyeukwr1B9Q=
X-Received: by 2002:a05:6102:4408:b0:7c3:7286:c291 with SMTP id ada2fe7eead31-7daec7e29f4mr13146898137.19.1796745771424;
        Tue, 08 Dec 2026 08:02:51 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97bd767sm6685515137.10.2026.12.08.08.02.50
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:02:51 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 2/4] unit/test-bap: Add test for disabling both ASEs of a shared CIS
Date: Tue,  8 Dec 2026 11:02:38 -0500
Message-ID: <20261208160240.2562975-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208160240.2562975-1-luiz.dentz@gmail.com>
References: <20261208160240.2562975-1-luiz.dentz@gmail.com>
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

Check that the server keeps the CIS while the Source ASE is Disabling
and terminates it only after Receiver Stop Ready.

Assisted-by: OpenCode:claude-opus-5.5
---
 unit/test-bap.c | 86 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)

diff --git a/unit/test-bap.c b/unit/test-bap.c
index 7a0c2ed2558d..6591a979e785 100644
--- a/unit/test-bap.c
+++ b/unit/test-bap.c
@@ -5068,6 +5068,91 @@ static void test_usr_scc_disable_link(void)
 			&cfg_disable_link, SCC_DISABLE_LINK);
 }
 
+static void state_disable_cis(struct bt_bap_stream *stream,
+					uint8_t old_state, uint8_t new_state,
+					void *user_data)
+{
+	struct test_data *data = user_data;
+	char buf;
+	int fds[2];
+	int err;
+
+	if (bt_bap_stream_get_dir(stream) != BT_BAP_SOURCE) {
+		/* Once both ASEs are streaming the CIS is established */
+		if (new_state == BT_BAP_STREAM_STATE_STREAMING) {
+			g_assert(bt_bap_stream_io_connecting(stream,
+						data->fds[0][0]) == 0);
+			g_assert(bt_bap_stream_set_io(stream,
+							data->fds[0][0]));
+		}
+		return;
+	}
+
+	switch (new_state) {
+	case BT_BAP_STREAM_STATE_ENABLING:
+		err = socketpair(AF_UNIX, SOCK_SEQPACKET | SOCK_CLOEXEC, 0,
+									fds);
+		g_assert(err == 0);
+		g_assert(bt_bap_stream_io_connecting(stream, fds[0]) == 0);
+		data->fds[0][0] = fds[0];
+		data->fds[0][1] = fds[1];
+		break;
+	case BT_BAP_STREAM_STATE_DISABLING:
+		/* The CIS shall remain until Receiver Stop Ready */
+		err = recv(data->fds[0][1], &buf, 1, MSG_DONTWAIT | MSG_PEEK);
+		g_assert(err < 0 && errno == EAGAIN);
+		break;
+	case BT_BAP_STREAM_STATE_QOS:
+		if (old_state != BT_BAP_STREAM_STATE_DISABLING)
+			return;
+
+		/* Receiver Stop Ready completed, the CIS can be terminated */
+		err = recv(data->fds[0][1], &buf, 1, MSG_DONTWAIT | MSG_PEEK);
+		g_assert(err == 0);
+		break;
+	}
+}
+
+static struct test_config cfg_disable_cis = {
+	.cc = LC3_CONFIG_16_2,
+	.qos = LC3_QOS_16_2_1,
+	.snk = true,
+	.src = true,
+	.state_func = state_disable_cis,
+};
+
+/* Sink and Source ASE configured for the same CIS and both streaming are
+ * disabled together. The Sink ASE goes to QoS Configured and the Source ASE
+ * to Disabling, and the CIS has to be kept until Receiver Stop Ready.
+ */
+#define SCC_DISABLE_CIS \
+	DISC_SRC_ASE_LC3, \
+	SCC_SNK(LC3_CONFIG_16_2_DATA), \
+	SCC_SRC(LC3_CONFIG_16_2_DATA), \
+	QOS_SNK(QOS_16_2_1_DATA), \
+	QOS_SRC(QOS_16_2_1_DATA), \
+	SRC_ENABLE, \
+	SRC_START, \
+	ENABLE_ASE(SNK_ID(0)), \
+	SNK_ENABLE_NOTIFY(0, 0), \
+	SNK_START_NOTIFY(0, 0), \
+	IOV_DATA(DISABLE_PDU(2), SNK_ID(0), SRC_ID(0)), \
+	IOV_DATA(0x1b, CP_HND, 0x05, 0x02, SNK_ID(0), 0x00, 0x00, \
+			SRC_ID(0), 0x00, 0x00), \
+	QOS_SNK_NOTIFY(0, 0, QOS_16_2_1_DATA), \
+	SRC_DISABLE_NOTIFY(0, 0), \
+	IOV_DATA(0x52, CP_HND, 0x06, 0x01, SRC_ID(0)), \
+	ASE_CP_RSP(0x06, SRC_ID(0), 0x00, 0x00), \
+	QOS_SRC_NOTIFY(0, 0, QOS_16_2_1_DATA)
+
+static void test_usr_scc_disable_cis(void)
+{
+	define_test("BAP/USR/SCC/BLUEZ-6 [USR Disable both ASEs of a shared "
+			"CIS]",
+			test_setup_server, test_server_state,
+			&cfg_disable_cis, SCC_DISABLE_CIS);
+}
+
 static struct test_config str_snk_ac2_8_1_1 = {
 	.cc = LC3_CONFIG_8_1_AC(1),
 	.qos = LC3_QOS_8_1_1_AC(1),
@@ -7933,6 +8018,7 @@ static void test_scc(void)
 	test_usr_scc_release_cis();
 	test_usr_scc_switch_cis();
 	test_usr_scc_disable_link();
+	test_usr_scc_disable_cis();
 	test_scc_metadata();
 	test_str_1_1_1_lc3();
 }
-- 
2.56.1

