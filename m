Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005887;
	b=YO6JGhQFw6ripoTpnNCwU1FYIgJJiKT09kLmDeCqT1nezOpD1KK+y5TB09WBpSU0iGMm
	 fxbjQWAXmJMGuwBdjBY9ME4h6+eEmLBg97GVdzxwqKS1QreD4KY0CIZoDVoI++jXXmqyj
	 8gfA8ok7oy74q9GQprpRfTc0r2+yvXmxrGcykPnuAxV+OSZuHfXZyM24/FojNFEVa4BJL
	 89BvpNem2Wh0lgVX17ZOwOFeewQ+hbmBU6BKwCDrQ6NavlbhMurU01a3xAirtTtA1r9dQ
	 dG/ktg9o6cGcbGTBq1H8Sy+sDkUU1a0nBpfg3ovjLhyxI/70GShns1nuORI/UlV5tQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DVD5VkO95wpow623SU9rGu3sKFLQOAPZNPDA4oEWd5g=;
	b=aTZhlh12wQCLsRgPJHBJ9534z3hLcFb1CQnrwhC3INbdojkkGBN5DYbEG8eFoWJLz9g5
	 38fKXPbh7XKgfSu3MtkHwcW3AAH+9vsOtAvX7aY+0rIlzKRtpGmmLACsySYO5fjGf0szo
	 +QHeUErO2dLo+vzMYON4zMqRg3pv8yx26nFaemVoYBmum9HAQr+KNSEjVuKK2f73ZfWkD
	 iI6/6ho9yXlGCcFRLW9IaSDDTF3IjCgO+Cbmx2Tx7TLzyrgCUSj7b3RdAt0I5HiDpbRLd
	 B67TxL1uQiS/BtM7m1Wih7e5yFv55fbogArHdkbklBFG7XElLz8AiDfMsWZZ3JR2vfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoM9yCqW;
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7635C606A339
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7635C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoM9yCqW
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-98fea7e52b7so629022241.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005886; x=1797610686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DVD5VkO95wpow623SU9rGu3sKFLQOAPZNPDA4oEWd5g=;
        b=UoM9yCqWp4WR7/9AYI0K2+esGGhGqJ4/wGbjX+Z3eys0iTfzeg7B4G6bpjMDLw9130
         5ArE3Iu6hFaTsBxDqxPlJ0NLHT6P1YBKhzDmvoh8ppocajusuxCXkmI4todIv6iDQ/xl
         CmfEYl3Ewp88lqB5ZA/UVe6UHdsbJa5qt2AaKmi2cw8qt70cjfvPAkAz+KEFpeDUzzB9
         AOqZP66n063YPKDPAeLmCXz/bdtv/NVCVi2H226iByhd3p/iR/sPesE3iFPngFRiG8CH
         fFJK6NKnRLitlj16GrbYyh04esW4eyTHy3F2Cg15rx8fkgkgKxV9lXy6HjEeyti1VS0R
         pBqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005886; x=1797610686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DVD5VkO95wpow623SU9rGu3sKFLQOAPZNPDA4oEWd5g=;
        b=AMGwJCYwiprJt+QaF3q8trVraOlKwDK+INdwPfuzso2/DL03imIrejggHbMahhrI20
         QYI4JBKFataBQFFF/zJmyeIbE7YPYRbKO4uetiMJB2otf/89TCN9xHT03GpWOBZdaPRm
         voMeRCPpaPMyCjaSto9+mNNdO9wAtI0VMkl/Va162yiWiG7BVXLWtnorHnGygcjUVzj7
         McxkFFWMWdlv1NwPnrBScUC6fANQmJIR8DcdrAYvpdegFEYQDeyrnKIU/xGHotWdg70D
         JTYl5x+9FzfD6DVI1TNUuxFiQ9x4FDNlaC5FB/O1ldC5CvPo9m9y0/wnGtqjonKYlqMW
         vozw==
X-Gm-Message-State: AB4q+uEHo/w6cgy6iFGCUYU41Wu0nAhSwyS+ZdK1VNqlwzeslcQdkR3d
	W3D7NIJ8AyfFgN1yepN5XSIXdXrWFoTtnmIfs2Mj3T7hkOp/L/Bm5wDcHbNgLWbC
X-Gm-Gg: AZFdTZdF1iGcEzx2dR6GavA2PKxxOfk2MyFHQZFc7BsEHuTouIQ55SUmCPS+V3MqyYH
	Ep5xeFtPdDO4BdClhBTT69k73ryoXPXX+W4Ej4Senj3yyovzl1nTO4MW9Y6uzH/9hE6YLziH30n
	5Y3CNKDGNuw8ZrBAuu7OyxCakcE1WV2GVP3j/yd8W/fCJy++cKpZuD4RN4KwQRV5eE8EVfgXShU
	hW3GgolFMr0zY33H2YGvMc9q8aFItCzXkCo6ZpJxxJVrtPigiIIIqACG0I3ThXq48B4uyH9tweS
	MljFFSg/zkiKs24j1GkUfke610QUFE8Jfsv9FwRNuMyqBIiC6o31hJtSt3qajFFYNT4oMAj/ML3
	2efgj0TIT/H1A3fb9Xugn4Qxzc+cG9gYC/6UKEZZ1AHXJhqaMYX8MFOYpzEBCG2qW26r8q4TLak
	7Xs8gWoiB91BfZAuuBilBK1kX1FMZ4dcHmnbqub/lmXRKqksw5taEphcZjCktu4EuLTixnFMvFk
	Pvt36qreWQNr7GyJ1minQLxpKBxLRb0Z7bKWKm7KlAHny87t1LRuDAyXejWQ5uUf8pf0W7fGTYs
	X2mHEBT3r9j/b+rU+t3Q5cFNZmsed3C59efQwtm0a+p9cF5L9QLqSGUEu0jTpP1PNJA0ldA3EAs
	kvkBJHQ7RU9qP4FpFhzsSUSO9oiNjhbUOjwxUrMwKslLRVA8Wjpzw8VM=
X-Received: by 2002:a05:6102:4414:b0:7cc:26a8:e726 with SMTP id ada2fe7eead31-7db73327d7cmr2556213137.26.1797005886095;
        Fri, 11 Dec 2026 08:18:06 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.05
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:05 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 17/39] bap: Synchronize again to a lost broadcast
Date: Fri, 11 Dec 2026 11:17:21 -0500
Message-ID: <20261211161743.4125097-18-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

