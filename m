Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.68.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938529;
	b=X2/7WV0rYbmRJyQ6SOPa4EmNV9Qo0Kb4ggtRcUELu6UKOvchpL1N2ve3UmVceZx8gnjl
	 RKNU/oTY4DRDYCqElcAOaxJ0mIFR4dNLNfcSbr31/QMzIJm2dV1nV26zco/uZXmGnfTBD
	 Hpf8J13AKI+m5tkLktWNPumkBU02q2BbeQzS5+Wii6tby9QvTZ0ybAMLORpiCTL/dS0RA
	 x4i4hUuaA3YN6qt9+dqnQKD2WRZJoOaCJ8ca0w0r381Drjo5ocWtfUSMeFOkuRwyDAe8v
	 Brzs08lZHAf0MkiBc2cQymjHKBJluBpbu40yBx7LU5RIgl2bqcCn3YIcAKPLKFW8pxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938529;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Date:Message-ID:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Info-Out:X-JNJ;
	bh=v51WfdKCpWRL8jkMVkAuhrQVp5lC3Rx3xvEgsmfdIAg=;
	b=J0hF4TqY4d8WDZFwtB9Wv/776W7Cn0YlrgHBhvSKRsBtFjn7+RaXjmk0L3bDsZJMQ1MN
	 pIHc8SgmclZ7tbNLEUkuMw5c6WvYJRLLCLlxxRTnws1X05MCzsoqAqo+hj1vrIixwqDW5
	 NxjSe6fNTMv8eMcqQMaorcYljasz00uDegDsCfoteOLCL7MrqBRExugAAXyM9qXx9P8xj
	 e+ESYERTP0rnEzO94gmRjCGjKhvvGzvn6k79uwoCwxRklkPHKbz/O5IDBrsiP3atpWUMa
	 B9Hj1akIJkCMkzkH0gFDkzpYbyhK0uyCkaxCR1fJj+ai3J9qQAstS5Ro580+Y5bQVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=DTUgRw+4;
	arc=none smtp.remote-ip=57.103.68.233
Received: from outbound.mr.icloud.com (mr-2002e-snip4-11.eps.apple.com [57.103.68.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E04606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=DTUgRw+4
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-6 (Postfix) with ESMTPS id 7E93F1800269
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:35:28 +0000 (UTC)
X-ICL-RepId: 01a261e1-f6c3-7b4a-ac48-8c7ad04735ca
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1796938529; x=1828474529; bh=v51WfdKCpWRL8jkMVkAuhrQVp5lC3Rx3xvEgsmfdIAg=; h=From:To:Date:Message-ID:Subject:Content-Type:MIME-Version:x-icloud-hme; b=DTUgRw+4nO0QeIGS4Y5VpcN9ySsbXMYjDQ0VTuDDeilDUBOi+XTAx4HX6CRdo32FDwDHGtFr0KbqcTESlqFfxW3lNqkXrceqoD9R5Y2q7WKu4JElhVRi4jDaNqcxhi+NKR1a8QkchJpFZxFR151cmBC2C7UN98GD0zRu++Ik/6M/CUW0rz1Lz6nDyKryEj5IyGWPE/Hhxr0O1NnzHfMbhJs7rU7dH5xd34HhDJcsFwGhFraCsa9ZcYXOSbf3x1yKL2fG2EKLJ293e4cNfTUJTol45bEr7PR/mzV4al8RRVHEdZKFTz0GH9oX3/BAtPxn42vMVS3nobvXMh3GJs0z6g==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.156.200.36])
	by p00-icloudmta-asmtp-us-west-2a-60-percent-6 (Postfix) with ESMTPSA id 9BCFA1800136
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:35:27 +0000 (UTC)
From: Txema =?utf-8?q?Le=C3=B3n?= <soy@txemaleon.com>
To: linux-bluetooth@vger.kernel.org
Date: Thu, 10 Dec 2026 22:26:09 +0100
Message-ID: <179693796998.103668.1667095226883192691@txemaleon.com>
In-Reply-To:
 <179693796998.103668.8190438110822071053.bluez-2994-v2@txemaleon.com>
References: <179674800936.182670.2319384010175244351@txemaleon.com>
 <179693796998.103668.8190438110822071053.bluez-2994-v2@txemaleon.com>
Subject: [PATCH BlueZ v2 2/2] policy: Release AVRCP after the last A2DP role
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA4NiBTYWx0ZWRfX9V6wXcP6+SNO
 jKGXYyj1TFlzwsQoZjE6cTkeRXQKr2aIYoiSZx2Xly+++o+ngfGQs/NDU/fa0T41uOVfGgF5sqL
 s/R9jmhHY+CJn79U0fbi63x9nuZjpYE=
X-Proofpoint-GUID: BBUwOSVkBRSdmntnG0k3MxtmK6ck77NR
X-Proofpoint-ORIG-GUID: BBUwOSVkBRSdmntnG0k3MxtmK6ck77NR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA4NiBTYWx0ZWRfX7+5o3ZHDaTaa
 EniETqzW7oT/nNOcxagWKrFWtWoMuLx72hrm8wyIjzloYHOD/2tObWI3FCOTMCuh2OOrmLCjEgu
 xCtKuM6v1jSYytFmSIUlmvV6C20mpyRZgTI1u09QOc43VWZIejHmMFPPIATkoz+lxgrxk9nx4bN
 qpdwsQBR3DQPrm2GSlM8M8YfO/5h/vJq8fWuAZQogZklOaPw9ghv4bYHfuzibPhls94uxsMebgW
 wqlY8G+R8hj/L4oQzIgyxjyJ4u6jWfWdDr+it8LyYRY4Gmv5bZC4gMNn6jv4Qn7+hK/GbF6hshj
 Xwbqh/8Vu+5Bi14NboMIdnkJoShDX/GPAa6Z5e3gsC92coEcakg1HMaQNMQ6PQ=
X-Authority-Info-Out: v=2.4 cv=NsBE4MdJ c=1 sm=1 tr=0 ts=6b1b1b20
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=kibvr5HLtuNvmma_iept:22
 a=NVRLzpS9o0UsCidzZbzm:22 a=NEAV23lmAAAA:8 a=ROw9IwQJ2R5pho9S-2sA:9
 a=CjuIK1q_8ugA:10
X-JNJ: AAAAAAABLAvmR8pcBMJP/3BE20nPk/0hC0YsxVcjJjo9GsOsG9jQTQ5jqPotcPUeNGaQ2H
 eRSWJsjvGT6vzblRhqNcjDEpjZKa+6Nwu3jvUWN2UMUXSoxrDoOQQsogoaWQHJ4T+vrsvJ
 dG2ZZXnF3HUaQBBUGvNEusaJvTJbTl7cYrpNQSg+0knzDGX4y7IxsFD1TNLRFAsbREVUul
 h3/Sj7iwC7nbsJvNhqo8ct52gPLKvdKKa0gPh+LGUJJMpa2zwGn+mhDtWs20OFQNTPwZZO
 McplOF5T5uPz8NzSAmU1P1zHIhS1F95lDiEDGpXJrZp+nwIasQUWkFHWVSfAGrR5J+vPrT
 PN2G7zahhl8nu+UevhXZX5Mfp69y/mu4SzznVZ3y0fFvIJRTByNnvK7oDTXdoLKqovsa2/
 uveTlMHt1R8F2EGta2fuecGZ7I3d5xzkAmH/J5YzMFt8IfpENH/iauEXXv8tQUezQsJ8OD
 Q7R4lOGRnfTG7EuDQOnBL8ibjT46V+dHAp2NgLumhoUF7iVW1lMkFMoJcEg5YJgTBcbc/L
 abc02ReugqG7uiqk383cTdOJTvS03DT/tdxfvEFrzELTg9Tic7FWMZk+/oV357LeoWUavu
 XZNIhJtmF/QQV2BBG/SmbhIbu6/iiNSZr9hWAfCK+X54ZJKsnCZqCaOrUs+Opht77a4PjS
 eaQNlGqZ7rkKkOYsK5DbK5lS5oI/Wk8Q/gYqEW2q9Mz7kR90KKoTHTKqNjCiFJFCHbeTBy
 ZoxbMSJll9i8dOUjxjwuf9hl95VkiZFqsNQecCqkEzMOquvyLzD+V6h0gVu4gEpRs0hMWK
 p7s0mM4DTemy37sbUH+GRDha2lj0uQHrVkw7vLow5K7ANEmzcUAYSCmdCIpr2N6u0GXLrb
 LDF2mHZ3B3Em6AZr9P6y7gPnC/FysSCGOOLQczQ8W3m0UdMl2jftYU/+I4pvTT92gbMzSi
 wbk2Pqrr1M2ioiwgcWKDD21Rm1s0Ajxa6Fgz4qr4C2Wc/ipodwrpYJ1Hf52gx5qtR0S6kc
 zES8l8KHEquYgeKNiceUK8HS4GcfpOzN9jKX24i4Ic5wuWPToMocVwSmQTG+f8YjduJWjE
 YTpdwYOwb3Nn4NHriFE7/d8x0OoalIe2Cb6qJETwb8/B71Dm5uKZRbtqqwxIoFnIr4lvYw
 rPgPpe4JqJK6HadJ4//NJhlTxgxJ4OLoOBjdyFRaKnu/5PAnW7+6i5/IFl5MM=

A failed reverse A2DP connection can tear down AVRCP during playback.
Track whether audio was established and defer release while either
A2DP role is active or changing state. Let a pending AVRCP connection
settle before closing its shared session, then recheck for audio.

Fixes: fe4cbedb1e08 ("plugins/policy: Reword audio policy code in a simple plugin")
Link: https://github.com/bluez/bluez/issues/2994
Assisted-by: Codex:GPT-6
---
 plugins/policy.c | 148 +++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 136 insertions(+), 12 deletions(-)

diff --git a/plugins/policy.c b/plugins/policy.c
index c0004e7..35c1eb7 100644
--- a/plugins/policy.c
+++ b/plugins/policy.c
@@ -82,6 +82,8 @@ static bool auto_enable = false;
 
 struct policy_data {
 	struct btd_device *dev;
+	bool had_a2dp;
+	unsigned int avrcp_release;
 
 	unsigned int source_timer;
 	uint8_t source_retries;
@@ -177,6 +179,9 @@ static void policy_remove(void *user_data)
 {
 	struct policy_data *data = user_data;
 
+	if (data->avrcp_release)
+		g_source_remove(data->avrcp_release);
+
 	if (data->source_timer > 0)
 		timeout_remove(data->source_timer);
 
@@ -231,6 +236,123 @@ static bool policy_has_audio_profile(struct btd_device *dev)
 	return false;
 }
 
+static bool policy_a2dp_busy(struct btd_device *dev, const char *uuid)
+{
+	struct btd_service *service = btd_device_get_service(dev, uuid);
+	btd_service_state_t state;
+
+	if (!service)
+		return false;
+
+	state = btd_service_get_state(service);
+	return state != BTD_SERVICE_STATE_DISCONNECTED &&
+					state != BTD_SERVICE_STATE_UNAVAILABLE;
+}
+
+/* Return a connecting role first: disconnecting either role would cancel
+ * the shared AVCTP connection before its ConnectProfile request completes.
+ */
+static struct btd_service *policy_avrcp_service(struct btd_device *dev)
+{
+	static const char * const roles[] = {
+		AVRCP_REMOTE_UUID, AVRCP_TARGET_UUID
+	};
+	struct btd_service *connected = NULL;
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(roles); i++) {
+		struct btd_service *service = btd_device_get_service(dev, roles[i]);
+
+		if (!service)
+			continue;
+
+		switch (btd_service_get_state(service)) {
+		case BTD_SERVICE_STATE_CONNECTING:
+			return service;
+		case BTD_SERVICE_STATE_CONNECTED:
+			connected = service;
+			break;
+		default:
+			break;
+		}
+	}
+
+	return connected;
+}
+
+static gboolean policy_release_avrcp(gpointer user_data)
+{
+	struct btd_device *dev = user_data;
+	struct policy_data *data = find_data(dev);
+	struct btd_service *service;
+
+	data->avrcp_release = 0;
+
+	if (!data->had_a2dp || policy_a2dp_busy(dev, A2DP_SINK_UUID) ||
+				policy_a2dp_busy(dev, A2DP_SOURCE_UUID))
+		return G_SOURCE_REMOVE;
+
+	service = policy_avrcp_service(dev);
+	if (service && btd_service_get_state(service) == BTD_SERVICE_STATE_CONNECTING)
+		return G_SOURCE_REMOVE;
+
+	data->had_a2dp = false;
+	if (service)
+		policy_disconnect(data, service);
+
+	return G_SOURCE_REMOVE;
+}
+
+static void policy_check_avrcp_release(struct btd_device *dev)
+{
+	struct policy_data *data = find_data(dev);
+	struct btd_service *service;
+
+	if (!data || !data->had_a2dp || policy_a2dp_busy(dev, A2DP_SINK_UUID) ||
+				policy_a2dp_busy(dev, A2DP_SOURCE_UUID))
+		return;
+
+	if (data->ct_timer) {
+		timeout_remove(data->ct_timer);
+		data->ct_timer = 0;
+	}
+
+	if (data->tg_timer) {
+		timeout_remove(data->tg_timer);
+		data->tg_timer = 0;
+	}
+
+	service = policy_avrcp_service(dev);
+	if (!service) {
+		data->had_a2dp = false;
+		if (data->avrcp_release) {
+			g_source_remove(data->avrcp_release);
+			data->avrcp_release = 0;
+		}
+		return;
+	}
+
+	if (btd_service_get_state(service) == BTD_SERVICE_STATE_CONNECTING ||
+							data->avrcp_release)
+		return;
+
+	/* The profile which reported CONNECTED is still initializing its
+	 * session. Close only after that callback and its caller return.
+	 */
+	data->avrcp_release = g_idle_add_full(G_PRIORITY_DEFAULT_IDLE,
+				policy_release_avrcp, btd_device_ref(dev),
+				(GDestroyNotify) btd_device_unref);
+}
+
+static void policy_a2dp_state_changed(struct btd_device *dev,
+						btd_service_state_t state)
+{
+	if (state == BTD_SERVICE_STATE_CONNECTED)
+		policy_get_data(dev)->had_a2dp = true;
+	else if (state == BTD_SERVICE_STATE_DISCONNECTED)
+		policy_check_avrcp_release(dev);
+}
+
 static void policy_clear_grace_timer(struct policy_data *data)
 {
 	if (data->grace_timer > 0) {
@@ -350,6 +472,8 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 	struct policy_data *data;
 	struct btd_service *controller, *hs;
 
+	policy_a2dp_state_changed(dev, new_state);
+
 	controller = btd_device_get_service(dev, AVRCP_REMOTE_UUID);
 	if (controller == NULL)
 		return;
@@ -379,12 +503,6 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 			}
 		}
 
-		if (data->ct_timer > 0) {
-			timeout_remove(data->ct_timer);
-			data->ct_timer = 0;
-		} else if (btd_service_get_state(controller) !=
-						BTD_SERVICE_STATE_DISCONNECTED)
-			policy_disconnect(data, controller);
 		break;
 	case BTD_SERVICE_STATE_CONNECTING:
 		break;
@@ -534,6 +652,8 @@ static void source_cb(struct btd_service *service,
 	struct policy_data *data;
 	struct btd_service *target;
 
+	policy_a2dp_state_changed(dev, new_state);
+
 	target = btd_device_get_service(dev, AVRCP_TARGET_UUID);
 	if (target == NULL)
 		return;
@@ -563,12 +683,6 @@ static void source_cb(struct btd_service *service,
 			}
 		}
 
-		if (data->tg_timer > 0) {
-			timeout_remove(data->tg_timer);
-			data->tg_timer = 0;
-		} else if (btd_service_get_state(target) !=
-						BTD_SERVICE_STATE_DISCONNECTED)
-			policy_disconnect(data, target);
 		break;
 	case BTD_SERVICE_STATE_CONNECTING:
 		break;
@@ -640,6 +754,11 @@ static void controller_cb(struct btd_service *service,
 	case BTD_SERVICE_STATE_DISCONNECTING:
 		break;
 	}
+
+	if (new_state == BTD_SERVICE_STATE_CONNECTED ||
+				new_state == BTD_SERVICE_STATE_DISCONNECTED ||
+				new_state == BTD_SERVICE_STATE_UNAVAILABLE)
+		policy_check_avrcp_release(dev);
 }
 
 static void target_cb(struct btd_service *service,
@@ -689,6 +808,11 @@ static void target_cb(struct btd_service *service,
 	case BTD_SERVICE_STATE_DISCONNECTING:
 		break;
 	}
+
+	if (new_state == BTD_SERVICE_STATE_CONNECTED ||
+				new_state == BTD_SERVICE_STATE_DISCONNECTED ||
+				new_state == BTD_SERVICE_STATE_UNAVAILABLE)
+		policy_check_avrcp_release(dev);
 }
 
 static void reconnect_reset(struct reconnect_data *reconnect)
-- 
2.56.1
