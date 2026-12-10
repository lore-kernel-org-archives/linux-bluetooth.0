Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898759;
	b=h8Wdim1oAhHd8jGcyKsK1IJhvAArwa1a767eRU3oNWGNbySw2yoViX+bFT5Fj0wQS4lU
	 bguNBxQ4P+19VwGKyeyO3mVMMU+dNzw4FzPkev68fmYOBeD0OWQP+pObQnqkW/xM6YhuJ
	 KHvCm1GFVYakRTYaCYt2YSQn9kdmRLyaXm+5nmzQBSRCHfaz9gagos1aaM7MpWConGo8g
	 KnPj4aggIAgpy5ccgZPrIpxzK9lLscyucNOC+oReZR1ws3nbzuO82ZtIgDWslzoqj0yAS
	 HILbSUiR5jlxmuat/cOJqSebg4O0p559UD5VnVyl+gmYZzeWULzFnopDhrHguLBKjrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KCRm9N3OzOoWDRKoumi9gwY5B9DaVHlGBnQFFDufRoI=;
	b=uFQ61XNtqBrHUcQPnDBcL8rrQ+2WrSmdI14DNtw73MjoiPDR0xurlYYa8oAUkDTjPqOm
	 7Iv6JjG+9pWGWs+dbMt2uu6chnsApagMn5k7bANtL8Zo9zZ6VWxR8Vgxsq66UCZtx7yL9
	 RaR+AiULwKFjX1pbzovc0WGRjIoX64GPWrZHeoxdxhwg0pejkLj1chL8CCINMXw5Vqt53
	 /+Y2GLo2lcF15gxwb5FXwfPXf34axhvUq6B0dT1IPUXGyCRjQlmibUeP/5vJZnniJ7oO5
	 Y3iIi34P+N8iFAIOrF/Gspag5zrWiaFdPHA3q9rlysOmtFkSLKAKUCFx3E2iMfR1Uzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=streamunlimited.com;
	spf=pass smtp.mailfrom=streamunlimited.com;
	dkim=pass header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=DVAyOB81;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E2CB606A32F
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 10:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E2CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=streamunlimited.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=streamunlimited.com header.i=@streamunlimited.com header.a=rsa-sha256 header.s=google header.b=DVAyOB81
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1532824f8f.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 02:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=streamunlimited.com; s=google; t=1796898758; x=1797503558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KCRm9N3OzOoWDRKoumi9gwY5B9DaVHlGBnQFFDufRoI=;
        b=DVAyOB81Gtm0Ux9qxSwBBgZMKaJHfo5OQWWlfr7xoaX/OPkUDS8Q0DVHA7Ii1SMhnx
         KUjTIS1eB3A9DpIdFp5eAByQCcCqzEVATReqsxb6uAmrJ7tqt7UG1RI/oub7RGtF5EhI
         u2Mukbv99zsONH974vNcOUrb/LGMidxLuk7sk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898758; x=1797503558;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KCRm9N3OzOoWDRKoumi9gwY5B9DaVHlGBnQFFDufRoI=;
        b=rf1iw2yI6aRT4nbLxVQ+iONBi2UTN6mQWVK7zmlPX7AwUY4xRFB8ctgSmSjLWP5d7e
         yiWji0QS+nsvZEAWAq//GSd8wJSGPlzSxKSTS8bduleHZ8PJJENUm4Zw21f/00ivGFNX
         WFO9dJ3wfO6DKeIRSXUdi2qmaf4twY1NdKpyodEuJjxlbSuI7vYxJ/3ab1rPmSmBB19Q
         uYjHVGgatRQJht1SY5MVb4GQxN70BgH7PQxhCnSUnRkw+NgT1mVcZfmL5aMei7RyhJdP
         3V4zkGmh+Djy4qaLjlHSyKlsPOHkRCZDGTuKwLh4mUcfQ8DLGti2XYJKJtl9dRQkIBJn
         qGEg==
X-Gm-Message-State: AB4q+uGLOOHg78A87M44EmgydiZ9Z5pnHtwFx3ozQiOxoLmDOlNXJul0
	sEqO1F9iLEidYaqwM6NwviJeAFNcL04nwgGVezFBhtvXML7+8h70q7WjWIGO/3/YERzPllMXKCQ
	9L6Bxxtk=
X-Gm-Gg: AZFdTZdX2tMjew1Ay6/XL7LMCMnpg92mahnELOFyelHhyonSq67FI95yDIyEZTYg7vb
	hm0nmzijXrOnzh2bxB0EPuNJZCB3pSgbMreak1L2887oQMxRY1iKrDeXI5zOcJgZZyBlOQ6nmAk
	Jy0WOBVa3KEYGFZg9Lu8JEwnPQ7bnWr+js7mRiJ1MS890q7qz8xKcgdAvrAidXlrDytiFQBZ0wD
	5JNK+Y43kA+3dmFsB9ogKCpgLDVVFEHhROAbRrZr/HEawAoWzzJxqDabYiSQid2DuSgYhxC07tR
	YVrEp9PQ0oluA5PLHEz73kn/1i4u86yYrtR9ubIk1MwLysBP236lwcEyLA8M4mtAAv8/jXsct+r
	sQ+vLGnXLHfOIDvlwz8mXPCvNSyT/1nQv2grEXM7kgG501JOl2jLR1/jJDD46j1qbRAIcO/aLJR
	N51HA79LBwPdXgayWjK0SFrXyXByp44fsy4aXOMQ6pxdiG2wdv7nwLPWDMbwptcayczCOR8A7vi
	nFRpLyNLkQU8QDnNuSpoct1dr1ojyD0jVlvm+1QoJgCvV4R7hkdabDbC8yY8+HoPu1sph76ru0s
	FlKTniiB97CWoWcLHL8wYk5Gcwxjxqf1bR3x8f8qFABvne+LzA==
X-Received: by 2002:a5d:5d04:0:b0:48e:5d33:da5c with SMTP id ffacd0b85a97d-4e03f9b972emr7915041f8f.1.1796898757705;
        Thu, 10 Dec 2026 02:32:37 -0800 (PST)
Received: from SMI-ubuntu.sueba ([2a01:390:0:101:8996:de84:bbe9:eb7f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm12773723f8f.5.2026.12.10.02.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:32:37 -0800 (PST)
From: Simon Mikuda <simon.mikuda@streamunlimited.com>
To: linux-bluetooth@vger.kernel.org
Cc: Simon Mikuda <simon.mikuda@streamunlimited.com>
Subject: [PATCH BlueZ v5 08/10] avrcp: Fix NumberOfItems set from a reply for another folder
Date: Thu, 10 Dec 2026 11:32:22 +0100
Message-ID: <20261210103224.491173-9-simon.mikuda@streamunlimited.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
References: <20261210103224.491173-1-simon.mikuda@streamunlimited.com>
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

The GetTotalNumberOfItems reply does not say which folder it counts, and
the client may change folder or player before it arrives. The reply then
sets NumberOfItems of whichever folder is current by then.

To reproduce, change folder to /Filesystem, to another folder and back
to /Filesystem before the replies arrive: the reply for the other folder
sets NumberOfItems of /Filesystem.

Keep the player and directory path each request was sent for, and drop
the reply when that directory is no longer the player's current folder.

Fixes: f17d3a2c3b0d ("audio/avrcp: Add support for GetTotalNumberOfItems")
Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/avrcp.c   | 72 ++++++++++++++++++++++++++++++++--------
 profiles/audio/player.c  |  6 ++--
 profiles/audio/player.h  |  1 +
 unit/test-media-player.c |  9 +++--
 4 files changed, 69 insertions(+), 19 deletions(-)

diff --git a/profiles/audio/avrcp.c b/profiles/audio/avrcp.c
index b81a4dc7e..4da2f18dc 100644
--- a/profiles/audio/avrcp.c
+++ b/profiles/audio/avrcp.c
@@ -265,6 +265,13 @@ struct avrcp {
 	uint8_t transaction;
 	struct pending_pdu *pending_pdu;
 	unsigned int svc_complete_id;
+	GSList *total_items_reqs;
+};
+
+struct total_items_req {
+	struct avrcp *session;
+	struct avrcp_player *player;
+	char *dir_path;
 };
 
 struct passthrough_handler {
@@ -3559,50 +3566,66 @@ static int ct_add_to_nowplaying(struct media_player *mp, const char *name,
 	return 0;
 }
 
+static void total_items_req_free(void *data)
+{
+	struct total_items_req *req = data;
+
+	g_free(req->dir_path);
+	g_free(req);
+}
+
 static gboolean avrcp_get_total_numberofitems_rsp(struct avctp *conn,
 					uint8_t *operands, size_t operand_count,
 					void *user_data)
 {
 	struct iovec iov = { operands, operand_count };
-	struct avrcp *session = user_data;
-	struct avrcp_player *player = session->controller->player;
-	struct media_player *mp = player->user_data;
+	struct total_items_req *req = user_data;
+	struct avrcp *session = req->session;
+	struct avrcp_player *player = req->player;
 	uint32_t num_of_items = 0;
 	uint16_t uid_counter;
 	uint8_t status;
 
-	if (operands == NULL)
-		return FALSE;
+	session->total_items_reqs = g_slist_remove(session->total_items_reqs,
+									req);
+
+	if (!operands || !g_slist_find(session->controller->players, player))
+		goto free;
 
 	if (!avrcp_pull_browsing_header(&iov) ||
 			!util_iov_pull_u8(&iov, &status))
-		return FALSE;
+		goto free;
 
 	if (status == AVRCP_STATUS_OUT_OF_BOUNDS)
 		goto done;
 
 	if (status != AVRCP_STATUS_SUCCESS)
-		return FALSE;
+		goto free;
 
 	if (!util_iov_pull_be16(&iov, &uid_counter) ||
 			!util_iov_pull_be32(&iov, &num_of_items))
-		return FALSE;
+		goto free;
 
 	player->uid_counter = uid_counter;
 
 	if (!num_of_items)
-		return FALSE;
+		goto free;
 
 done:
-	media_player_total_items_complete(mp, num_of_items);
+	media_player_total_items_complete(player->user_data, req->dir_path,
+							num_of_items);
+free:
+	total_items_req_free(req);
 	return FALSE;
 }
 
-static void avrcp_get_total_numberofitems(struct avrcp *session)
+static void avrcp_get_total_numberofitems(struct avrcp *session,
+							const char *dir_path)
 {
 	uint8_t buf[AVRCP_BROWSING_HEADER_LENGTH + 1];
 	struct avrcp_player *player = session->controller->player;
 	struct avrcp_browsing_header *pdu = (void *) buf;
+	struct total_items_req *req;
 
 	memset(buf, 0, sizeof(buf));
 
@@ -3611,8 +3634,20 @@ static void avrcp_get_total_numberofitems(struct avrcp *session)
 
 	pdu->params[0] = player->scope;
 
-	avctp_send_browsing_req(session->conn, buf, sizeof(buf),
-				avrcp_get_total_numberofitems_rsp, session);
+	/* The player and its folder may change before the reply */
+	req = g_new0(struct total_items_req, 1);
+	req->session = session;
+	req->player = player;
+	req->dir_path = g_strdup(dir_path);
+
+	if (avctp_send_browsing_req(session->conn, buf, sizeof(buf),
+				avrcp_get_total_numberofitems_rsp, req) < 0) {
+		total_items_req_free(req);
+		return;
+	}
+
+	session->total_items_reqs = g_slist_prepend(session->total_items_reqs,
+									req);
 }
 
 static int ct_get_total_numberofitems(struct media_player *mp, const char *name,
@@ -3636,7 +3671,7 @@ static int ct_get_total_numberofitems(struct media_player *mp, const char *name,
 	else
 		player->scope = 0x01;
 
-	avrcp_get_total_numberofitems(session);
+	avrcp_get_total_numberofitems(session, name);
 
 	return 0;
 }
@@ -4557,6 +4592,8 @@ static void session_destroy(struct avrcp *session, int err)
 	if (session->position_timer > 0)
 		timeout_remove(session->position_timer);
 
+	g_slist_free_full(session->total_items_reqs, total_items_req_free);
+
 	if (session->controller != NULL)
 		controller_destroy(session);
 
@@ -4619,6 +4656,13 @@ static void state_changed(struct btd_device *device, avctp_state_t old_state,
 
 		break;
 	case AVCTP_STATE_CONNECTED:
+		/* AVCTP drops the requests of a closed browsing channel */
+		if (session && old_state == AVCTP_STATE_BROWSING_CONNECTED) {
+			g_slist_free_full(session->total_items_reqs,
+							total_items_req_free);
+			session->total_items_reqs = NULL;
+		}
+
 		if (session == NULL || session->control_id > 0)
 			break;
 
diff --git a/profiles/audio/player.c b/profiles/audio/player.c
index 07f4d4f78..9802e52bb 100644
--- a/profiles/audio/player.c
+++ b/profiles/audio/player.c
@@ -758,11 +758,13 @@ done:
 }
 
 void media_player_total_items_complete(struct media_player *mp,
-							uint32_t num_of_items)
+						const char *dir_path,
+						uint32_t num_of_items)
 {
 	struct media_folder *folder = mp->scope;
 
-	if (folder == NULL)
+	/* The scope may have changed while the request was in flight */
+	if (folder == NULL || g_strcmp0(folder->item->name, dir_path) != 0)
 		return;
 
 	if (folder->number_of_items != num_of_items) {
diff --git a/profiles/audio/player.h b/profiles/audio/player.h
index dcd7df286..ee8c40a67 100644
--- a/profiles/audio/player.h
+++ b/profiles/audio/player.h
@@ -108,6 +108,7 @@ void media_player_change_folder_complete(struct media_player *player,
 						int ret);
 void media_player_search_complete(struct media_player *mp, int ret);
 void media_player_total_items_complete(struct media_player *mp,
+						const char *dir_path,
 						uint32_t num_of_items);
 
 void media_player_set_callbacks(struct media_player *mp,
diff --git a/unit/test-media-player.c b/unit/test-media-player.c
index ef2d5dff3..ba10e5175 100644
--- a/unit/test-media-player.c
+++ b/unit/test-media-player.c
@@ -142,10 +142,12 @@ static void number_of_items_reply(DBusPendingCall *call, void *user_data);
 
 static gboolean complete_total_items(gpointer user_data)
 {
+	const char *dir_path = user_data;
+
 	if (context == NULL)
 		return FALSE;
 
-	media_player_total_items_complete(context->mp, TOTAL_ITEMS);
+	media_player_total_items_complete(context->mp, dir_path, TOTAL_ITEMS);
 
 	call_get_number_of_items(&context->pending2, number_of_items_reply);
 
@@ -158,7 +160,7 @@ static int test_search(struct media_player *mp, const char *string,
 	return 0;
 }
 
-static int test_total_items(struct media_player *mp, const char *name,
+static int test_total_items(struct media_player *mp, const char *dir_path,
 							void *user_data)
 {
 	struct context *ctx = user_data;
@@ -166,7 +168,8 @@ static int test_total_items(struct media_player *mp, const char *name,
 	ctx->total_items_calls++;
 
 	if (ctx->check_total_items)
-		g_idle_add(complete_total_items, NULL);
+		g_idle_add_full(G_PRIORITY_DEFAULT_IDLE, complete_total_items,
+						g_strdup(dir_path), g_free);
 
 	return 0;
 }
-- 
2.43.0

