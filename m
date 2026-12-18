Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579329;
	b=e5DbdpTjhkSrGG+3oxoeAmXTHsBxyCe5790vpxutSX+ivALng+TaJ0ZGUCLNL4I21G/I
	 7AcOr9SiVuu5S4tOaJeMhBhzI8duOySevR0r3Ub7mySqDvmWWNra87/ZOVxAfBublQ5/V
	 fxjcDT6KqW4E4vw0K7lltPPfsdSzjo396sQWl37KVcMwuwXnlmYPEDHGNNG9d7MXvdKwt
	 B9ndS/dUC0sb04uP7dI4qorVy3f4cA8ZoGg7aj3jfE9S/aZgOtPgtWyKDNtPCdXxindlb
	 jl7ckcHWqhTmgrXxG2tOOT9Ev8LVJFAGbqhh7kirUzaomgdDT7O+jW3WHJcCBgG5WNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qMe2qcgVDeE/tvKXn1E6/VcoM/r++w1BZrneZnavi8E=;
	b=S4PIIYN3ordzrM77jz4arQ9DBF/m+W1fuU90eJO6JWXws9gO/6l2l/g4P9bU8eAIu9cl
	 PcUSTT1Fa6vfBA/Q5rzKUNGsmyC29UPbFJH9RqOwG0zvCbqDcRXsc1jCYcIgsC0s/T/EB
	 wiK5DSdrVBkNNDsp9ke8+WitiCWHj08Xg6PqXGDzoz90DYkRF82rNaMV0Hc8cWuayUzeb
	 HXZPGRZnPE++PoqxzufbEUyChC7JO3q2Eui/U2NNIp37sGhuL7xGMbz+9AOSeKIj6H8g5
	 zCrDEBelhZ057GmlnLp3Ai1tjAxwu97RaEkNsGc5U1GIO2wiB8Ij9KhDUUFwVRyIhzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=d+UQ5BAq;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A30606A32E
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A30606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=d+UQ5BAq
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so14990791fa.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579328; x=1798184128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qMe2qcgVDeE/tvKXn1E6/VcoM/r++w1BZrneZnavi8E=;
        b=d+UQ5BAqnlaJM++gTAfSIxsKNDCH8k6l2gouD/qH4537YdkO6EMpBaqkKnTI8KSjk6
         iG2OqmnfWx6AzC9pDX1CaoL9PKQHrQMFlNa6ZkdklGEhvEIR9dWs4P5QnWtmNVdspIVO
         sw0mtDp/dUWwuTq0v7YFWVLoxYslXpsObAl0I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579328; x=1798184128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qMe2qcgVDeE/tvKXn1E6/VcoM/r++w1BZrneZnavi8E=;
        b=2DQzG6B3HQVxIz6U8kzJBJRy4SFJhW1A9EPaHV4OOjsI5y89BAyy7drt7vYUG6TRJs
         Q7UsVtRMcktBMvxFUBxE3DaRTtJkwC8xZv/ZZ7ST012+QebPVW/YitJ/yWE5cBeCRsDJ
         qD3EyUoAcyHy8gTCB4FgGbE6ekrqj1PK8RXzrLsjFFsYubN4ACP9f5alcj8cSDqYrMrA
         oA5XBajEhSknG0drH/iN7ZD2v9wiMl/dpRiUKQvckrBZGEyNdmOKoX9plPmFiyZ2g7mH
         berNRB0ZuW4AEQm8jJ1T93OVoL2m5akYViQPTrU1ENaD8N/oSxy8Zv6VpnjMI11z7lO6
         KNQA==
X-Gm-Message-State: AB4q+uFwsghAEOU+2coriPxHjPodEBiG/AwDtww2gXLoYIF7k41cFtmN
	RZhJ23UDtSPfG6xZUoSVn13Y5qeCdLkFG9UkCGbcrZ+O1lTfkFGzV6un132QythvuF3V6CA9GE4
	CkMVa2ulStw==
X-Gm-Gg: AZFdTZc8fizfO9KUO6J97ovhBmhPu1DW3W8CqNXVVMQm0WQzkzzIKCk4DzV/0I5ZUql
	T+cH/0TaHUTDJVuFlBfgCJRSKaMUJTRvByy60p1BrsGvdPWKzI6yV5SLZArDR+ei0WvdAOigjo+
	lyOvUg0V3OUJUZn8uq2fQc1EzydqSUUgxtsT/qC7jmK7CsSAZm+iM5SO3+ZO9rKh0SHoMuMMnR7
	KJkUm1TWkT7v1K6oEcQXqClGviYxnnfb+5NeLipKR93cyUoadYEZp1974JiH7vhepwrluYDLECj
	DH5JGDYnYvjaXhtOo1D46Kbr8EqAGw0wl348Gbpi0bb3S1l8JKDSl5tp/nA3I/iNL5kXL/y68fc
	KZthviYe8XYfYHQ8fGHlYuBVqSXhMfxuFFADcYaMdaq88RUgGb9Gqb4k/hSsHtxF6deOqiV7DF7
	rbx2N8Er0J1jD2HcFUJw6byksBG93/naLUSrzP1F89pnewSFlrtoLODF0ikMxLOsFm8c4kT54CX
	Qo3k7hxKcf7wf6zxlhiBECO6gmLrrffOoIw5ipn28XvKPgINRTxaTVKkPuzD3J/6eQLcqiy5fFR
	k4AIArfCUEbmlcYimsZgbR7FCC8jsBTmXZwg0VGEBNJTpqu4xecuLo083pr/ofpQnSWsY558hmW
	cXoeC8EYK8j4LdY0xq5tOMRrajDzSFhrGG2cRn/Km+i3Z5ktWyqZVzRxD
X-Received: by 2002:a05:6512:3505:b0:5c3:7b2a:f83d with SMTP id 2adb3069b0e04-5c56cdd7724mr357650e87.47.1797579327527;
        Thu, 17 Dec 2026 23:35:27 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56d5ad75esm249976e87.35.2026.12.17.23.35.26
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:26 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 4/5] avrcp: Add Cover Art support to the target
Date: Fri, 18 Dec 2026 08:35:22 +0100
Message-ID: <20261218073523.2713073-5-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218073523.2713073-1-asbjorn@hanafjedle.net>
References: <20261218073523.2713073-1-asbjorn@hanafjedle.net>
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

When the Cover Art responder could be started, set the Cover Art
feature bit in the target record and add the responder's L2CAP PSM and
OBEX to its Additional Protocol Descriptor List.

Return the image handle of the current track (attribute 0x08) to a
controller connected to the responder, both when requested and when all
attributes are requested.

Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp-player.c |   8 +++
 profiles/audio/avrcp.c        | 132 +++++++++++++++++++++++++++-------
 profiles/audio/avrcp.h        |   1 +
 3 files changed, 116 insertions(+), 25 deletions(-)

diff --git a/profiles/audio/avrcp-player.c b/profiles/audio/avrcp-player.c
index 43db0dc45..9fe5d5240 100644
--- a/profiles/audio/avrcp-player.c
+++ b/profiles/audio/avrcp-player.c
@@ -75,6 +75,13 @@ static GList *lp_list_metadata(void *user_data)
 	return local_player_list_metadata(p->lp);
 }
 
+static const char *lp_get_cover_art(void *user_data)
+{
+	struct player_link *p = user_data;
+
+	return local_player_get_cover_art(p->lp);
+}
+
 static const char *lp_get_status(void *user_data)
 {
 	struct player_link *p = user_data;
@@ -145,6 +152,7 @@ static struct avrcp_player_cb avrcp_cb = {
 	.list_metadata = lp_list_metadata,
 	.get_uid = lp_get_uid,
 	.get_metadata = lp_get_metadata,
+	.get_cover_art = lp_get_cover_art,
 	.get_position = lp_get_position,
 	.get_duration = lp_get_duration,
 	.get_status = lp_get_status,
diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index 8e60ca670..e7eb70a07 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -53,6 +53,7 @@
 #include "avctp.h"
 #include "avrcp.h"
 #include "avrcp-parse.h"
+#include "avrcp-cover-art.h"
 #include "control.h"
 #include "media.h"
 #include "player.h"
@@ -198,6 +199,7 @@ struct avrcp_server {
 	uint32_t ct_record_id;
 	GSList *players;
 	GSList *sessions;
+	struct avrcp_cover_art *cover_art;
 };
 
 struct pending_pdu {
@@ -358,32 +360,61 @@ static void avrcp_register_notification(struct avrcp *session, uint8_t event);
 static GList *player_list_settings(struct avrcp_player *player);
 static void avrcp_get_play_status(struct avrcp *session);
 
-static void avrcp_browsing_record(sdp_record_t *record, sdp_data_t *version)
+static void avrcp_add_protos_record(sdp_record_t *record,
+					sdp_data_t *version, bool browsing,
+					uint16_t obex_psm)
 {
-	sdp_list_t *apseq;
-	uuid_t l2cap, avctp;
-	sdp_list_t *aproto, *proto[2];
-	sdp_data_t *psm;
+	sdp_list_t *aproto = NULL, *browsing_seq = NULL, *obex_seq = NULL;
+	sdp_list_t *browsing_proto[2] = { NULL, NULL };
+	sdp_list_t *obex_proto[2] = { NULL, NULL };
+	uuid_t l2cap, avctp, obex;
+	sdp_data_t *browsing_psm = NULL, *obex_psm_data = NULL;
 	uint16_t ap = AVCTP_BROWSING_PSM;
 
 	sdp_uuid16_create(&l2cap, L2CAP_UUID);
-	proto[0] = sdp_list_append(NULL, &l2cap);
-	psm = sdp_data_alloc(SDP_UINT16, &ap);
-	proto[0] = sdp_list_append(proto[0], psm);
-	apseq = sdp_list_append(NULL, proto[0]);
 
-	sdp_uuid16_create(&avctp, AVCTP_UUID);
-	proto[1] = sdp_list_append(NULL, &avctp);
-	proto[1] = sdp_list_append(proto[1], version);
-	apseq = sdp_list_append(apseq, proto[1]);
+	if (browsing) {
+		browsing_proto[0] = sdp_list_append(NULL, &l2cap);
+		browsing_psm = sdp_data_alloc(SDP_UINT16, &ap);
+		browsing_proto[0] = sdp_list_append(browsing_proto[0],
+								browsing_psm);
+		browsing_seq = sdp_list_append(NULL, browsing_proto[0]);
+
+		sdp_uuid16_create(&avctp, AVCTP_UUID);
+		browsing_proto[1] = sdp_list_append(NULL, &avctp);
+		browsing_proto[1] = sdp_list_append(browsing_proto[1],
+								version);
+		browsing_seq = sdp_list_append(browsing_seq,
+							browsing_proto[1]);
+
+		aproto = sdp_list_append(aproto, browsing_seq);
+	}
 
-	aproto = sdp_list_append(NULL, apseq);
-	sdp_set_add_access_protos(record, aproto);
+	/* Cover Art: L2CAP PSM of the BIP responder and OBEX */
+	if (obex_psm) {
+		obex_proto[0] = sdp_list_append(NULL, &l2cap);
+		obex_psm_data = sdp_data_alloc(SDP_UINT16, &obex_psm);
+		obex_proto[0] = sdp_list_append(obex_proto[0], obex_psm_data);
+		obex_seq = sdp_list_append(NULL, obex_proto[0]);
 
-	free(psm);
-	sdp_list_free(proto[0], NULL);
-	sdp_list_free(proto[1], NULL);
-	sdp_list_free(apseq, NULL);
+		sdp_uuid16_create(&obex, OBEX_UUID);
+		obex_proto[1] = sdp_list_append(NULL, &obex);
+		obex_seq = sdp_list_append(obex_seq, obex_proto[1]);
+
+		aproto = sdp_list_append(aproto, obex_seq);
+	}
+
+	if (aproto)
+		sdp_set_add_access_protos(record, aproto);
+
+	free(browsing_psm);
+	free(obex_psm_data);
+	sdp_list_free(browsing_proto[0], NULL);
+	sdp_list_free(browsing_proto[1], NULL);
+	sdp_list_free(obex_proto[0], NULL);
+	sdp_list_free(obex_proto[1], NULL);
+	sdp_list_free(browsing_seq, NULL);
+	sdp_list_free(obex_seq, NULL);
 	sdp_list_free(aproto, NULL);
 }
 
@@ -439,7 +470,7 @@ static sdp_record_t *avrcp_ct_record(bool browsing)
 	/* Additional Protocol Descriptor List */
 	if (browsing) {
 		feat |= AVRCP_FEATURE_BROWSING;
-		avrcp_browsing_record(record, version);
+		avrcp_add_protos_record(record, version, true, 0);
 	}
 
 	/* Bluetooth Profile Descriptor List */
@@ -466,7 +497,7 @@ static sdp_record_t *avrcp_ct_record(bool browsing)
 	return record;
 }
 
-static sdp_record_t *avrcp_tg_record(bool browsing)
+static sdp_record_t *avrcp_tg_record(bool browsing, uint16_t obex_psm)
 {
 	sdp_list_t *svclass_id, *pfseq, *apseq, *root;
 	uuid_t root_uuid, l2cap, avctp, avrtg;
@@ -512,10 +543,13 @@ static sdp_record_t *avrcp_tg_record(bool browsing)
 	sdp_set_access_protos(record, aproto_control);
 
 	/* Additional Protocol Descriptor List */
-	if (browsing) {
+	if (browsing)
 		feat |= AVRCP_FEATURE_BROWSING;
-		avrcp_browsing_record(record, version);
-	}
+
+	if (obex_psm)
+		feat |= AVRCP_FEATURE_TG_COVERT_ART;
+
+	avrcp_add_protos_record(record, version, browsing, obex_psm);
 
 	/* Bluetooth Profile Descriptor List */
 	sdp_uuid16_create(&profile[0].uuid, AV_REMOTE_PROFILE_ID);
@@ -877,11 +911,28 @@ static const char *metadata_to_str(uint32_t id)
 	return NULL;
 }
 
+static const char *player_get_img_handle(struct avrcp_player *player)
+{
+	const char *path;
+
+	if (!player || !player->cb->get_cover_art)
+		return NULL;
+
+	path = player->cb->get_cover_art(player->user_data);
+	if (!path)
+		return NULL;
+
+	return avrcp_cover_art_get_handle(player->server->cover_art, path);
+}
+
 static const char *player_get_metadata(struct avrcp_player *player,
 								uint32_t id)
 {
 	const char *key;
 
+	if (id == AVRCP_MEDIA_ATTRIBUTE_IMG_HANDLE)
+		return player_get_img_handle(player);
+
 	key = metadata_to_str(id);
 	if (key == NULL)
 		return NULL;
@@ -1215,6 +1266,16 @@ static GList *player_list_metadata(struct avrcp_player *player)
 	return attrs;
 }
 
+/*
+ * The image handle is only given to a controller connected to the Cover
+ * Art responder.
+ */
+static bool session_cover_art_connected(struct avrcp *session)
+{
+	return avrcp_cover_art_is_connected(session->server->cover_art,
+					device_get_address(session->dev));
+}
+
 static uint8_t avrcp_handle_get_element_attributes(struct avrcp *session,
 						struct avrcp_header *pdu,
 						uint8_t transaction)
@@ -1241,9 +1302,17 @@ static uint8_t avrcp_handle_get_element_attributes(struct avrcp *session,
 		 * title must be returned if there's a track selected.
 		 */
 		attr_ids = player_list_metadata(player);
+
+		if (session_cover_art_connected(session) &&
+					player_get_img_handle(player))
+			attr_ids = g_list_append(attr_ids, GUINT_TO_POINTER(
+					AVRCP_MEDIA_ATTRIBUTE_IMG_HANDLE));
+
 		len = g_list_length(attr_ids);
 	} else {
+		bool cover_art = session_cover_art_connected(session);
 		unsigned int i;
+
 		for (i = 0, len = 0, attr_ids = NULL; i < nattr; i++) {
 			uint32_t id;
 
@@ -1254,6 +1323,10 @@ static uint8_t avrcp_handle_get_element_attributes(struct avrcp *session,
 					id > AVRCP_MEDIA_ATTRIBUTE_LAST)
 				continue;
 
+			if (id == AVRCP_MEDIA_ATTRIBUTE_IMG_HANDLE &&
+								!cover_art)
+				continue;
+
 			len++;
 			attr_ids = g_list_prepend(attr_ids,
 							GUINT_TO_POINTER(id));
@@ -4643,6 +4716,8 @@ static struct avrcp_server *avrcp_server_register(struct btd_adapter *adapter)
 
 static void avrcp_server_unregister(struct avrcp_server *server)
 {
+	avrcp_cover_art_free(server->cover_art);
+
 	g_slist_free_full(server->sessions, g_free);
 	g_slist_free_full(server->players, player_destroy);
 
@@ -4939,6 +5014,9 @@ static void avrcp_target_server_remove(struct btd_profile *p,
 		server->tg_record_id = 0;
 	}
 
+	avrcp_cover_art_free(server->cover_art);
+	server->cover_art = NULL;
+
 	if (server->ct_record_id == 0)
 		avrcp_server_unregister(server);
 }
@@ -4960,7 +5038,11 @@ static int avrcp_target_server_probe(struct btd_profile *p,
 		return -EPROTONOSUPPORT;
 
 done:
-	record = avrcp_tg_record(server->browsing);
+	if (btd_opts.avrcp.cover_art && !server->cover_art)
+		server->cover_art = avrcp_cover_art_new(adapter);
+
+	record = avrcp_tg_record(server->browsing,
+				avrcp_cover_art_get_psm(server->cover_art));
 	if (!record) {
 		error("Unable to allocate new service record");
 		avrcp_target_server_remove(p, adapter);
diff --git a/profiles/audio/avrcp.h b/profiles/audio/avrcp.h
index 9f72c2ed4..7cc1c1ce9 100644
--- a/profiles/audio/avrcp.h
+++ b/profiles/audio/avrcp.h
@@ -73,6 +73,7 @@ struct avrcp_player_cb {
 	uint64_t (*get_uid)(void *user_data);
 	const char *(*get_metadata)(const char *key, void *user_data);
 	GList *(*list_metadata)(void *user_data);
+	const char *(*get_cover_art)(void *user_data);
 	const char *(*get_status)(void *user_data);
 	uint32_t (*get_position)(void *user_data);
 	uint32_t (*get_duration)(void *user_data);
-- 
2.53.0

