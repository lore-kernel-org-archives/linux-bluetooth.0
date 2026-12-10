Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.77.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014345;
	b=Icf0Y3l4a/wqfCnX/eQXUOaN2EiALJQrgk/OZnoO62fqGJHhanNgTEfFTInLerJN6hhS
	 rzVMmKtR5l/HocUjCVPivxveI/6nruw1ngrbz3KJPUX95LXVlvT5YyH0+YTxXCmAoccjC
	 oV1rIANP0Dhs5FIGPuvZa4i94r7cANolITVB+yETYjyT4aOQuAAHSKVuyfgnRAJ62R6BF
	 /824GcAybLEK4B91MlfufYYsL0KRSpRoGjZ4M5iJ0JmALXT8DpvNaMW0McaN3dz1p4TYi
	 pL/vbw9dC+vc4ilp8taefcdXDVjEywt51CgccL7c2Hf3p/bf2TcStep4Fmr9xVLaUgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014345;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:Message-ID:In-Reply-To:References:
	 From:Date:Subject:To:X-Proofpoint-Spam-Info:X-Authority-Info-Out:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-JNJ;
	bh=Kgmeqw8HXWh4y2r1GhkJihP7e2ryP+6DJ53NRev8YTA=;
	b=bYmf3SpbO+7y6y6EBBBKHmppxeXhtBdPIZD1j+wzyfeDXE/iM5XUwbhrHCnTA3aBqOY/
	 N7O3Zw1tM7yCb+OKdGBmwSwLbsIJrqLtz4oF3PQkVDWD8KtkHe7u0QUHURGNMlydbnFt+
	 dpquw+TU/NqHg+uCQJ9j5zzHD4/7PNSpuWE/iStyyjIQZV9U6a7sogvh+i9ZHFWZIjEIE
	 8/bs6xF0pyuMHQ+o25naRaL4d1OtXconDES/p8R63+NxcBI5y97y/hzLoknrQ+FBE+RgW
	 tD33cqYsLb970Y9XDXsdtLWfAow8s11PpHjMTReWBYtOSdf4MxVhpr4EhHqToIb/59w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=xUhHc49t;
	arc=none smtp.remote-ip=57.103.77.184
Received: from outbound.st.icloud.com (st-2003l-snip4-3.eps.apple.com [57.103.77.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382AA606A325
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382AA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=xUhHc49t
Received: from outbound.st.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-10 (Postfix) with ESMTPS id 3B4051805B39
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:39:00 +0000 (UTC)
X-ICL-RepId: 01a26666-c5f0-7179-9c16-cc0ba0eb9588
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1797014343; x=1828550343; bh=Kgmeqw8HXWh4y2r1GhkJihP7e2ryP+6DJ53NRev8YTA=; h=Message-ID:From:Date:Subject:To:x-icloud-hme; b=xUhHc49tRSO7seUf3SyXJp9XNP4wGrDHpRAfkrdsd+M8kchjRA15uxRyTAWpjOfZj5KT/B7Y6SHzrRoI8RPAx4hnGtXwGKxc/HMvJdnBTPJmeOHTH9QsaA5FkkFCE0SASgfBI6I+PM9NjlgtmwCjUkr0GO24+xBkfDtbCYQ+Iqys4gRe3/bHSx/PR8mQFBmvhvN0GipTql8x8FFyy2DSZU6oUxlPWDP3ej5k3v6ClCz2PJ1zJW2frNINsdqqi+z36PJQqVFzCitbTtxEs/hLMnMW+oxpCAex1rFRIM/0PnxC4lfl7nZfa5xfO6z+ujxbGRlFfrrPDA/wWFfiJu19tw==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.156.216.30])
	by p00-icloudmta-asmtp-us-east-1a-100-percent-10 (Postfix) with ESMTPSA id E6A641803A83
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 18:38:59 +0000 (UTC)
Message-ID: <d62c670475ab3d9717536735a093cbc1ff14d7fb.1797012617.git.soy@txemaleon.com>
In-Reply-To: <cover.1797012617.git.soy@txemaleon.com>
References: <CABBYNZL+su7JPP_qY05T5ANdQsOa9UqskbbynAbYS6S-GczBMw@mail.gmail.com>
	<cover.1797012617.git.soy@txemaleon.com>
From: =?UTF-8?q?Txema=20Le=C3=B3n?= <soy@txemaleon.com>
Date: Thu, 10 Dec 2026 22:25:32 +0100
Subject: [PATCH BlueZ v3 2/2] policy: Release AVRCP after the last A2DP role
To: linux-bluetooth@vger.kernel.org
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfX+3/Su0QUMHqB
 53ynqIG+3ys3tLaAhv+xorAf3bGoYBji92SzcQASemZ1l1uyCc3cl1639yYgUYmxOCZqdVerqN1
 hHeLFr7KQoiwSXPZyKiITaQTH2WhNRs=
X-Authority-Info-Out: v=2.4 cv=C658WgP+ c=1 sm=1 tr=0 ts=6b1c4345
 cx=c_apl:c_pps:t_out a=oyWFxbOnq+dmhQrAPgaJYA==:117
 a=oyWFxbOnq+dmhQrAPgaJYA==:17 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22 a=E8jVII2KK7UpWL7BkZCs:22
 a=NEAV23lmAAAA:8 a=DUX6cIZBaY0xTU9LqLcA:9
X-Proofpoint-GUID: zEm51eCKl3mpbZPSwkEAVH2XK3Qk9RB7
X-Proofpoint-ORIG-GUID: zEm51eCKl3mpbZPSwkEAVH2XK3Qk9RB7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NCBTYWx0ZWRfXyYDRoeKQgp5J
 PMeDI/+HFPjF8qTcwkay1zHFs19GhFDryZVXtPXs0V23iIDqaMxRawYj9TFW5PhiBToQSUHEkci
 7lJBMzBoRFtAt3QnMv4azh6CoH1qQcbMfACNYgxQFX5aeDs3W/ATggJQaWIdWagLQxVkCY5elID
 DIEhnCc5M2AupXYUVQCZTUqbamVu66zeFY6ZXhUt46rj7sPQz3OnfV/eornUuLGmj9EpvOh9Eny
 BGcIv81fScwu2hJfme7obuAzl4qGn83cjO6fjI1xqs7HvlJHNhEzjy2RndVIA0eabvEi5p2w5mO
 chUC6UYlaMrf9CXRmu12eYRw4+v/2n3GY+xKh9uX5Bwbj/s7AK0FEzkSuuQf44=
X-JNJ: AAAAAAABTimoBQlodWc+5eOkY7u3IeL0fO7JSFl5hOaKYKbWUGDbgochCBdN0hkUgqKSZf
 bkGK4J8Qv5Gc+9F5PY7Mmr2UKcrkwLz/shp/0/DjP2aTE9OKZIU6idViYWk3bU89GjgSCX
 Abd7WBnHMT9gKf1bzGrDDnLFffjem2Jav2JutXcxVauHCYsMKAEMgzizXTZp20KTtJ8uIl
 Rvs8QB7v18HlLxjKX2OlMCDK2aO7Q55aqwq2nCXKfD7LUN4wpQ4MU2ANBrl06qLPUu5iwK
 K7gmRPPqcKgPTGZWTTeHA2IRIrJrtH2+tOLhFQxFSqE4KLME+NKa+uNppba4D2DlEYiNKH
 nRL6Bss/rbiP0RV7A6IXv3DbN+ofoYMrg4DqV0DbBYRoxinsg1NqveSBJL5EejCx2ECBib
 jlmIitb3SQ2dY3GDQxNM2T/xMBai1u7ZlZYd+6kRTNT+mVUA0+BRgNBETOBAZeNsvJMh6e
 rUrdLN9PbPJ+0kRauNZO3yfNvZZSB6Gwt6+8haO4rNaWL3R4KcHLirTFYZe4DnPz8LXE//
 bMCt3O/MEnlQU7z14wgeKMphG1TrY7fCoykz1PmBOhmP7iZdCOqCl1HFmpF7jBIcwy5Rbz
 g9A2F5R3agE8yZSpXS+nnLWwolhH8qcwUIlUR+ygf5prXPIsRqLwzgR/CYVaCl5g7btjyb
 DDeR3quTIycjAgp27YYzZnkXYfg/P4RPVTSggWDdudpg1jgJptsW4Nb8E0Mttnot8sLTcj
 eywrvVzLBnD5UiNsS/xOTq8MQA5Vbv5lAigJ0qxAhLs6nsNxAKiOYesoy9+kgNd3kXsKs0
 3sePsjCA88w6C9jxCHTmGkadURu7cj6SDJIj1BSsYT4KRdjrArkUYH80TV/lJ8QUXTKfMf
 4iOk7y6mVXCwMen3yo44+DC4vL/ewn91o/vryZTfR9Od55ea+VQlaxUNk7n0J0d5UOb/ec
 JJzGqspAKw8+ynsCgBvUcZ/wvUNTLOKa9q7dV4AcuAlhgcUBJ0A29htOT+gp92IwMK+lEH
 NEK+CQO3tKje1Py+/PrJHL9QCGCmEn0BeRzDU8hDlU50pYfAKGfaQN0OFHWvCNQa2IiWGb
 dzMyrWbg3PcU41doaRj9+YJ+CUJZFTC/SB4i8ZVTBnVbRw5R5USbl404W0XYVxZ26spZYX
 Bf00bXyPpLDbA7zubB3uT2yGDr8Gm961/gtTu89KGYy+UHWHiXmnrNBw9YjYcrWyPY0RCH
 j1Bu
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list

A failed reverse A2DP connection can tear down AVRCP during playback.
Track whether audio was established and defer release while either
A2DP role is active or changing state. Let a pending AVRCP connection
settle before closing its shared session, then recheck for audio.

An A2DP service can be disconnected while waiting to retry after
-EAGAIN. Keep AVRCP while either role has a queued connection attempt.
Recheck when its timer is cancelled or fires, including when a failed
or skipped attempt issues no service state change.

Fixes: fe4cbedb1e08 ("plugins/policy: Reword audio policy code in a simple plugin")
Link: https://github.com/bluez/bluez/issues/2994
Assisted-by: Codex:GPT-6
---
 plugins/policy.c | 173 ++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 157 insertions(+), 16 deletions(-)

diff --git a/plugins/policy.c b/plugins/policy.c
index c0004e743..b96d366c8 100644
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
 
@@ -231,6 +236,124 @@ static bool policy_has_audio_profile(struct btd_device *dev)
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
+static bool policy_a2dp_in_use(struct policy_data *data)
+{
+	return data->sink_timer || data->source_timer ||
+				policy_a2dp_busy(data->dev, A2DP_SINK_UUID) ||
+				policy_a2dp_busy(data->dev, A2DP_SOURCE_UUID);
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
+		struct btd_service *service;
+
+		service = btd_device_get_service(dev, roles[i]);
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
+		case BTD_SERVICE_STATE_UNAVAILABLE:
+		case BTD_SERVICE_STATE_DISCONNECTED:
+		case BTD_SERVICE_STATE_DISCONNECTING:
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
+	if (!data->had_a2dp || policy_a2dp_in_use(data))
+		return G_SOURCE_REMOVE;
+
+	service = policy_avrcp_service(dev);
+	if (service && btd_service_get_state(service) ==
+					BTD_SERVICE_STATE_CONNECTING)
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
+	if (!data || !data->had_a2dp || policy_a2dp_in_use(data))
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
 static void policy_clear_grace_timer(struct policy_data *data)
 {
 	if (data->grace_timer > 0) {
@@ -330,6 +453,8 @@ static bool policy_connect_sink(gpointer user_data)
 	if (service != NULL)
 		policy_connect(data, service);
 
+	policy_check_avrcp_release(data->dev);
+
 	return FALSE;
 }
 
@@ -350,9 +475,12 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 	struct policy_data *data;
 	struct btd_service *controller, *hs;
 
+	if (new_state == BTD_SERVICE_STATE_CONNECTED)
+		policy_get_data(dev)->had_a2dp = true;
+
 	controller = btd_device_get_service(dev, AVRCP_REMOTE_UUID);
-	if (controller == NULL)
-		return;
+	if (!controller && new_state != BTD_SERVICE_STATE_UNAVAILABLE)
+		goto done;
 
 	data = policy_get_data(dev);
 
@@ -379,12 +507,6 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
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
@@ -416,6 +538,11 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 	case BTD_SERVICE_STATE_DISCONNECTING:
 		break;
 	}
+
+done:
+	if (new_state == BTD_SERVICE_STATE_DISCONNECTED ||
+				new_state == BTD_SERVICE_STATE_UNAVAILABLE)
+		policy_check_avrcp_release(dev);
 }
 
 static void hs_cb(struct btd_service *service, btd_service_state_t old_state,
@@ -513,6 +640,8 @@ static bool policy_connect_source(gpointer user_data)
 	if (service != NULL)
 		policy_connect(data, service);
 
+	policy_check_avrcp_release(data->dev);
+
 	return FALSE;
 }
 
@@ -534,9 +663,12 @@ static void source_cb(struct btd_service *service,
 	struct policy_data *data;
 	struct btd_service *target;
 
+	if (new_state == BTD_SERVICE_STATE_CONNECTED)
+		policy_get_data(dev)->had_a2dp = true;
+
 	target = btd_device_get_service(dev, AVRCP_TARGET_UUID);
-	if (target == NULL)
-		return;
+	if (!target && new_state != BTD_SERVICE_STATE_UNAVAILABLE)
+		goto done;
 
 	data = policy_get_data(dev);
 
@@ -563,12 +695,6 @@ static void source_cb(struct btd_service *service,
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
@@ -591,6 +717,11 @@ static void source_cb(struct btd_service *service,
 	case BTD_SERVICE_STATE_DISCONNECTING:
 		break;
 	}
+
+done:
+	if (new_state == BTD_SERVICE_STATE_DISCONNECTED ||
+				new_state == BTD_SERVICE_STATE_UNAVAILABLE)
+		policy_check_avrcp_release(dev);
 }
 
 static void controller_cb(struct btd_service *service,
@@ -640,6 +771,11 @@ static void controller_cb(struct btd_service *service,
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
@@ -689,6 +825,11 @@ static void target_cb(struct btd_service *service,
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
