Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.88.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075877;
	b=ocStTVMQ0AT1AtBx+Dn+4s9s54wCzq4UJVgE3i1HkK8l24/7aVNa+iUiBSG2ZslpLgET
	 tu4ObT0b+4z1Ffa30pNJNOkrLJFl0CwqTjSBemxXZXIi56zEHWOtXYifsE8hWzVqbbKUS
	 pgqHyBwqZlOg8tzS+qCp73TNJzhwt0wpwhcCZgoIvoQ05GXVsYZRENlbtnKbsFuGNmpEQ
	 ODevLgiWtShCBrI33E9HFuiBaoyL+tj2NpQMBs8gBZJ436odNLJCvB6JKII2IIYFfxoTB
	 BZi1ykVnocvOMZtgtKZoc9PK6j+vNZGP5elYmOAjmntqYwVZ6Bla82QC3UvuW7llRGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075877;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:
	 mail-alias-created-date:Received:From:To:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Info-Out:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-JNJ;
	bh=mmb1Y8yDJx/VIYxnhNSKQCB/C2of3ONFHfghMqivBug=;
	b=O+lURncqTIOoVCph14B4SiwOE0LSdOFdTQoSjMyFiQOCYqyJQFSuTnyAs5qsgURW02Ob
	 eC+ny8CrCyEPtpevjMcPmgqexLshEhcEOFVXYyPPdaCAvFDVlNSLj3KA1/g5M0UFY3usn
	 xegO56jy7+z4apzJ/jTUENrbwsObNdD45kwqHh28zXyFd4tRNdX79rmTlEKvFo94RzybH
	 6okox/vE7QhY+xiV5PKrEjdIqXoPloj+wuDOvmNcf2/6XcMhYdjiyFgAGIij7UDIR01Il
	 KLFCChgQGYL+numaz1dLBVzJT92qblMAoUBmSbtpi9VN1MQ7hbkfzrZs/Nk6184eGMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=txemaleon.com;
	spf=pass smtp.mailfrom=txemaleon.com;
	dkim=pass header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=IECXHhfn;
	arc=none smtp.remote-ip=57.103.88.11
Received: from outbound.ci.icloud.com (ci-2007a-snip4-8.eps.apple.com [57.103.88.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC631606A337
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC631606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=txemaleon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=txemaleon.com header.i=@txemaleon.com header.a=rsa-sha256 header.s=sig1 header.b=IECXHhfn
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-9 (Postfix) with ESMTPS id 0DDC918000A8
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:13 +0000 (UTC)
X-ICL-RepId: 01a2a5ac-7aa2-7dd7-9f7f-44e3242d1f43
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=txemaleon.com; s=sig1; t=1798075875; x=1829611875; bh=mmb1Y8yDJx/VIYxnhNSKQCB/C2of3ONFHfghMqivBug=; h=From:To:Subject:Date:Message-ID:Content-Type:MIME-Version:x-icloud-hme; b=IECXHhfnzPFbkZfVjx+AQKR7A+cdw9GgF/rjHjdPOsro0rJCO3DUOa0pHZH993ovjSMQaJw9OAIt/miP5kGnfcm/K/bzwJOvX9C2ocwRcfjxt1sFabDzYpVdJC+R6KQ4WSSXsz2h8Eco51SMeLdnY0Pv4mwHtXSWh8xLBG9bExAWvutjJFrJJ7EK/01u7vMl+wxva6AXBeNsMFXTTbVj6Knzv5m4nU6lbNsdQm4jCzeBkrfIUolKxAgemN1PqdSihDHxeMEcX0URRACK5Sn0pViASG760TgRFxWI6n4HwYW1gTPyq3jz/9KNyrF3kocIlxwLCHhTIwkDqg5WAyl9fw==
mail-alias-created-date: 1322136416000
Received: from [127.0.0.1] (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-60-percent-9 (Postfix) with ESMTPSA id 04322180012C
	for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 01:31:12 +0000 (UTC)
From: Txema =?utf-8?q?Le=C3=B3n?= <soy@txemaleon.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 3/3] policy: Release AVRCP after the last A2DP role
Date: Thu, 24 Dec 2026 02:30:45 +0100
Message-ID:
 <179807584232.3673799.6497195013652331368.bluez-v4-3@txemaleon.com>
In-Reply-To:
 <179807584231.3673799.6263663728024223291.bluez-v4-0@txemaleon.com>
References:
 <CABBYNZL+su7JPP_qY05T5ANdQsOa9UqskbbynAbYS6S-GczBMw@mail.gmail.com>
 <cover.1797012617.git.soy@txemaleon.com>
 <179807584231.3673799.6263663728024223291.bluez-v4-0@txemaleon.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: GiBeJtrxsc4hr0xfMRfZat19nskWjMwF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX/30l0688wNBe
 hnLOeFcndYd+yU1+9zyIXH+f0nilg9zUUhcfVjzyi9S/8DL79FUoUf1pWLhfUfWc2te4T1W2QBw
 sN+1kZ0bKEZ03T91rlwaIaPmaEg7R90=
X-Authority-Info-Out: v=2.4 cv=fJisTpae c=1 sm=1 tr=0 ts=6b2c75e2
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Lz8lNifEoAKVmCoaIBl5:22
 a=EPDU2cQNRbYHwGr9Fgaz:22 a=NEAV23lmAAAA:8 a=a_x_VM6zl9mBqRCl4c4A:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAwNSBTYWx0ZWRfX9MWZYUwicioN
 0DKpdpGuOyMlugSroFYUBtUUYzqv2Vw6bE5RMY8XTV4UZQic95oQOBc+ySO7iJjdJ8gkaFCfXeS
 FtmSu/3Ao9aHTDCS4Mqsvct4BoRaeFdjgi1O+FQiZks/3H/SMzi0KlK9cHb20DQXQzO5nlKurqo
 gVNKSm2V48QUHAJUVH0Tx4OJ2GuWPj2AVYvKzsT7G7OGcsX4dASb36vNnwyPq6bdT+tY33bB5Gr
 o9kGsKUZiThOwqFHLlPqksGpwG6bb29CFDZG2cNP65BXDZaFlb2K62CgcBwPDY9AVAUG9ConjTG
 bTncfGF/jUxVshYE/LuZ+8xrTziDGsyW7KdKKvAj+BuEa8v5/oS8rFQbiYjRVA=
X-Proofpoint-GUID: GiBeJtrxsc4hr0xfMRfZat19nskWjMwF
X-JNJ: AAAAAAAB5aKTg/qy6PXwccBIzA/boHQfE4r+/if1d5zjzpKRfhjTT/j0AWVOcGhrZx8eBt
 vvCoH5ExxiQgqwuFSztzs3s8MXzpLlXr86qmzTyxEi5+m4NSQ2yf7QkSC64lZfUAk6qHN4
 UexXHj3n3U/A0tXRnTpsts3s/HlrXOpcLZrYOxckGPpyJcLirF/Su5DwnyOac5rn1gizWa
 1r6zxy85vgfX22wWgErI/D1fzZzTyONc4fqW0q2USXG2m7B1xDwl89G3MSPuGcCK3GfcWa
 x6g9zhz3lnVX9xj0JAP5sZ7hhyWyj8cgUA9KRQOKqd2qzPtSuOA2JXVbJtJ3ehbGZAVOQl
 rI+43FA1m6KsF5xmf9B60OTAqf/EtWFMKBwPV6rjG6GR3Fz30pFjidt+juQn1uqxGFVZRp
 f7+090vS3aQqtzm+vnqpArHs9OY0m3U0wv9ZnYA8bJYJC5P4r8QIgvoaCE6L+o7pnxmRfR
 sQ2qFHtbqZ8fw6JBJCYH7uLUld9zQRfvj67MguBuJhF3WH/MpZzHKsMrv9f++HqQ/Ed8Er
 oskgJ72kkVONzXwe2UvvS0Ud742jr3mTIPHkuy2NHBqkCTKDZoGnkZFb9vjyWHRxW7LIjj
 HTkwA1kcnz51jbxaUPBrHPuHHQyrNfww08z5KZBMHUfD/cFS+mEPZ+MLkj4MatmEFbqACc
 yYT+MLj4I8n5QTP1sQ4tEARgRQYv6jCrmgMJbLkDQZBbAa9bkwSXV5GlhY0Ux2Ts5peUeW
 wyoGlpn9J8kpD9b+eFJVCXFH2GXu3mVTCeJlAj3tPcDKBKeXpSiw6X9/Vu+L/JckMeDLGs
 OCvkyVlM4/3mwUwSt+ZdcV5CBgiwsT7dds7ulsIyWgOf+DpQWEZIPZET0nSOv8TWCM14tQ
 0rzli0z8SNVm4UsluXizP+hNRZUtmQV71/um24rE0F9NEx5Zj03geSARAPqTpRnFnu8J1t
 YQ0A47Msi272GXe4M6/3MnACDWEe93ncA8RPi6lL84VsVMKvKnZFk9mRVIyR9xVXfDzPmV
 oG6hXLXkoqUpLLjBvaBNq/k1/bTEhEvW2Z+uVmIRRwgHFymx86nSk9NI4IAxq1/O9xICcs
 r6VyqPk4LIgzkkAVOPc9easHRsXrcEv4yNZwFIOIzWvC0NThwKx8uCGx5kPFmWLSBE4MT4
 gSUBT0t4JwT05GjXgPXKskSEq84JNKHIEj3CKJz1K0vJtT3FzsEe/9SZPRySOPiQzk6a2B
 MFuZ+xwmVX6yGA==

A failed reverse A2DP connection can cut off volume control during
playback. Both AVRCP roles share AVCTP, so check both audio roles
after handling retries, even if the matching control role is absent.

Release only after audio was established and all attempts have ended.
Recheck when a retry produces no state change. Let pending AVRCP
requests complete and the profile finish initialization before closing
the session, checking for new audio once more at idle.

When an A2DP service disappears, cancel any pending retry even if
its AVRCP role has gone away. Only look up existing policy state
during removal so an unused service leaves no new entry.

Fixes: fe4cbedb1e08 ("plugins/policy: Reword audio policy code in a simple plugin")
Link: https://github.com/bluez/bluez/issues/2994
Assisted-by: Codex:GPT-6
---
 plugins/policy.c | 143 +++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 120 insertions(+), 23 deletions(-)

diff --git a/plugins/policy.c b/plugins/policy.c
index c0004e743..26d40ca00 100644
--- a/plugins/policy.c
+++ b/plugins/policy.c
@@ -82,6 +82,8 @@ static bool auto_enable = false;
 
 struct policy_data {
 	struct btd_device *dev;
+	bool a2dp_lost;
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
 
@@ -231,6 +236,82 @@ static bool policy_has_audio_profile(struct btd_device *dev)
 	return false;
 }
 
+static btd_service_state_t policy_state(struct btd_service *service)
+{
+	return service ? btd_service_get_state(service) :
+						BTD_SERVICE_STATE_UNAVAILABLE;
+}
+
+static bool policy_a2dp_busy(struct btd_device *dev, const char *uuid)
+{
+	btd_service_state_t state;
+
+	state = policy_state(btd_device_get_service(dev, uuid));
+	return state != BTD_SERVICE_STATE_DISCONNECTED &&
+					state != BTD_SERVICE_STATE_UNAVAILABLE;
+}
+
+static struct btd_service *prepare_avrcp_release(struct policy_data *data)
+{
+	struct btd_device *dev = data->dev;
+	struct btd_service *ct, *tg;
+
+	if (!data->a2dp_lost || data->sink_timer || data->source_timer ||
+			policy_a2dp_busy(dev, A2DP_SINK_UUID) ||
+			policy_a2dp_busy(dev, A2DP_SOURCE_UUID))
+		return NULL;
+
+	timeout_remove(data->ct_timer);
+	data->ct_timer = 0;
+	timeout_remove(data->tg_timer);
+	data->tg_timer = 0;
+
+	ct = btd_device_get_service(dev, AVRCP_REMOTE_UUID);
+	tg = btd_device_get_service(dev, AVRCP_TARGET_UUID);
+
+	/* Both AVRCP roles share AVCTP. Wait for either pending request. */
+	if (policy_state(ct) == BTD_SERVICE_STATE_CONNECTING ||
+			policy_state(tg) == BTD_SERVICE_STATE_CONNECTING)
+		return NULL;
+
+	if (policy_state(tg) == BTD_SERVICE_STATE_CONNECTED)
+		return tg;
+
+	if (policy_state(ct) == BTD_SERVICE_STATE_CONNECTED)
+		return ct;
+
+	/* A later standalone AVRCP connection is a separate session. */
+	data->a2dp_lost = false;
+	return NULL;
+}
+
+static gboolean policy_release_avrcp(gpointer user_data)
+{
+	struct policy_data *data = find_data(user_data);
+	struct btd_service *service;
+
+	data->avrcp_release = 0;
+	service = prepare_avrcp_release(data);
+
+	if (service) {
+		data->a2dp_lost = false;
+		policy_disconnect(data, service);
+	}
+
+	return G_SOURCE_REMOVE;
+}
+
+static void policy_check_avrcp(struct policy_data *data)
+{
+	if (!data || !prepare_avrcp_release(data) || data->avrcp_release)
+		return;
+
+	/* AVRCP still uses the session after reporting CONNECTED. */
+	data->avrcp_release = g_idle_add_full(G_PRIORITY_DEFAULT_IDLE,
+				policy_release_avrcp, btd_device_ref(data->dev),
+				(GDestroyNotify) btd_device_unref);
+}
+
 static void policy_clear_grace_timer(struct policy_data *data)
 {
 	if (data->grace_timer > 0) {
@@ -330,6 +411,8 @@ static bool policy_connect_sink(gpointer user_data)
 	if (service != NULL)
 		policy_connect(data, service);
 
+	policy_check_avrcp(data);
+
 	return FALSE;
 }
 
@@ -343,6 +426,17 @@ static void policy_set_sink_timer(struct policy_data *data)
 							data, NULL);
 }
 
+static struct policy_data *policy_a2dp_data(struct btd_device *dev,
+					struct btd_service *control,
+					btd_service_state_t state)
+{
+	/* A retry may outlive the corresponding AVRCP role. */
+	if (state == BTD_SERVICE_STATE_UNAVAILABLE)
+		return find_data(dev);
+
+	return control ? policy_get_data(dev) : NULL;
+}
+
 static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 						btd_service_state_t new_state)
 {
@@ -351,11 +445,10 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 	struct btd_service *controller, *hs;
 
 	controller = btd_device_get_service(dev, AVRCP_REMOTE_UUID);
-	if (controller == NULL)
+	data = policy_a2dp_data(dev, controller, new_state);
+	if (!data)
 		return;
 
-	data = policy_get_data(dev);
-
 	switch (new_state) {
 	case BTD_SERVICE_STATE_UNAVAILABLE:
 		if (data->sink_timer > 0) {
@@ -378,13 +471,6 @@ static void sink_cb(struct btd_service *service, btd_service_state_t old_state,
 				data->sink_timer = 0;
 			}
 		}
-
-		if (data->ct_timer > 0) {
-			timeout_remove(data->ct_timer);
-			data->ct_timer = 0;
-		} else if (btd_service_get_state(controller) !=
-						BTD_SERVICE_STATE_DISCONNECTED)
-			policy_disconnect(data, controller);
 		break;
 	case BTD_SERVICE_STATE_CONNECTING:
 		break;
@@ -513,6 +599,8 @@ static bool policy_connect_source(gpointer user_data)
 	if (service != NULL)
 		policy_connect(data, service);
 
+	policy_check_avrcp(data);
+
 	return FALSE;
 }
 
@@ -535,11 +623,10 @@ static void source_cb(struct btd_service *service,
 	struct btd_service *target;
 
 	target = btd_device_get_service(dev, AVRCP_TARGET_UUID);
-	if (target == NULL)
+	data = policy_a2dp_data(dev, target, new_state);
+	if (!data)
 		return;
 
-	data = policy_get_data(dev);
-
 	switch (new_state) {
 	case BTD_SERVICE_STATE_UNAVAILABLE:
 		if (data->source_timer > 0) {
@@ -562,13 +649,6 @@ static void source_cb(struct btd_service *service,
 				data->source_timer = 0;
 			}
 		}
-
-		if (data->tg_timer > 0) {
-			timeout_remove(data->tg_timer);
-			data->tg_timer = 0;
-		} else if (btd_service_get_state(target) !=
-						BTD_SERVICE_STATE_DISCONNECTED)
-			policy_disconnect(data, target);
 		break;
 	case BTD_SERVICE_STATE_CONNECTING:
 		break;
@@ -640,6 +720,8 @@ static void controller_cb(struct btd_service *service,
 	case BTD_SERVICE_STATE_DISCONNECTING:
 		break;
 	}
+
+	policy_check_avrcp(data);
 }
 
 static void target_cb(struct btd_service *service,
@@ -689,6 +771,8 @@ static void target_cb(struct btd_service *service,
 	case BTD_SERVICE_STATE_DISCONNECTING:
 		break;
 	}
+
+	policy_check_avrcp(data);
 }
 
 static void reconnect_reset(struct reconnect_data *reconnect)
@@ -784,11 +868,14 @@ static void service_cb(struct btd_service *service,
 						void *user_data)
 {
 	struct btd_profile *profile = btd_service_get_profile(service);
+	struct btd_device *dev = btd_service_get_device(service);
 	struct reconnect_data *reconnect;
+	bool sink = g_str_equal(profile->remote_uuid, A2DP_SINK_UUID);
+	bool source = g_str_equal(profile->remote_uuid, A2DP_SOURCE_UUID);
 
-	if (g_str_equal(profile->remote_uuid, A2DP_SINK_UUID))
+	if (sink)
 		sink_cb(service, old_state, new_state);
-	else if (g_str_equal(profile->remote_uuid, A2DP_SOURCE_UUID))
+	else if (source)
 		source_cb(service, old_state, new_state);
 	else if (g_str_equal(profile->remote_uuid, AVRCP_REMOTE_UUID))
 		controller_cb(service, old_state, new_state);
@@ -798,13 +885,23 @@ static void service_cb(struct btd_service *service,
 			g_str_equal(profile->remote_uuid, HSP_HS_UUID))
 		hs_cb(service, old_state, new_state);
 
+	if (sink || source) {
+		if (new_state == BTD_SERVICE_STATE_CONNECTED)
+			policy_get_data(dev)->a2dp_lost = false;
+		else if (old_state == BTD_SERVICE_STATE_CONNECTED)
+			policy_get_data(dev)->a2dp_lost = true;
+
+		if (new_state == BTD_SERVICE_STATE_DISCONNECTED ||
+				new_state == BTD_SERVICE_STATE_UNAVAILABLE)
+			policy_check_avrcp(find_data(dev));
+	}
+
 	/* Cancel grace timer if an audio profile connected naturally.
 	 * Only A2DP connectivity cancels the timer: a non-audio profile
 	 * (HFP, HID, etc.) may connect after the security block window
 	 * without resolving the A2DP failure the timer is meant to catch.
 	 */
 	if (new_state == BTD_SERVICE_STATE_CONNECTED) {
-		struct btd_device *dev = btd_service_get_device(service);
 		struct policy_data *data = find_data(dev);
 
 		if (data && data->grace_timer > 0 &&
