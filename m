Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.87.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748023;
	b=rzNTDuRLw2zNeXzMfyrnLFNmogH1yQ/WMutQ2f8lBLc3KfihlW5OQ1fePXzR5UI1lDBu
	 56+eDyF2fdA33kV18PRG3ia+8GCNMIQYAW0/DJ/QXztVKWbpX2r+ZFOZa5mybD3Fjqug1
	 /J7a48xGeKOjo7bWWz5KhZ8aKZ7p9DbPyzDyeJDs9lXDGfK4YBPu0jRce355+7BX2a5Vx
	 /4N6DQEQE4iFnLKdEEBbopfkwiCc0mA6FQB0i4AD/7cjIPeLiUlTq5uiqNqVdfTuvenn8
	 exMSg4rXMP/cjDmkcx8cPUzXrt1MfPxSJuGWRFqfGqZ0ZzOfw9TqaCfBQ5zKXk9BGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748023;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Info-Out:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-JNJ;
	bh=hzstDdGWJaYi5XZmNZ9jZdxVHM6sRTRkamkfvVKHI/E=;
	b=PPmN/vskYIwwkPyj7LbF8Z8IebkHsi+6rBrAK1vqWpKqiKu2kmzvMv2h5eFFpKQ0nTe+
	 m7vB4OV7prK7Zm7VEir/mAJZt6ejx/QY3AwANu5AXRtcrvFCYMqyhQyK4yQ9eARFu3fdK
	 xdwQwqYwCgeBMMWDq+DSC+DdaUJHfJi3d9eHNNATdV/Sw0MrwmXe6TiGq+6hdL4RMUe4F
	 yeIJ9hpyvzH4F9NnDZL4CUvsrdBG3s7JXEc1nVUAFUc06Ixp4rnKGa1xGDy73N+4rhgDk
	 f5jZMqKuQNVTc9EEVaVTBweqdxfSBnPJnOTZYahxkIX4fU8K371u3ORqtayF++uyEYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=SVrp9xwL;
	arc=none smtp.remote-ip=57.103.87.210
Received: from outbound.qs.icloud.com (qs-2002h-snip4-10.eps.apple.com [57.103.87.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2265606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 16:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2265606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=SVrp9xwL
Received: from outbound.qs.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-0 (Postfix) with ESMTPS id 14541300043B
	for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 16:40:17 +0000 (UTC)
X-ICL-RepId: 01a25686-ff5a-7caa-8b0b-688c52af3a3e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1796748020; x=1828284020; bh=hzstDdGWJaYi5XZmNZ9jZdxVHM6sRTRkamkfvVKHI/E=; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version:x-icloud-hme; b=SVrp9xwLPXRPqc6CJOga622/STCuT5Ig326glwYreA2zyVoxrVzYGSJY9sGr9oXLGeJZVQp8+xSpFl11JpBHcp0WYo0CncDPw5zBKR+EDDWL7V1htmiU9YyOlkJBnfw+XguWuivMc58+MU08Wp3ipAVps+Behvg5AElJceSI9iyIKRHErhdES0aeqYhtVi+axzv+vkUoi76jNINh7z0JL0yi7RUbjvPRrhfyHwXl+sMz9mK+9quckmu9WTzKvoZu0dcIC81DMkhXxjyomHoDivuflcgW0ic9WRoRxooa/yq4yCUyxOYo6vISNqSJIF/wZCsmVe3x2BA5wpbBjepw5g==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.57.155.37])
	by p00-icloudmta-asmtp-us-east-2d-100-percent-0 (Postfix) with ESMTPSA id 4D1ED30005D3
	for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 16:40:16 +0000 (UTC)
From: Txema =?utf-8?q?Le=C3=B3n?= <soy@txemaleon.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ] policy: Keep AVRCP until the last A2DP disconnect
Date: Tue, 08 Dec 2026 17:40:09 +0100
Message-ID: <179674800936.182670.2319384010175244351@txemaleon.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1OSBTYWx0ZWRfX1seVKUf7Ijj2
 qp2n9ceI6WEg7ohTCyrW4+e7tI066OsuCWYPKnw4Np5U8fFAC4ShsFcPT6JDMF8m+HRIeW8igWs
 ROLTDQHF2YDmYqvuhXGJWX6QqpVU2TjLOZbybWaJMTTfPMaGxPcMTkBMlMTmYws+Hrq+HZ923+j
 Wv/x3P41Pn60wR2MAler3QbPAVEsJuoYusKzwKIxrjS8cwzNtyMcxT1HPLcVA6h8WkHsCU9+huT
 rPcym88+kGQMqK/p9ZxGnDruEgKVam4H+AnfqvUzKWmwGmkf7SGFlp8ROaShXYmr8jLNTOunB4F
 cN14ZqLGrARBG+4h6rKQRLifz1l1+RScPOX1aI8gmLK1RuCaktGCP1agVAAsCQ=
X-Proofpoint-GUID: 7duzQ6mo17xSpo6Rq5Nlx7UB_HaC61f1
X-Authority-Info-Out: v=2.4 cv=ee+o7LEH c=1 sm=1 tr=0 ts=6b1832f2
 cx=c_apl:c_pps:t_out a=bsP7O+dXZ5uKcj+dsLqiMw==:117
 a=bsP7O+dXZ5uKcj+dsLqiMw==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=fajnDIswKVxD1YtQT70F:22
 a=_Rz6fQ0WGzhFMRq6gyht:22 a=NEAV23lmAAAA:8 a=MhLwD85nxF7LtWUNoQAA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 7duzQ6mo17xSpo6Rq5Nlx7UB_HaC61f1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1OSBTYWx0ZWRfX1I+BmCJ3WMdU
 7DX1mIg8m9JqiFPu50135AZALyjcBOuOvKFSI6owRj1oDlR/wTWIysI5H7dLPeoGKX+h3SbEy7b
 00WZEg+3ezS88L8xNztKaCl1OCUnfnc=
X-JNJ: AAAAAAABqoFvmTaM7Vmcxz4Cf4PoA3sgXM1Y04zHm5MZ8VIsyCG9qkE0OI18i6K3WXmqJM
 LdRfqtuuFUQQsbN902Lx0d97V08cDP3k0L9nFRf8NIvPHBGlisWlVUlG6m4cIfILcMM+Q0
 Kj90p2l4GeDBQXso3vMEGOeuaLRtwv4OA0E5klqT7ojb8n8jjr0QZZVOlKDmqgImXemtyZ
 +5h3rxsOSzOQoFU68KOwKVKlQc2GmZJ49m4gZKuZIZ6MobBSzq8Z5y/tOuEEZFXru6Lr84
 KSc95CJusRNwWSIMPeJQyzos2SRAOT16UoKedYnAwTq7Q+15XDIUE2eYoQrqnoM64MgQMq
 1jPc7er1ctW8vA3qwRyQqLQLUS8owZVuQhjjjl5za7pkXZAHUAQzmPMZ883G27KunsIvWV
 nzK2WrjR7iwRvo9Z6w4ApsjudqlgpQgV00v7TP1QTc1FwJkY+xlwZ0ScGwv5ViExYpcB7J
 Z/qzfXHniSbIf+JFUOjBDQt97FkDhrG4pKG2ch3EQ1wxVOHA1IFi0St2s7wNJELEkSPbeC
 kbQIvbAI1Bv/EGNYDifZaJyN+WdbVpsRwrUcLwMICRIn99n3j9IKYB4GMtf/lzcZf1e9mj
 /ogx90/A011K01GuiR1UEH1RoIkFBTd3XIAovaXWJbTu+diH7ESax8xckt0cWQGlVcQ+cS
 dWJ4tQ6V3OaVs0QbMsKYDkouTkARUZ35BUBDAszNo8GEmGZPac2gEfbb5gjgj2tJhoWh9r
 TRhTyL4TkPN4Rh5N9hFzGMLoPDsj+NyunEtbYCq62SYW2n57rWxL43EkVrb5d0nSHvXBP3
 u9DRICaWHFY6O8uKbktLr3gpJqtyuc/nSo2wgcl6n3chgs6LUo4dVRIS2FkHT3FD4e2XM+
 xRPZFqPylXqDdsBxFxG6X4xTrd3ntqyWJVFwvVvd4D8Uaky9GmFM29UKYTv6BCtQoKTVzB
 WN7bUWy4q9HUKHhkLBT0E2MVWy75PV+rafwxKUY2rUVVFfITTFhHuqxdx3iXymlCqDCOYP
 ZIB0owwsgNFChCHfgUNnK0Gn++j8hTa4a5PfIJ25azSu367CLKnkjzKAmb1iCmzvAKldQe
 tVN8ha9Zxy+A+607L7a1Aue0fcehQbxgx4Lmv55Breu3L1QUpKVWLMlKBp6S0MmGaL/Liu
 k/f+mfWQGIa5cnbRVO40w4ukP/VbOyAJFWOwlgCyxalhUEjOI1kr8WHKeyVmztYAuP

A failed reverse A2DP connection can disconnect AVRCP while playback
continues on the other A2DP profile. The sink and source callbacks each
tear down their associated AVRCP role, but the roles share an AVCTP
session.

Check for a connected A2DP profile before releasing AVRCP. When the
last profile disconnects, look up both AVRCP roles so that cleanup also
works when only one role is available.

Link: https://github.com/bluez/bluez/issues/2994
---
Tested with a Bose QC35 on BlueZ 5.88. The reverse a2dp-source
connection failed with -EIO after AVCTP connected. Playback stayed
active on a2dp-sink and the desktop volume controls changed the
Bluetooth transport volume from 127 to 121 and back to 127. On
disconnecting the remaining sink, policy disconnected the controller
once and the AVCTP session closed.

A separate callback test exercised both A2DP teardown orders, including
controller-only and target-only devices.

diff --git i/plugins/policy.c w/plugins/policy.c
index c0004e7..52d1d33 100644
--- i/plugins/policy.c
+++ w/plugins/policy.c
@@ -231,6 +231,33 @@ static bool policy_has_audio_profile(struct btd_device *dev)
 	return false;
 }
 
+/* Both AVRCP roles use the same AVCTP session. */
+static void policy_release_avrcp(struct policy_data *data)
+{
+	static const char * const roles[] = { AVRCP_REMOTE_UUID,
+							AVRCP_TARGET_UUID };
+	size_t i;
+
+	if (policy_has_audio_profile(data->dev))
+		return;
+
+	for (i = 0; i < ARRAY_SIZE(roles); i++) {
+		struct btd_service *service;
+		btd_service_state_t state;
+
+		service = btd_device_get_service(data->dev, roles[i]);
+		if (!service)
+			continue;
+
+		state = btd_service_get_state(service);
+		if (state == BTD_SERVICE_STATE_CONNECTED ||
+					state == BTD_SERVICE_STATE_CONNECTING) {
+			policy_disconnect(data, service);
+			return;
+		}
+	}
+}
+
 static void policy_clear_grace_timer(struct policy_data *data)
 {
 	if (data->grace_timer > 0) {
@@ -351,7 +378,7 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 	struct btd_service *controller, *hs;
 
 	controller = btd_device_get_service(dev, AVRCP_REMOTE_UUID);
-	if (controller == NULL)
+	if (!controller && new_state != BTD_SERVICE_STATE_DISCONNECTED)
 		return;
 
 	data = policy_get_data(dev);
@@ -364,7 +391,7 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 		}
 		break;
 	case BTD_SERVICE_STATE_DISCONNECTED:
-		if (old_state == BTD_SERVICE_STATE_CONNECTING) {
+		if (controller && old_state == BTD_SERVICE_STATE_CONNECTING) {
 			int err = btd_service_get_error(service);
 
 			if (err == -EAGAIN) {
@@ -382,9 +409,9 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 		if (data->ct_timer > 0) {
 			timeout_remove(data->ct_timer);
 			data->ct_timer = 0;
-		} else if (btd_service_get_state(controller) !=
-						BTD_SERVICE_STATE_DISCONNECTED)
-			policy_disconnect(data, controller);
+		}
+
+		policy_release_avrcp(data);
 		break;
 	case BTD_SERVICE_STATE_CONNECTING:
 		break;
@@ -535,7 +562,7 @@ static void source_cb(struct btd_service *service,
 	struct btd_service *target;
 
 	target = btd_device_get_service(dev, AVRCP_TARGET_UUID);
-	if (target == NULL)
+	if (!target && new_state != BTD_SERVICE_STATE_DISCONNECTED)
 		return;
 
 	data = policy_get_data(dev);
@@ -548,7 +575,7 @@ static void source_cb(struct btd_service *service,
 		}
 		break;
 	case BTD_SERVICE_STATE_DISCONNECTED:
-		if (old_state == BTD_SERVICE_STATE_CONNECTING) {
+		if (target && old_state == BTD_SERVICE_STATE_CONNECTING) {
 			int err = btd_service_get_error(service);
 
 			if (err == -EAGAIN) {
@@ -566,9 +593,9 @@ static void source_cb(struct btd_service *service,
 		if (data->tg_timer > 0) {
 			timeout_remove(data->tg_timer);
 			data->tg_timer = 0;
-		} else if (btd_service_get_state(target) !=
-						BTD_SERVICE_STATE_DISCONNECTED)
-			policy_disconnect(data, target);
+		}
+
+		policy_release_avrcp(data);
 		break;
 	case BTD_SERVICE_STATE_CONNECTING:
 		break;
