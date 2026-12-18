Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579327;
	b=NJkNDRUXSiBs0N788P/y4oMJAw/BzbJQPM8FLyDoPDnqRtfeWjxIaF+OXzNJ2gR8cJot
	 /GH4lvdylMdjQoyFdDVCkMFjiNf45IwGZ8Nq5JJDtxeiSOhqRYi04LkK67foI1SgzDRcr
	 S1+XmmIupRZiUpJjt81QBffQs3JMhnFaZPdgsliTbGfrwrNHnLLWUkf1RERawJF3A/mF6
	 zyopItfrWKfDmdTkwOs9vZ9sjhOk6Xi9/89LlbGs3TLEnfAbt7ZSkRTG3mzlrmO8TZbtN
	 R9w+UW/m1a2XErkS16JRFKGvdWEjU2W46J3ZCx0x1nzETWmfnmQll7zsuH8ehArwN3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6HaSRb+D8y7PI3gxN9X8g8lodZ+p60zReg2kSLTLwXU=;
	b=mgD3qjzeGFKlmqBXTfI0AvOsBUPY2PNEOMBP6XQ8y6ZhQ9KyaAnFpJU1+5Fe0zoORiNZ
	 XVZ+KG3l2nBBuh/JMI2sXSJ0zwofqkSzO0DYbFbkgS8VJpui8jkuS9sJ2JwV5A3VB4sa9
	 KGDLKiGhSkhtTG4+sTrQoCwMRUGgVpW0hZUsqkQxSyRa9GCFJYeuEfTp1V3DeN5Lvu1Ii
	 wbTtAUW9LbCgtw4lMACZ2zs936qQsK4ttOyj0NRJBOhiR/VRhoEgZGqlyDQ2xuGUxYNfr
	 w+Fmd0nCJFugJgLa1eg2TK6k/bRwTrGTfcaCTmaaFhYj/ZfDYrJq8jE3I4SXqXX/D7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=BUPTZ78P;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6240F606A337
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6240F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=BUPTZ78P
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so1223303e87.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579326; x=1798184126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6HaSRb+D8y7PI3gxN9X8g8lodZ+p60zReg2kSLTLwXU=;
        b=BUPTZ78P1uo5baDSrVWNMk6j4hHGRYuPIZuAEHTiaRg2I4nEQ0TcVQJaeMyHlYBmLx
         OVUgddanWvbeBXkG5qKEsPEuDjmBWL4b28oVPa3NsN6E3QAvPmj2R079DLlB9BFCuE/O
         VKmwxzzIHsaOHmu0HllsvHchANMDwjWj6nP+w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579326; x=1798184126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6HaSRb+D8y7PI3gxN9X8g8lodZ+p60zReg2kSLTLwXU=;
        b=tMXRW6DH+Lj6MBvz84VrgprosmUuqC86MylJLGHeqq2WOS/AoCn5fDdjWdNkWVmSfu
         ZuAnm6M75myhUeNEejdYJMyA+NqUUlLPuV35n9BIK6eqA9TaD13GoY4FwrvMAil+Z+gA
         Ottn/l7ROw/WQtgxs8PzrjqazBIvUq0aTXog7vMnNB0ypP14rzjcY1+iwV05VJtvktH0
         3cE/CJaxYxBfmmgyA971DdRI2IPQ4jK+ih7K9DVzCOGs5XnuOa8PaHRTqN5GCQjvmxZC
         ZotK8frCc1Ocu4f0F0dEIdF6snkvfwkDnCJf9cattAtV0FA5VBMs2HNE+f27911Lo4kP
         eKlg==
X-Gm-Message-State: AB4q+uHn6uxALcXLlqSXPwRhw0lXzXYvZ6rvKRwkZygH4aG9i6nsisbi
	/u6v+Lx4CLmA3PqaJi/qeCjTRkFzAbCo16L3CfqU1JZvq6LYfra6m0S1lEGGYIoPmICW3bVPDOW
	Foo2FgMg4ww==
X-Gm-Gg: AZFdTZd0uacz6sljWmUYJLPyevnyBm/bZ+MvshGuCJqLTHclg331JO8VxvY54Mvk9mU
	Fs+AMQDg5nITcdT7CrtBsrRCsGUVOi9oB7CLYfF5+yxxAy/y6+cVdQ7PFIKhV1v5CK520EtmSR5
	HoCjSzfklakoOXtOAxJ8KGYahFJC4D41CC4LQJe2WiVxAs3uIZNe4daZUdycFsd7DQFS8cmxTnr
	cal8rPKnXFyeE3KuIOVkHssrRerg9KzORreDx+xnzYvTyqhu0CjHMeh7eJOnNpCyBSlDzGgVZbp
	z5T3gbpuzF+b0fm5TXJo4oAI8AlHq4CVvCK3PtJ8y6YgRswHLcFbH+Y/GUoaoeEz5tmV4gyr1i0
	SuOJmtd5eIQDSJo5Jtp5EVh7FNsIUwEZqUkffzk9b/fYioSS9IeZjsx/2KCGd0nCXWwLHKE9v1r
	9k6dAUgBetZshlAbq49T4DtQndZisvKUfdQdTk9jc1EfXC1BTDQrj1hZ3IK3s5Kcrvfi4XELdRs
	bIXqPsUJjEVUMLuAuMWvFawkS1YXm1FZNq4mlQ6w209r/rwoJ4VYof1a909hlI+g9519jnoPfLb
	eASwkrRKF0IvC/j8+5ELw3sB0gizswEmYGsaKjsdCnNaop7s1EhsnopzVEcTsd89Vm7jHeCQ0IE
	t4zHCGuJfORJlBvVHh6Fh98+Y2LESuogv+05WBqaH/pVIlD82MTEx3AY=
X-Received: by 2002:a05:6512:3416:b0:5c3:9774:82f8 with SMTP id 2adb3069b0e04-5c55af0a526mr1106456e87.35.1797579325653;
        Thu, 17 Dec 2026 23:35:25 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56d5ad75esm249976e87.35.2026.12.17.23.35.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:24 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 1/5] media: Parse mpris:artUrl of local players
Date: Fri, 18 Dec 2026 08:35:19 +0100
Message-ID: <20261218073523.2713073-2-asbjorn@hanafjedle.net>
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

