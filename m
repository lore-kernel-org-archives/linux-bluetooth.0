Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428310;
	b=ILH+0JjwqFG8vhsEJriVfZRNq+o3leEhkHvefTW9CGq8he/nHH7q0YXX+hHDtAc976aV
	 fTwJ2pcSEqygNvTuJOIzwAXNvQuOaxa/8OPk5UywflBKfo/nIVHS93OKRWAq7Qva1kMXF
	 fRIPlgR1S64QEfMcS4bkMPpaY9kNleE3dqe+OKdf/rNZNXtifvv1g8A1W4RKkuMMScHAm
	 K0Ppz6/qEHG+8iduHsXa1bZNtBv/NsMsJqMVXfa+T8KBoLP1LOmMbJpkYP1ZJUsBAHJJF
	 BtFt/1M/2dA56dpIPJlKesafsnkacpj2tqBke1IKfat9Zn8rlR4wgHNdKmHyLs8mN1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6HaSRb+D8y7PI3gxN9X8g8lodZ+p60zReg2kSLTLwXU=;
	b=CXl42ml4SESuDoBK7OvzwlaLgOg4mF9KUgIUXBObX/VGra9FbwcMdk2FC2Ixw2dgIhui
	 92lxYXuY5ilwRY6cIJQcfY1Ht4NiMF6QBFY+A1gJ2DUP93y0X5YKUP3THyAXPrOcnlb9Q
	 fN/Ff4XRbdYDqIquPfQMFaj7HU+EroJJzTAYOuxPX1jRvNppSC8ZKDFC4B/PV51a8DVtR
	 fRcvzcJ96dV2eeHqupD89TKvWlyGGdgW8k0n01YUaSyIGInwepe17diXXADQqRyHPD7F8
	 gwZtku5feC1FDveEaGW3Tk7/4ax9xKWRTKWu9lGIFxCjNHZ2VEqOr7HuGnC7fhi+3WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=Gah84j35;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558C4606A334
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 558C4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=Gah84j35
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso19141271fa.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428308; x=1798033108; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6HaSRb+D8y7PI3gxN9X8g8lodZ+p60zReg2kSLTLwXU=;
        b=Gah84j354ZNWbGV0IDvP6oVf1USudCjnu0UrJaeVDmk3Wg8th23kZEtiLXSSMp1UM2
         eeq3Q4R8zWcLPAWOOpPLzQhdgmydqZUFJ2M4ITCI9BliUsvR5Gs9K6GMSye/iHuzqMXh
         rIejuhJFsITx9bCrbZioA9r2lz8IDc2uJjIyM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428308; x=1798033108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6HaSRb+D8y7PI3gxN9X8g8lodZ+p60zReg2kSLTLwXU=;
        b=LZlj4YsYwoi0eBHSmXJWxucb5mdlyNmKPd8ABe9L7HOYO3MJc3gDzAnU19lIT1z9zF
         6FVjn/S6BTIkdy6Jghl7TLvaN6wwWCdFjG3JVMKQzNVRJDayx5pINcX4cdEz7AVsd56U
         GRO+ZP22+/o4AFwe5pvjSQWyooYHSboMdp73vAm9VxwlQcPCxBLeL3KXTvTyEBdIG3T4
         CB7ex/ruQoAL1N8xrvV39VNQlSaD6nNMAZZAnf+uLK32+PxyjMRALpn1u20AWZEZB0g4
         8xIQXR3cpxgmXok/jrehOa/6aMLW50LCxbsIa5GI7+CBIUyxtW8Dj6/IDfC8/XoGzID5
         vfmA==
X-Gm-Message-State: AB4q+uGY02T8LFI04SmYltmZG/Rw6ki6aXXUenDet4+Rh9UYUM66B0CK
	gZBh/h3sxIem/8Xm/rE45+HmvddM6eJbBfC0vNAntG682J1Cj7xTqNuRuhsxItYEJfa89nUrqvn
	9xCPqo/L13Q==
X-Gm-Gg: AZFdTZcTptoFp+1bHWFRzH+hu5vG7yjMzbSt8nmaf45BryanaKBEUKijFGX+R5pWuf9
	ANRCUaI1RYB2WwlM8CM5JfHPWf/uOMmhz6+qXmVqpFSir2K/v76AcuNxUyueUXPYO6w5npsD4nc
	t5joYLgdXMr4grrZq8YQOH2l+zHGi2ufTq6bDGY0DlxWnNY2hH8NIgxzR+N2dcXIlxtlFrKXpUx
	RQFyDg6zAal6II0F3+/2ck5QcsT3Ld+xpHEbnGho1K3oUQIrfcMKZTj82dbIL7tD5U4lBXQkgG3
	Oqzg69Kll7+SfLzCgUGq9Po5EgpO8NTPVyoE4iu1EsIKeuJB1L/fRPgLQwaUjTOMy70zzwD+4JU
	fYeaDO9Mck6XCls5KqKWZzkGPBuhb3twpOXXlXzwjNBIDO6riQj/fGOehBVlecX8ac2/NJxNAB0
	neiVEWz1psoUhprkcpaWzn9pgA49c4k/RNFeowPTOeCQx1VvVkOL2EHa+n/fHrd3VUPksbWOq2y
	+K4gA2q2QUUD5VS4J58Kcye8K4sIhfTODADi6jYls2WJSzzzPDBHdhaV/rwyrDeDm8AAI2f4Qup
	cqd6r4A/8QCL8tJK5ZQodl3FtWcfHnOQJFQ8o6mUa9x0859sSuWMOVPhWj3rrFk4WC0jFTppiUy
	6/plcvWXnWD0Gv5hCRPD0klwR+MAGgj7SEgXOWfam1dqW6SOlBuksUcs=
X-Received: by 2002:a05:6512:3991:b0:5c3:9936:bab2 with SMTP id 2adb3069b0e04-5c54dd46915mr625924e87.62.1797428308499;
        Wed, 16 Dec 2026 05:38:28 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5402723f6sm1219368e87.3.2026.12.16.05.38.28
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:28 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 1/5] media: Parse mpris:artUrl of local players
Date: Wed, 16 Dec 2026 14:38:22 +0100
Message-ID: <20261216133826.4013638-2-asbjorn@hanafjedle.net>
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

Keep the local file named by mpris:artUrl of a registered player as the
cover art of its current track, so that it can be served to remote
devices. Only file URIs of readable regular files are kept; any other
value is ignored without failing the rest of the metadata.

Assisted-by: Claude:claude-opus-5-5
---
 profiles/audio/media.c | 56 ++++++++++++++++++++++++++++++++++++++++++
 profiles/audio/media.h |  1 +
 2 files changed, 57 insertions(+)

diff --git a/profiles/audio/media.c b/profiles/audio/media.c
index f1c8906e4..15ae1032b 100644
--- a/profiles/audio/media.c
+++ b/profiles/audio/media.c
@@ -152,6 +152,7 @@ struct local_player {
 	char			*path;		/* Player object path */
 	GHashTable		*settings;	/* Player settings */
 	GHashTable		*track;		/* Player current track */
+	char			*cover_art;	/* Current track cover art */
 	guint			watch;
 	guint			properties_watch;
 	guint			seek_watch;
@@ -2182,6 +2183,7 @@ static void local_player_destroy(struct local_player *mp)
 		g_hash_table_unref(mp->settings);
 
 	g_timer_destroy(mp->timer);
+	g_free(mp->cover_art);
 	g_free(mp->sender);
 	g_free(mp->path);
 	g_free(mp->status);
@@ -2334,6 +2336,11 @@ const char *local_player_get_metadata(struct local_player *mp, const char *key)
 	return g_hash_table_lookup(mp->track, key);
 }
 
+const char *local_player_get_cover_art(struct local_player *mp)
+{
+	return mp->cover_art;
+}
+
 const char *local_player_get_status(struct local_player *mp)
 {
 	return mp->status;
@@ -2603,6 +2610,50 @@ static gboolean parse_int32_metadata(struct local_player *mp, const char *key,
 	return TRUE;
 }
 
+static void parse_art_url(struct local_player *mp, DBusMessageIter *iter)
+{
+	const char *url;
+	char *hostname = NULL;
+	char *path;
+
+	/* Cover art is optional: never fail the metadata because of it */
+	if (dbus_message_iter_get_arg_type(iter) != DBUS_TYPE_STRING) {
+		DBG("mpris:artUrl is not a string, ignoring");
+		return;
+	}
+
+	dbus_message_iter_get_basic(iter, &url);
+
+	path = g_filename_from_uri(url, &hostname, NULL);
+	if (!path) {
+		DBG("mpris:artUrl %s is not a file URI, ignoring", url);
+		return;
+	}
+
+	if (hostname && strcmp(hostname, "localhost")) {
+		DBG("mpris:artUrl %s is not local, ignoring", url);
+		goto fail;
+	}
+
+	if (!g_file_test(path, G_FILE_TEST_IS_REGULAR) ||
+						access(path, R_OK) < 0) {
+		DBG("mpris:artUrl %s is not a readable file, ignoring", url);
+		goto fail;
+	}
+
+	DBG("CoverArt=%s", path);
+
+	g_free(hostname);
+	g_free(mp->cover_art);
+	mp->cover_art = path;
+
+	return;
+
+fail:
+	g_free(hostname);
+	g_free(path);
+}
+
 static gboolean parse_player_metadata(struct local_player *mp,
 							DBusMessageIter *iter)
 {
@@ -2623,6 +2674,9 @@ static gboolean parse_player_metadata(struct local_player *mp,
 	mp->track = g_hash_table_new_full(g_str_hash, g_str_equal, g_free,
 								g_free);
 
+	g_free(mp->cover_art);
+	mp->cover_art = NULL;
+
 	while ((ctype = dbus_message_iter_get_arg_type(&dict)) !=
 							DBUS_TYPE_INVALID) {
 		DBusMessageIter entry;
@@ -2662,6 +2716,8 @@ static gboolean parse_player_metadata(struct local_player *mp,
 		} else if (strcasecmp(key, "xesam:trackNumber") == 0) {
 			if (!parse_int32_metadata(mp, "TrackNumber", &var))
 				return FALSE;
+		} else if (strcasecmp(key, "mpris:artUrl") == 0) {
+			parse_art_url(mp, &var);
 		} else
 			DBG("%s not supported, ignoring", key);
 
diff --git a/profiles/audio/media.h b/profiles/audio/media.h
index c20238f1a..d329de140 100644
--- a/profiles/audio/media.h
+++ b/profiles/audio/media.h
@@ -66,6 +66,7 @@ int local_player_set_setting(struct local_player *lp, const char *key,
 							const char *value);
 const char *local_player_get_metadata(struct local_player *lp, const char *key);
 GList *local_player_list_metadata(struct local_player *lp);
+const char *local_player_get_cover_art(struct local_player *lp);
 const char *local_player_get_status(struct local_player *lp);
 uint32_t local_player_get_position(struct local_player *lp);
 uint32_t local_player_get_duration(struct local_player *lp);
-- 
2.53.0

