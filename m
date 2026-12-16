Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428313;
	b=HX4XLED778sdXUISIHtusdY8Kxp77KWCtWd9iOOu1ODREEmGieJlq0vrae1abqlcE5BO
	 nm/G5UZqIFtg8NPONxPqO7/jyWm0wU/AcM2u7i3cEJSF/mpk2BdcmY/uf5FVSGXXmLJBq
	 1UrghH2D5WNUMu9qWjiu4e+hGPE45S43ByzShMi1QvNQd7tlM090HP7O0OLj7kW+WawlK
	 J3CMqS78fG6j5nvs9uUSbFkL8seG8JJQ7sumzFME/9j0THU9aVoqalQUjHp3s++XBXhcw
	 2CDE5vCU8oy4FHkPECNI5CTyJoUQ7y9m6ork15mQCuy9sgJiubdTUAyIa2fyYyYItVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qMe2qcgVDeE/tvKXn1E6/VcoM/r++w1BZrneZnavi8E=;
	b=Hme1se25k0uz4F626/2oM0q9Wozyjc6JuR/qDUu4aPHtVbiWcBdbfaDr1YZu0l0LSepV
	 x1KwA2aS4tOtTI7PfBTOVuirwPKipnYOAM4Fo2V733htFRsBXEITXjY4jGsc4dYf/L1i7
	 Lv6N7QTBVgZf3d5HMr+7vj74ALo8YHvcns6kbGLsjFFiLfqSDQi1ftY3ix/NbbB+Le61b
	 cpSJ3gmZOv0TlzSRSnMrRct1WJ1hHVbebTRjhBg82VrvqfGaFjUjfCmYkBzWvxR6agma5
	 ZIu2zK+S3dX6Pz76mJV1P8uqGQjiP/67YbFkLIzB6UbBaMkKSUlEUTqpXOgnSJts9zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=P90DMbBL;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE63E606A326
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE63E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=P90DMbBL
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so1292883e87.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428311; x=1798033111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qMe2qcgVDeE/tvKXn1E6/VcoM/r++w1BZrneZnavi8E=;
        b=P90DMbBLmq5aMPz0aibD2q0TPZo0Uz5BTn9JQmJYnWTg8IVRhuMf77wbMQAy8/1Iqx
         XjQ80x2QrTdNHC8TcUcMl3HcaOwOoEFHMR1hPwYJ1kw6Larmxnguw593t3KlQSyBDbyQ
         0tEo6tlUd0mxBZQdFKjC5xt5jIynX+0+775Ac=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428311; x=1798033111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qMe2qcgVDeE/tvKXn1E6/VcoM/r++w1BZrneZnavi8E=;
        b=zjmpESzZayLUzAwoJ3Hrv5sFYaCFesHfDSVDLf6rVL8ryQV8xGIfJKnpF1T7CurWVk
         2mZdlKez45Q3M2EIL0uJ2oK1j1uSPKP4uemRaNfbQTP5ZWolja0fBpZZGk8UiG+4ghOl
         Z5SZdwC0vW7Zh5qiO+1S2wdZTVY0iAdQJjcJQQpv6EzUvTppQZVMAAHDbsy35GbDVJ/6
         RHoelQmwHM6LhvxsmwXkYOnNX7RDmgoFq5L6SkGo28/CMG5Z3eqllRzGxHjHMpIMiXa8
         YvY5zV1z+dS0myk6ObrS9VprieGv2PI4r+vpy2XGGflh8/8MP9qz4ooiDqFL3mkcgKAT
         C35w==
X-Gm-Message-State: AB4q+uGjj4OaaNoplfTw+Z2qCWW31Niw6nKtf8n6vqt6lwrOfSKiE7UY
	HvREIysoW8pHr0gTdqE4s3yNdjO2C7vC5sSIv4LA7/5BTMl4bAwYBf7b2QIBscwCLoX0qrPNWuX
	TTBwtntCe5Q==
X-Gm-Gg: AZFdTZc1zrEHX7Njoe93Db2wCXhjGMuXg5AU4lhviQIOyu9IAJ68BXFzFB2PHHG2GJJ
	8NtOZ7yIKIYcB/hZRHdsxdC5OFNyCIquFDstWRfoxjeJ7KtUlz6uU0Om6Af50Zkyd8rlxzm27wX
	mMB1iTzqv6dAWokbljJl3cykGhEdhNjugsPtUsY1nNFvmtKqc+iuI9BviBNdb2D2si2tSO+BQ9l
	omoPSv+hgrazWrib2YwZAyHv669aYoHjzYe4fu4QOQ2t/F6OPi2JtAABbSy+w5DM6lD1KuFe+NH
	k0br/IS5iYs9huzVFESYDO196VHZ6/rP7zped3Eps3R5IVgGoFI0dhCPnU7G+fHt0XObnNbqEKE
	mLF5EdcbGwRGUHGCVUqi4jcxtoi5MwXqqbSXP2yQFXlOZNg2olWn6Uxt+Pr+WUZ5EItNQ68HJnE
	sJ3IE5gX/R0Y8VH83TIIzhZr6oLTI53ZqfvcCh4XY9B7JX2C8ttP90vwoUmjCwYnko5UrP5UgB2
	VO+cg/isaUyTMyCrJx9eBSTYZgRYwSDa37unvZriqO0PsWG3E5CEanqam90VDjmB6rjVWfOumWh
	6AwYWZ13d0xmbq2evE/Xx82d6rEMwpjZQaXJrHs6iwKR8Jnik94+E0O6/UUCh9U++ewafGNvTBN
	W1QWiW1hZQr7XbugNWdjGmtjQlUrNApUcKxmAfcVWd+hK/lKrc+ugGoU=
X-Received: by 2002:a05:6512:2511:b0:5c0:46a:af07 with SMTP id 2adb3069b0e04-5c54bede1d0mr833155e87.24.1797428310889;
        Wed, 16 Dec 2026 05:38:30 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5402723f6sm1219368e87.3.2026.12.16.05.38.30
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:30 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 4/5] avrcp: Add Cover Art support to the target
Date: Wed, 16 Dec 2026 14:38:25 +0100
Message-ID: <20261216133826.4013638-5-asbjorn@hanafjedle.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216133826.4013638-1-asbjorn@hanafjedle.net>
References: <20261216133826.4013638-1-asbjorn@hanafjedle.net>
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

