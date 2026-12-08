Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745774;
	b=nxmHOnvBRyo0M7xrydaq3I3RGPM0EiU+EIPfaaggrOx9gqLlXfjfN6C23rrQqj46RJRh
	 x4fl+WYZQEts/MHKBpdhONAz8C99Ybq3x+3qH7VnnXFuT3e6+tPgFbwWnzCvieoK7UisB
	 mJFzfnuST3ar/fNtUYhNxULzD5DpmINnJ1w84L/7NqbsV7DWsJQSd9wTDx+vmSRWHixbc
	 r3y7OcWq3Cp1Ti87iq103zKjScR16q2CUNFhpaDK88uKqCaw0wdTO+abRigqusg8iawyX
	 X90TRDOu2ap6qc4Km2U7i6CgE4XMEG4Q81UrLT28fTQAiPU80wDEqHYn2trMYoPVNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c5eN15CRt6OnBQ3CXfdVtYGnLbX4nbi5CXDFlVpqmqQ=;
	b=ZEqOc63Srfgv4Y3MLCdnq8r3XMmIomQL6Y12ujqXjuCMWb8RfNW/cp8rsUb+sIShnyD0
	 MIFt6EvNmCuHXLqEos9E/I8BDZ9NosMG7RUgcymBZrQqzfSKyX1v8xca/rT9HGcKfbDpH
	 pDdVGN0SafKjgu1hjfQRr2JI8VnLpvivfErc2JNzUMGSQtz+CEUjcugpaRq9G2uDrZq8b
	 pC7/Mmv2KRXbCB3oyj1d2pMO+t2HakI11xgIXCO+hGywilwEeeM3z43JGol1p3P+8tV35
	 v+jDpM087ykH77pxErEouhqEjoRHJmqyRb3T7zZcBRgqPZieSD7zlMm8pYPw+qiQZdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tlbwo/ff";
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D359606A6BC
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:02:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D359606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tlbwo/ff
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-745497ac8fcso1502357137.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 08:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745773; x=1797350573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=c5eN15CRt6OnBQ3CXfdVtYGnLbX4nbi5CXDFlVpqmqQ=;
        b=Tlbwo/ffykC8sL7TSQt0jP5lR3j/p9E4pUYWTQoPTYFFi4kegtIHcsuXTdBapabHWz
         6RAIzR9TGfSVWE15yQHxvlW065XDLWVeipMdY92vnpJDj+15HJe1BuaZc0+Io68Vmeqr
         VcfbLWdCvEP1AjSmsi0RFqDn+aP5xTHgiu1k0rDSL9ljk/9LcGZNyJ6nnndl/INJDn4W
         aQSk8pkLRViFB7zBpnW2PUwoS0wgHgKQW6TE/9f4OSaE6d1P7Pn4T51T7X4Q8+fvgIXB
         qSjfF/mf179zM9gZEkHbcY8gPsBp2R1/CJutMOEujBuwf0ELOEYE1pfyKYP+8baQuFHg
         +slA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745773; x=1797350573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=c5eN15CRt6OnBQ3CXfdVtYGnLbX4nbi5CXDFlVpqmqQ=;
        b=cgtaTEN/qgSuYboqSUYz2cFmbOzRuCCiIEwyqmC7lxKbifBI71naNLNtX+0s96SE26
         4VIGn6XSi47GPRJeSqbm2vteUY+uIy6YUYbZ7rvacWM052e/8eyRUoOEoy30W+LwE7A/
         j8Vob8Tf+7BGpqVBUoy5/nO+FoOKVbkS/H0OlRLB45eukwlJZEg6B5cbzaH9Oh8QWzZk
         vM+OTQN9WzEtXIW2oUHjdyYKrLgr3UP7UhNjByl9frXNGqBS+seTHI0A2mLbxnZFz7Vz
         FzDYyH0HYB76A2JCFp0EC9B8xLxPyAPnb8InXk05kNb6RhuRcLDPbIp5qO5HtM8tE458
         3snA==
X-Gm-Message-State: AB4q+uHdJcKmfi/fDCXA56dPoHAl31658PlYIiEzLWjCemxN1ua+/f9d
	cb3CzsCl1kXZjuboSNwdOQBhA3Mw39/RslQWBmn5VhCUXyy43GAtVphDnDpIs6du
X-Gm-Gg: AZFdTZdqjSeeoUM5S77kpDNg52bADMgGO4r+vR/isMJC0VfTt7anl5aDQQ0H5+/57BF
	7AhjeJ83H9MFYGzquAV7+E4rAO66zqw9q7Zb6nKnw+bRoMYfg4wX28pzXuDZyfSU14chYzxdA4U
	vUD6AhygIZtQlZZa0V1L4re6Tye/ICaHmC2VaQQo/TeU8Usw33rBX8DiJbAViEPHQxLJy2Tt9ZX
	PY+dsKTjAmsofLaC3ZkDRB0CHZBSRJ965wrLjkbSYBlfFT9adLyss4ipZG5VJUW3HDA+c6lqu5m
	7lDOQ82CwT5RP1kkHCzJV31XdamZ/0DC82mD5CuMnexPgzRkET7H1JR2pl/4fZr5Z9JyZFEmqPA
	YhaiuNcGm2Ui6HvnN9h0ZYgaBu8ldXmmfZ0rzyx1qUhtz6sZbievZV1EHlVYPsLvNA+GmWsprfj
	inm/TbWEmPmoYwzBFWvpeMLXqR3yL87es1UfLXnCms1r2W/UYtVHF4eJi+uk5Eas0RknBWiE2MK
	SL26LvgsowU8D5BezjLfonh/0r2QsaBIL3kO6q1vnb5NQpGp6n9RWoagWBZMSCNdZtJRnyu4crd
	mT79eKyYyrtI2xLtbaPmJ5HfAKouiuMoTkI6ZL6XOhzir6AOTweUBPGCr+SIGX9O9G01MhIGqS2
	yYLBohtYkxOXc5/FZiu8/yZO9L3IObGm+2IVSSjZ/Q0ituyEZDagXENzu
X-Received: by 2002:a05:6102:3f9f:b0:7b2:7490:fd75 with SMTP id ada2fe7eead31-7daec76d0c3mr12740110137.7.1796745772896;
        Tue, 08 Dec 2026 08:02:52 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae97bd767sm6685515137.10.2026.12.08.08.02.52
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:02:52 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 4/4] unit/test-bap: Add test for Enable after CIS loss on Disable
Date: Tue,  8 Dec 2026 11:02:40 -0500
Message-ID: <20261208160240.2562975-5-luiz.dentz@gmail.com>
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

Disable both ASEs of a CIS and have the server terminate it before
notifying the Source ASE as Disabling, then enable them again and check
that the recreated CIS is still to be connected.

Assisted-by: OpenCode:claude-opus-5.5
---
 unit/test-bap.c | 112 +++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 111 insertions(+), 1 deletion(-)

diff --git a/unit/test-bap.c b/unit/test-bap.c
index 6591a979e785..74dfe3ea58ed 100644
--- a/unit/test-bap.c
+++ b/unit/test-bap.c
@@ -10113,6 +10113,25 @@ static void test_bsrc_str(void)
 
 #define STR_AC3		DISC_AC3, STR_SNK_SRC_STREAMING_LC3(0, 0, 0x1, 0x1)
 
+/* Both ASEs of the CIS are disabled. The Sink ASE goes to QoS Configured
+ * and the server disconnects the CIS before notifying the Source ASE
+ * as Disabling. The ASEs are enabled again once both are in QoS
+ * Configured.
+ */
+#define STR_AC3_CIS_LOSS \
+	STR_AC3, \
+	IOV_DATA(DISABLE_PDU(2), SNK_ID(0), SRC_ID(0)), \
+	IOV_DATA(0x1b, CP_HND, 0x05, 0x02, SNK_ID(0), 0x00, 0x00, \
+			SRC_ID(0), 0x00, 0x00), \
+	QOS_SNK_NOTIFY(0, 0, QOS_SRC_8_1_1_DATA), \
+	SRC_DISABLE_NOTIFY(0, 0), \
+	IOV_DATA(0x52, CP_HND, 0x06, 0x01, SRC_ID(0)), \
+	ASE_CP_RSP(0x06, SRC_ID(0), 0x00, 0x00), \
+	QOS_SRC_NOTIFY(0, 0, QOS_SRC_8_1_1_DATA), \
+	ENABLE_ASE2(SRC_ID(0), SNK_ID(0)), \
+	SRC_ENABLE_NOTIFY(0, 0), \
+	SNK_ENABLE_NOTIFY(0, 0)
+
 #define STR_SNK_SRC_QOS(cis1, cis2, challoc1, challoc2, codec_id...) \
 	SCC_ASE2(SNK_ID(0), SRC_ID(0), challoc1, challoc2, codec_id), \
 	SCC_SNK_NOTIFY(0, STR_SCC_DATA(challoc1, codec_id)), \
@@ -10361,6 +10380,19 @@ static struct test_config cfg_str_ac3_cancel_wait_member = {
 	.cancel = CANCEL_WAIT_MEMBER,
 };
 
+static void streaming_ucl_cis_loss_state(struct bt_bap_stream *stream,
+					uint8_t old_state, uint8_t new_state,
+					void *user_data);
+
+static struct test_config cfg_str_ac3_cis_loss = {
+	.snk = true,
+	.src = true,
+	.snk_locations = { 0x1, -1 },
+	.src_locations = { 0x1, -1 },
+	.qos = LC3_QOS_8_1_1,
+	.state_func = streaming_ucl_cis_loss_state,
+};
+
 static struct test_config cfg_str_ac5 = {
 	.snk = true,
 	.src = true,
@@ -10838,6 +10870,80 @@ static void streaming_ucl_state(struct bt_bap_stream *stream,
 	}
 }
 
+static bool cis_loss_disabled;
+
+static void streaming_ucl_cis_loss_check(struct bt_bap_stream *stream,
+						struct test_data *data)
+{
+	int fd = -1;
+
+	/* The CIS recreated after the loss is yet to be connected */
+	if (!bt_bap_stream_io_is_connecting(stream, &fd) ||
+					fd != data->fds[0][0] ||
+					bt_bap_stream_get_io(stream))
+		FAIL_TEST();
+}
+
+static void streaming_ucl_cis_loss_state(struct bt_bap_stream *stream,
+					uint8_t old_state, uint8_t new_state,
+					void *user_data)
+{
+	struct test_data *data = user_data;
+	int err;
+
+	if (old_state == BT_BAP_STREAM_STATE_IDLE)
+		cis_loss_disabled = false;
+
+	if (!cis_loss_disabled) {
+		if (new_state != BT_BAP_STREAM_STATE_STREAMING) {
+			streaming_ucl_state(stream, old_state, new_state,
+								data);
+			return;
+		}
+
+		if (--data->id)
+			return;
+
+		cis_loss_disabled = true;
+		stream = queue_find(data->streams, match_stream_dir,
+						UINT_TO_PTR(BT_BAP_SINK));
+		g_assert(bt_bap_stream_disable(stream, true, NULL, NULL));
+		return;
+	}
+
+	tester_debug("stream %p state %d -> %d", stream, old_state, new_state);
+
+	switch (new_state) {
+	case BT_BAP_STREAM_STATE_QOS:
+		if (bt_bap_stream_get_dir(stream) == BT_BAP_SOURCE) {
+			streaming_ucl_cis_loss_check(stream, data);
+			g_assert(bt_bap_stream_enable(stream, true, NULL, NULL,
+								NULL));
+			break;
+		}
+
+		/* The server disconnects the CIS while the Source ASE is
+		 * still streaming, then the CIS is recreated deferred as
+		 * the Sink ASE is in QoS Configured.
+		 */
+		close(data->fds[0][1]);
+		g_assert(bt_bap_stream_io_connecting(stream, -1) == 0);
+		close(data->fds[0][0]);
+
+		err = socketpair(AF_UNIX, SOCK_SEQPACKET | SOCK_CLOEXEC, 0,
+								data->fds[0]);
+		g_assert(err == 0);
+		g_assert(bt_bap_stream_io_connecting(stream,
+						data->fds[0][0]) == 0);
+		break;
+	case BT_BAP_STREAM_STATE_ENABLING:
+		streaming_ucl_cis_loss_check(stream, data);
+		if (++data->enabled == queue_length(data->streams))
+			tester_test_passed();
+		break;
+	}
+}
+
 static void test_select_cb(struct bt_bap_pac *pac, int err,
 			struct iovec *caps, struct iovec *metadata,
 			struct bt_bap_qos *qos, void *user_data)
@@ -11009,7 +11115,8 @@ static void test_select(const void *user_data)
 
 	bt_bap_ready_register(data->bap, bap_select_ready, data, NULL);
 
-	bt_bap_state_register(data->bap, streaming_ucl_state, NULL, data, NULL);
+	bt_bap_state_register(data->bap, data->cfg->state_func ? :
+				streaming_ucl_state, NULL, data, NULL);
 
 	bt_bap_attach(data->bap, data->client);
 }
@@ -11117,6 +11224,9 @@ static void test_ucl_str(void)
 	define_test("BAP/UCL/STR/BLUEZ-6 [UCL, AC 3, Cancel Enable member "
 		"waiting]", test_setup, test_select,
 		&cfg_str_ac3_cancel_wait_member, STR_AC3);
+	define_test("BAP/UCL/STR/BLUEZ-7 [UCL, AC 3, Enable after CIS loss "
+		"on Disable]", test_setup, test_select,
+		&cfg_str_ac3_cis_loss, STR_AC3_CIS_LOSS);
 	define_test("BAP/UCL/STR/BV-550-C [UCL, AC 5, Generic, QoS, QoS]",
 		test_setup, test_select, &cfg_str_ac5, STR_AC5);
 	define_test("BAP/UCL/STR/BV-551-C [UCL, AC 7(i), Generic, QoS, QoS]",
-- 
2.56.1

