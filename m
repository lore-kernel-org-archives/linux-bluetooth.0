Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579328;
	b=XW6YVWqufM0qJFi0hQxjO1BP+8BdIWqtd9F+bIxNs25Ovv8iu4X5DB9SmH3QJ4BbPmyE
	 Ok86MBedSgEKIMpM0ycLrkAnXADmKz6IJzdV0MSY208PFQI+FYFis8jzA3RmGrYn4gND9
	 Tr3y5xRdLGMAXRKQEQzxihmAjMrTrdz3PiKPkULlOhdKsmvwV9juCeYX5o7XeVlmzL6yz
	 2WRbGpH9lm9QrEnvo4Xmzwkbg4kTfZRzDgsuBTkRxO6SVO84xHtgxjXxa/187O7eqV5Rj
	 c0m/c0ORkKCRF1c43TA0NonoNp5CM/NIVL0iMTNGYdhYm9JwFX26FBpbnc5iUTqgJTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jVFsBhQRYgumG27gTGaMHz6WCBJOHttBNltGcz01JEc=;
	b=3n8JfsPo6zrYZx1WybHJBkskprDVCGl5cmH6WkkkpMvP68vTQU9eCizjC71Px9d442ZM
	 Qy/J+Rqk0KMBy8qQHxBpMUNhCgIW6ER6BD7KNqA+upUtuDUVB/hPVeUkNedokf0rXOPBg
	 QZM32JHl7FPhgREWeY0tnwTNbshmzuwVCgDXRsIgaIk/e/qIDIjDt9WuJdVToxKHSVfMZ
	 kTUJZzNDf73iQxkR6gByq9cUMRygbH7+WHHIHkya/7wm+/sB7IWx9ufJvU5qSwqTxM8PM
	 g1afOsDCHUoPgFLdHAtN9btzQ0xkIxXfM9+4nVoX/GtXzPf023tvYfl/x2fvE44nqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hanafjedle.net;
	spf=pass smtp.mailfrom=hanafjedle.net;
	dkim=pass header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=OvX9m0Ha;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF30C606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 07:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF30C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hanafjedle.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=hanafjedle.net header.i=@hanafjedle.net header.a=rsa-sha256 header.s=google header.b=OvX9m0Ha
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3bc37829faeso9595241fa.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 23:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hanafjedle.net; s=google; t=1797579326; x=1798184126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jVFsBhQRYgumG27gTGaMHz6WCBJOHttBNltGcz01JEc=;
        b=OvX9m0HatTCzYR3Rwad9TG1eIWWn4yS+bALwOzXtfuSPYmwG1MA7WA/0pG7SFiVWlv
         oCR/iWEg5Nsmu8Vp4ZF1f/R81pMAg8ZN8/AIfuk4rdgWWg9mTFY9Le08+Nad6m9l8omw
         T/aXTbdkHqSkZM2cqm5gtsz6w59NPTHtSfUzg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579326; x=1798184126;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jVFsBhQRYgumG27gTGaMHz6WCBJOHttBNltGcz01JEc=;
        b=neorWncxIgKT4cYKkiWhpbhrTQWB3aV9PwJ4dJPtnPSC/5WSguYGrBH68UZEYvJ/BX
         RGFThjjISFWWULGvT6iV9LUsMW9wRIJW57NvnrzXwLyDr0nE9qI/PY1v3qaORYJbvPD6
         L7yysagbNWJXB+3cwtwc40MJBsUdSnJO98N7V+t1OB1euPb3VjqZ550OG41qJHRbkCUw
         WUDx4DnR/HfuWAp+I2aw9nxhZNXUL8TozSLFXLL4UbvAjFmyQ/TlkuOjJ3DRl6Vu1fzn
         GLACS3XcsSWbgnG7sdQPoboFrijiiNvaz/V0fJV/bErsa80QNV8EAGeHDbmX71PQdryY
         98nw==
X-Gm-Message-State: AB4q+uF/uFAlxINxi2CqCeXq6l6TWssLXo8rmNZmW37lFV3b64yUeJxY
	Eg6ddA92Nfsb1nJ5Ce2cOUvaIo4Lqs9cS/yu4C2sbLIuFncaukBF4tR6KxN/Nar3FNU6oOZDpEQ
	mycOoBfBo5A==
X-Gm-Gg: AZFdTZf+ZEtpojkSMTndPYjzmcdb0/+VzWaZ3cPyGSasaw2j5ja1WVIYRnYeuPYwjI1
	x06J7MVmriCj1HpL+OMP0g0i1QLlU66FtH2mGwLBCuVd46bjnZcSnuPL0Q18o4F6HaC3pxEUbdy
	DHRX1XlK7lo7xhr52K4Eh+RoYmJawn1XQ9Mdp6DpalK40pi7U5SH//tvUdst+3tzHRX1I67vKCV
	F/Rbr+1wE2J/86ilpaujFGb+BhXOHPTCT919kn9jZWXhHBLFsqQtL6Usqo2bZdKIpgKdu7xZuCe
	jk5qdjGyTvlGY0LLgBm9M0oGOjav6ZrFYTxjQFctmntfJsbz42/0iv6qGoBdvRJYsQTM/B/iha6
	kaX/bWQRnEjfoxpeINAUil+lkT3s3ZZ99e10Nqu4qjalkrLEDLnFnX6Am4e9vxrVKVTh9L+cxvG
	Ll+/Z8y61sIoYN7iWK5m6dCsVq58POG1UHF/g7mBOKT2U4SI+sv1uqS4hFuCI4YjlirsQbsCaT3
	cH2/juSHrDLRkrYssPbv/0OielgEi4jPj7sJM8QPD7f/PcOMxKX/WoUFPjKzqlIIxZYxoPDmH13
	CNVnbTYg5/EOEtfTQrnZMJQldUWJlHDh5SV+1pzpzYgc+Vp8JtzwGn1bbFs/xScOE0PDmyZjcy0
	rcBJXoKgEt/p9COpeBEg+0LrzwmtsmXsLXj/xz9XmqIx+z2diiwDK1GM=
X-Received: by 2002:ac2:4c50:0:b0:5c5:51ef:285b with SMTP id 2adb3069b0e04-5c55ac45d2fmr1144966e87.4.1797579326186;
        Thu, 17 Dec 2026 23:35:26 -0800 (PST)
Received: from odin (59.92-221-47.customer.lyse.net. [92.221.47.59])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56d5ad75esm249976e87.35.2026.12.17.23.35.25
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:35:25 -0800 (PST)
From: =?UTF-8?q?Asbj=C3=B8rn=20Enge?= <asbjorn@hanafjedle.net>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 2/5] main.conf: Add CoverArt option to AVRCP section
Date: Fri, 18 Dec 2026 08:35:20 +0100
Message-ID: <20261218073523.2713073-3-asbjorn@hanafjedle.net>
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

