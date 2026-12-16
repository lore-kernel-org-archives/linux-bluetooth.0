Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428311;
	b=3VSggOafjiNJieg0s1kPZ4SIrXa4PSFmmNdTjS0lXueCmQfYrI+yM2zygYnheQT1ItuR
	 Fcg9d2vngyDdd26/xBOmkBCNJdGoG5IZezW8BYbVNlopvTAJrPGHHB0qZhSnR9rsIasOj
	 9N0iyQXVyuiAqrdeTHGXMrQ7pEmAHbMyrO0sLqCEphj1+5oP3KwePiaWSdUqTPvyFhKYR
	 2ZMY+FzhRGp4nLWdDuepL9S8+sU18bi7Gve6Gteb97oMrGYDOb0vEtRgha4LNl65otE96
	 wQlwRtL8RCfl1ZoubVk44Jbym+FvdjGwBURt6W31AO3lYkcNNyjJfS+PM8wLnZHPwFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jVFsBhQRYgumG27gTGaMHz6WCBJOHttBNltGcz01JEc=;
	b=Vsb0C13ubLUx1MmcHoGd6e3Pnnj455In5i65HUUuCEgQsOqs/2NGD1RTvY0/oVtPzwhK
	 PiHMgM3ettRsJR7tMr1Fofug7gk9nifHfNGwT3aiMOKVaRQju3V1uhuQjrFiD0ElYj8Jv
	 DTxSqQm1CfrEjCGxDMkYBVHV8RfyNoCBIXTLyN0vertiRZCP5+UA+77E3ErFjBgxvzBHx
	 AjeTJLMINzmKfhW93zjV7TmzZfN9MUihiAKeSbMHUVYYWPwkQT5kXINyvKylMhh7nd8up
	 RxFtYLUWNTtpdNKk26G1yI41bpa7xiFCLBphI+Ky46dFDSutYxieC4TEGOeMnNtZKUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=LakTlFpC;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834B7606A332
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 13:38:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834B7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=LakTlFpC
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b04c79c9b6so324401fa.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 05:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797428310; x=1798033110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jVFsBhQRYgumG27gTGaMHz6WCBJOHttBNltGcz01JEc=;
        b=LakTlFpCOboX1akE7sHe1tYEkbYXwG/yDjrw/0qG/lGEPnSowWBZ8p5WLR+Qv8SM4o
         Vt6gc88gLRL+FIAcRelVKceYxO/jYj/UdMMMez5LaxcA3904JA+dFzx/8DpRjcSOo3H/
         hG14M+8lO12wbnDVh2PgIjaZlOM0f9bY7miKw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428310; x=1798033110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jVFsBhQRYgumG27gTGaMHz6WCBJOHttBNltGcz01JEc=;
        b=c9gkSFZy+hAe3MFviVYC0Beai9wR6eexKO9moRO8D2M2Ze/ThkfoPVWKQF81lQeNB8
         eCA2v/57FDvl48qUKRiJpr6GlseiG2QYIpt74DRZHpjXB8WisQj7Tz1PYaXBxuvyQr5B
         7isc+m+uSQLfUYFRJhKAk5ORLlLwvjdq8W96rw+9DAXtUmvTqAmz/H/Js6mnt1aPh0So
         XiOuFqCqN3G1MHUxzzw7Toy5/ehMNBTRDmszU4K01TzUm2SK+DJP0P0IM2Db/GuhPx59
         WwQxDu/viVmjAAkiPK9bF/Cfg1U6bFApd/qSjE+GFrhZqqc5J3VBuMb0MPpME8ktJEtO
         g9jQ==
X-Gm-Message-State: AB4q+uHLpFnt74Qpacj/MpQpMvO8rc7jABGFKkB7oqOnaSyjf82fvL4K
	7ot+Cz8cO6Wqm4F/Stywa/AJmvE6djnHTbhVLb4tQfmCkuphyDtF9ToTmQiT+wM+2oMpJJKmkso
	bh9xnNkQ60A==
X-Gm-Gg: AZFdTZfoNGMFHZ9cQQXTVSvUD8GsAs03wKBP3Ne382Vyko4PZdS8CofZY/pm2snMegI
	MjYPMAXBdOfERzmNs0MiWA9iN3UTWmThpQEm4LegwFq2T8d1cYjSl2JJEyNKDrxQb9PKX0MWuqR
	h2lyePAwScYXshTpEhfW/jQkEZ30VpgWQt8+G7qeFAUfbL7sm88mMCcteiDL/KxXPgahnxqlbUG
	rWeVkPV+GZDxga75l4xB3tnO6wfGdGy9Jfs0LpO8i1vtm+6KXuHcXgELeSTnGLYfaDn60d6AQOg
	CCFHnhOVlirpdhpz4Zzy+WrmUs7V8o8DWadeLXeldC0rBDyDZWpwcjiEVXGVHkOYUrCD4n9maoW
	VzFPlZw1yb+8zC9HR592yxn65CWjXg4rhsEuEHdjtxGgmn+t3pmmBy8peCTaLbxyjxrA5phIpF3
	C4HkGnKQl4uqbyQG9vPHp+mMkIfMCuMKy757LozC6A9yPJaAUq73nIz14tFOZxq/I5IHxceihL3
	mcuMwIrSHkODl1tnRBpJSSZSkniz24MhVC35mzw+KH0gXdPptNB1+OHzPQs8gu5kwIwiLiDI0+Q
	bKJrs0BgG62olPhb2M7ijuMK0xFJPKVdjdI5swcPsxxmXerxsq2szoTaNujXJEpN6JCoA9JdjhF
	oyC4GU+wFSbNE4SIfFD66rZhs8RUIDpUEvS2PAL6oEOj7s67ldVyxSiQ=
X-Received: by 2002:a05:6512:3f01:b0:5c3:549d:7cd4 with SMTP id 2adb3069b0e04-5c555587099mr1215e87.24.1797428309703;
        Wed, 16 Dec 2026 05:38:29 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5402723f6sm1219368e87.3.2026.12.16.05.38.28
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:38:28 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ 2/5] main.conf: Add CoverArt option to AVRCP section
Date: Wed, 16 Dec 2026 14:38:23 +0100
Message-ID: <20261216133826.4013638-3-asbjorn@hanafjedle.net>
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

Allow disabling the AVRCP target Cover Art feature, which is enabled by
default.

Assisted-by: Claude:claude-opus-5-5
---
 src/btd.h     | 1 +
 src/main.c    | 5 +++++
 src/main.conf | 5 +++++
 3 files changed, 11 insertions(+)

diff --git a/src/btd.h b/src/btd.h
index 45d107434..48a638272 100644
--- a/src/btd.h
+++ b/src/btd.h
@@ -125,6 +125,7 @@ struct btd_avdtp_opts {
 struct btd_avrcp_opts {
 	bool		volume_without_target;
 	bool		volume_category;
+	bool		cover_art;
 };
 
 struct btd_input_opts {
diff --git a/src/main.c b/src/main.c
index d7b878f69..0517bb31c 100644
--- a/src/main.c
+++ b/src/main.c
@@ -183,6 +183,7 @@ static const char *avdtp_options[] = {
 static const char *avrcp_options[] = {
 	"VolumeWithoutTarget",
 	"VolumeCategory",
+	"CoverArt",
 	NULL
 };
 
@@ -1407,6 +1408,9 @@ static void parse_avrcp(GKeyFile *config)
 	parse_config_bool(config, "AVRCP",
 		"VolumeCategory",
 		&btd_opts.avrcp.volume_category);
+	parse_config_bool(config, "AVRCP",
+		"CoverArt",
+		&btd_opts.avrcp.cover_art);
 }
 
 static void parse_input(GKeyFile *config)
@@ -1538,6 +1542,7 @@ static void init_defaults(void)
 
 	btd_opts.avrcp.volume_without_target = false;
 	btd_opts.avrcp.volume_category = true;
+	btd_opts.avrcp.cover_art = true;
 
 	btd_opts.input.long_report_map = true;
 
diff --git a/src/main.conf b/src/main.conf
index 063e68532..c1d09b3da 100644
--- a/src/main.conf
+++ b/src/main.conf
@@ -427,6 +427,11 @@
 # notifications.
 #VolumeCategory = true
 
+# Serve the cover art of local media players (mpris:artUrl pointing to a
+# local JPEG file) to remote AVRCP controllers over BIP (AVRCP 1.6 Cover
+# Art).
+#CoverArt = true
+
 [Input]
 # Accept HID over GATT Report Maps longer than the 512 octets an attribute
 # value may have, as exposed by some non-compliant devices, which other
-- 
2.53.0

