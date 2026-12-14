Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269601;
	b=dzZRz5W3QMCmcmmEUzAlv96z4rbFwaGSyUxjbxGDjLbWPu17K3oAVX8qtDeOXUEIICdS
	 E3ggLIfjWlfWE1iLNIoZgXR90u6qyY1dIfdLNQlnmXqW1OzT+y0K6NLlmtea+VOMoKbJG
	 IKddbUX8dPRj8gt+KEoucXu6TYTFSj+U9O8EITyG96rawfQFwO/STpMebPLZNm8WbM/UG
	 EiekijJK39zMXw3ftSgcV7oaSEMTQ0RGw4PFZFkFfO71VOJGX80PSBCuVWU3kiGD7zAss
	 s0AGNNlCoShX1bw7q5XbJDUJRFCkwIugPnN3AMHI4q5PQiOmEd0IDCI/hxiTAMcTDeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DVD5VkO95wpow623SU9rGu3sKFLQOAPZNPDA4oEWd5g=;
	b=BKYBYEifNtAaeb7m2dvt8GoYWoWOqTmWi0JEWNd7m0sm2rbuXYDuH1HRqE52vXcUUaWl
	 f+kGEPE9OluUiymmLT/3IQ/IqGL3zjEmF/A5GY88CPnHipQmUllXsRtGysUou5nqhEq3w
	 fRf5ipL3VtkxtNAXqlOjNhyCVGraUeYxrRBa8hNzXC1VtKbcX41SeXJOVgE6INjhe2zzE
	 UEKyaLulaELKWA8OBpzAwQv49FddgZkqj8odQpEbU8cgx01VDuVsRdHMV2OyvK/JOwRwu
	 2pe6am+ABHpit71ogPNK5LozVzIM4P+28rVxxGPcwzfkbKuSF3YA0f5ue0Na7WoEcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFzkuKVo;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4095606A689
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4095606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFzkuKVo
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db7f87b82aso812266137.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269599; x=1797874399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DVD5VkO95wpow623SU9rGu3sKFLQOAPZNPDA4oEWd5g=;
        b=LFzkuKVof3SWy6DWdzbq3DwhqdcvydAG9PipVz5dyHZn2g6w+B2eIEAIL5N8YMn2RU
         U+HtGccIVKxf+4e6fGb1DSUfSQAz8A7pGnY8RQ0HZBAnLtyz3JUJHmG2pX5zT3AhA3cg
         SxNggQmPaw6OOnepV3+06cuv/g0cYdphNB01JrvH2N1g4z07g2YqWytRCMKjcTmWwP30
         4C3o48mTVnrt8GR2AJaKP8IaBZ/TW42RWuNLtF5mRWtIryJPVKzl/Z9Xb2VAL3WtBiNO
         xAGD71a/FUnZXpskq9Rq6PGb60Mlo4AOU6UqW9xkfRh5TjqcPapFJ6vGuvKYkjyFE4yW
         yODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269599; x=1797874399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DVD5VkO95wpow623SU9rGu3sKFLQOAPZNPDA4oEWd5g=;
        b=qMJ4PhCJplF/e8PAd0x962ClPUZ6/f6/0LUv4w0HXD7/x/gcO7I9DbW6khCKf0y7Jd
         yyFgjsxgF6kg4b7bBmGrLgGSwVmyPMySnTuW6JrBJ3dfU0gz/7ntM9F6WpqDEXwbt3nd
         k1x0wTKxMKhmTSbnlmGhrH6uDWO7ar9zlKmza8ObK6z+LwEKZXPVRi3Afe6irx9bCCAg
         73OiBkKSqMAfaW6OfIpPMA4pn4WG0+SemSCljA3Xz1z3A0O6VDqTWLIvGrDSb0e9pR/1
         89aKjOclZHnk4hGtMXvE+eLB2GInfVUaqEKPi+NeoHfISU04CTOOUQlnu9D2YtQN2eQA
         UNIQ==
X-Gm-Message-State: AB4q+uG3pKX0xObuvJS6Z5A/7PeqsSP2HuRe7SIrO3oRbvOjI5iZhD6q
	2BWKMjjmcx9p4PdmTA9/7184qm448AocBYhYq5y1Z7G0siekMOFqTf2854zYfBYB
X-Gm-Gg: AZFdTZc5Pr6LG0EqN045ZNM8dhcpyVs6WK30Cq8yF7FJZuaOgwwP7s9GkyvoxNW92hV
	55wsYWRRmuwxeqX/ww/+IhNupB79cSyCu5ifthHUPyq4SgRQzTCsEZoUJNkOuhS5+giwUGnOwQs
	pISfAiQeKZE5U0tVYo9EohM38yXhi3j08KNLhBJLSBARzaQuBsUry/ES8ZovsUFuLaOg9VCDfOZ
	sZSdIZSgxueyw/KtMhM9oG/bR5MqJ7++RJ2Oo9jE1kkR0ysGYd/Ut6t2gvGInK2mKb8TJHy4STh
	dqjus3FCidA3/GzUHvPrQresoQfU1jqyrEMbw1tCND1Ek1SomcyVaWpeqEBx2hd2t77bG0Z1T2H
	aA5oYzyiU77kcPN9da1yyuUdOAb6sajmCxRXIcP0b15zixiawFgyHUtWt0+mRtg6gLsQmvgRPMJ
	+tbVWbEFw5X54aBkhSzhl1kNCVB8gKeq48k653BPBj7XkzXuMQWhm+kecTGT91G8jI5UExM0pD8
	8TzP7+vCBrKB7XIg+2wWg8lrQAwCvsY2JjdaOmgeld41XbZ62qmsnhT32TbivW86RlmGpPcLEC3
	Rq7B8opmGL4dgNj/nwdzS8jd7ySipF8ujSWKUzQD8ynp7UtGXkwgDuR9Mg+LrBatHnSaDELdEtv
	i+ntG84ZQruWHqKS99XxPiHRBiETd/FzHGP13AwatK0ezL6xESoi8QKU=
X-Received: by 2002:a05:6102:2921:b0:7a7:5355:7fb6 with SMTP id ada2fe7eead31-7db8e1c39f0mr3034409137.24.1797269598896;
        Mon, 14 Dec 2026 09:33:18 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.18
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:18 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 17/39] bap: Synchronize again to a lost broadcast
Date: Mon, 14 Dec 2026 12:32:32 -0500
Message-ID: <20261214173255.1070867-18-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

Once every selected stream of a Broadcast Source found autonomously was
gone with its BIG, the session was left as it was, so the sink did not
synchronize to the Broadcast Source again when it came back, e.g. after
its stack restarted.

Synchronize to its periodic advertising again, as when it was first
found, forgetting the BASE of the lost broadcast and the streams that
were not selected.

Assisted-by: OpenCode:claude-opus-5.5
---
 profiles/audio/bap.c | 52 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/profiles/audio/bap.c b/profiles/audio/bap.c
index eff6217623c1..361917c8334e 100644
--- a/profiles/audio/bap.c
+++ b/profiles/audio/bap.c
@@ -143,6 +143,7 @@ struct bap_data {
 	GIOChannel *listen_io;
 	bool pa_synced;
 	unsigned int pa_timer;
+	unsigned int resync_id;
 	unsigned int io_id;
 	unsigned int cig_update_id;
 	bool services_ready;
@@ -185,6 +186,9 @@ static void bap_data_free(struct bap_data *data)
 	if (data->pa_timer)
 		g_source_remove(data->pa_timer);
 
+	if (data->resync_id)
+		g_source_remove(data->resync_id);
+
 	if (data->listen_io) {
 		g_io_channel_shutdown(data->listen_io, TRUE, NULL);
 		g_io_channel_unref(data->listen_io);
@@ -3527,6 +3531,41 @@ static bool link_enabled(const void *data, const void *match_data)
 			bt_bap_stream_get_io(stream));
 }
 
+static bool setup_enabled(const void *data, const void *match_data)
+{
+	const struct bap_setup *setup = data;
+
+	return setup->stream && link_enabled(setup->stream, NULL);
+}
+
+static gboolean bcast_resync(gpointer user_data)
+{
+	struct bap_data *data = user_data;
+	struct queue *bcast_snks;
+
+	data->resync_id = 0;
+
+	/* Some streams were enabled again meanwhile */
+	if (queue_find(data->bcast_snks, setup_enabled, NULL))
+		return FALSE;
+
+	DBG("Broadcast lost, synchronize again");
+
+	/* The streams that were not selected are gone with the BIG */
+	bcast_snks = data->bcast_snks;
+	data->bcast_snks = queue_new();
+	queue_destroy(bcast_snks, setup_free);
+
+	/* Forget the BASE of the broadcast that was lost, and look for it
+	 * again, as when the Broadcast Source was first found.
+	 */
+	pa_sync_release(data);
+	bt_bap_bis_remove(data->bap);
+	pa_sync(data);
+
+	return FALSE;
+}
+
 static void bap_state_bcast_sink(struct bt_bap_stream *stream,
 				uint8_t old_state, uint8_t new_state,
 				void *user_data)
@@ -3551,6 +3590,19 @@ static void bap_state_bcast_sink(struct bt_bap_stream *stream,
 		/* Release stream if idle */
 		if (setup)
 			setup_free(setup);
+
+		/* Once every stream of a Broadcast Source found autonomously
+		 * is gone with the BIG, synchronize to it again, as it may
+		 * come back.
+		 */
+		if (old_state != BT_BAP_STREAM_STATE_STREAMING ||
+				queue_find(data->bcast_snks, setup_enabled,
+								NULL) ||
+				data->resync_id)
+			break;
+
+		if (btd_service_get_user_data(data->service) == data)
+			data->resync_id = g_idle_add(bcast_resync, data);
 		break;
 	case BT_BAP_STREAM_STATE_CONFIG:
 		if (!setup)
-- 
2.56.1

