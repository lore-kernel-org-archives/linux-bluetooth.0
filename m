Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937133;
	b=r2uNIbLLgUg3o6/Mz5xruuvQTySIP0YnBOn3XfpNo18/K9MpYNQc5FkpSwiKeo4EnVqM
	 MihxyhHPLEZnSWUdLYdAN3MBX8YMjhgCzsPyOycvuMKp824JH533VNbDNimz/9jNt0y2E
	 5HRLuyzxnEdrzp2HaGakAgm37TmuZk5gr2aeWzer8bYpBmbamhW5WdprnwlPTeRFWrZqy
	 YOLVUALNd0lrPAEI+wBpTd+26OZgM9GTPQAudij8e/kLxrMkRGDMPae/vcoMxl0qlHKNt
	 pypCvwULsW8USBfNgY5y5JCP1uDs9500L1qx2w8UDodmkVC6tYHzJ9yWtD+uyaOaZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cdZaW+EythLx4YEnKm3dwHy4PgFIgF4yTIowY5u4VCU=;
	b=1TRTzfxNhMfrkWvYKYJwWOEHxxEJc9s9RTS0+5x4V+5hZlFdTqV5q1P+Pgx2G3K198Cf
	 Utmj+Kl5vWRXe6Ro9xQ47iAIm7laO5e3jWe7XTLAvAab9PNadl2KLd1BEdqg3O9SrKys6
	 CfKDeO7iU6aquZFUlN51YQaoXH2fosLAkykiUvjN7sTCuk0RsMlHYU9nq8FKHUG6Wuuph
	 aEeE5CGxOSalMXOLyYZrrWGPj7xlKm9kFNl3GWrLZ0NiExjwLuprh8scbPt5ReQSXKaX9
	 LlUpmDZALK6ySV5UsWL4AQMlynLSJqysl1ApffFH+OLTiTgnvT6tYNILDLwkzVRuomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Pm6R1A/C";
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA9D606A32D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA9D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pm6R1A/C
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f0394b923aso126186e0c.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937132; x=1797541932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cdZaW+EythLx4YEnKm3dwHy4PgFIgF4yTIowY5u4VCU=;
        b=Pm6R1A/CM4cbiMvBdEJXv/b4VoVidjvKkLANit2PHXJ+2JC+gBke8Uu3nf1F5UWu9L
         cD67XtrMPVR2HY4kvoFT+e2jQzelPtmUcU3wMLmUA7Q8m0eOwOtITFuf83dmZIUw8zdk
         3gZ3+VIl2J3/K7CEbtCjtKfa1lV3bzw8d+wnjaAxnolLkItKrDQqNXct180wzVtYHhA3
         BM7+/+Ln4QpfA1nd/WTK+nLOc1PTnfYFh3yNS0HpqJgq/RLdG6wQGb6n7L+JTBI4VJaR
         Q9xL8umxy2Ork/agRHgxOya/+Vnj4EzXLqgdwDdZZ5w+UYrpaQX5RHnZUJdjsG7neGIe
         gybw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937132; x=1797541932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cdZaW+EythLx4YEnKm3dwHy4PgFIgF4yTIowY5u4VCU=;
        b=GoxB244gy/iU1qnzcZa54hvjFPyMyanZDxTozY1oiAQOrIGsJ5RVaDyhNZawFydQoq
         eYicXLDzEwtYJeqGb4y0MuScR5CXqqDSfDRvRb/ODEtliU4PdX7xMizHZpAIE71osjOw
         v05Ql+LUNLre6nPqMj7Pn4Z5V/nmbCrWLsM9jkjEf52puUOE6WUAoCqLuQ7b8kH4rL/T
         aydLDGR9hV0ajg9+M+d6qtE9v0vMwDbdPpczUAqN1t9rJXtjFSspEqDP8FVY0W/PScEy
         ZjsS1FTYgxvgwI/pgRpfNxDQ+3VLa6fCjQHU2HvwdtE20wprsAleI3c2j7zVbS+mwV85
         xciA==
X-Gm-Message-State: AB4q+uF58rThgflVgLEyDX9K96c7OXs4Av8JawJHYBNhka8kn/ZGXwDQ
	zay0ybGk6wgPnWWLeOjESApqLaPM+2uG8R07/zg4AM8aB5480JEh2iiRqFrG0j/v
X-Gm-Gg: AZFdTZfJpSbixW0kXhlQ1hEojuk5VilDLZHDadcy8LJTeAXZy39eY9dC37S+W6W9L98
	yY8EmXeHFs4iR/HuNFdiTC3XljZZJXNLeSJD/2o/N92TMt54pNKd4uzFdQZJsIBQZfQ/VG1EmIq
	DHJWXvsIVLEtiQOVlWNtwulh2n+EZDAN/EOy7yaPQJU3XNYBWVQr0oExjBpNU0ylwvVC0BIuclo
	sTTycXTc+TM4pGbzO5WKocNOWC2I/l1UqEOLWVpmgVL6hr0E/9z9tKCZ8FAfDUNQrB4duzzy7hV
	OyEZFTElnQAUerknH//0eyHaErq9YOQeaQ3uB74W3d7ETBduHsmD05Zfp3jDOqoDifwxa8cvjQH
	T1wqE6K35BF1XAfkGRrYsT48L142YD+uCkjwWxmS4rz0F5e7jAQTK6ycC+GGxm57wT1Dflic6xd
	pRu6r5NveuG3MqRbXlIrcWN3EsgncY3OnFSG4pwKkY67uBw87viZutvK7JHE3OjbtUx+TQ0zija
	/Jy2gmBqb1cSm8kpW8m0SmMtUA9n+oiEjoLH7WAMwKAZVM/6B1ctho2Ka0ky4GjvOzh0Vt38HT9
	D7D1lbH1XDVDqR3lUt0SSQefE2RhGZ385EwOaq83z6BHGSnM5ozA7tDHrFIzMcJZA0zmYuPT+v5
	HdQNbuLfw8cOXjSKk+4XEYC+/yY/7xiXU12cPGJgWOI3/7MzLPy7Flf2xlkdCNJHiypac79JQNO
	E7
X-Received: by 2002:a05:6122:e469:b0:5f0:50f2:769e with SMTP id 71dfb90a1353d-5f067638ba7mr646171e0c.20.1796937132114;
        Thu, 10 Dec 2026 13:12:12 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.11
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:11 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 17/39] bap: Synchronize again to a lost broadcast
Date: Thu, 10 Dec 2026 16:11:25 -0500
Message-ID: <20261210211148.3821870-18-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

Once every stream of a Broadcast Source found autonomously was gone with
its BIG, the session was left as it was, so the sink did not synchronize
to the Broadcast Source again when it came back, e.g. after its stack
restarted.

Synchronize to its periodic advertising again, as when it was first
found, forgetting the BASE of the lost broadcast.

Assisted-by: OpenCode:claude-opus-5.5
---
 profiles/audio/bap.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/profiles/audio/bap.c b/profiles/audio/bap.c
index eff6217623c1..22a4d43fc4de 100644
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
@@ -3527,6 +3531,28 @@ static bool link_enabled(const void *data, const void *match_data)
 			bt_bap_stream_get_io(stream));
 }
 
+static gboolean bcast_resync(gpointer user_data)
+{
+	struct bap_data *data = user_data;
+
+	data->resync_id = 0;
+
+	/* Some streams were set up again meanwhile */
+	if (!queue_isempty(data->bcast_snks))
+		return FALSE;
+
+	DBG("Broadcast lost, synchronize again");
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
@@ -3551,6 +3577,18 @@ static void bap_state_bcast_sink(struct bt_bap_stream *stream,
 		/* Release stream if idle */
 		if (setup)
 			setup_free(setup);
+
+		/* Once every stream of a Broadcast Source found autonomously
+		 * is gone with the BIG, synchronize to it again, as it may
+		 * come back.
+		 */
+		if (old_state != BT_BAP_STREAM_STATE_STREAMING ||
+				!queue_isempty(data->bcast_snks) ||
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

