Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921430;
	b=05N11gTp6M1rI2CRFYm2cmPs5PGyH+kZMfe/J4q/FglbcBX0+XRQJJUP5HrJw0e1vM7b
	 iJeHtGOgAGqPNIbnpChfEJMkTBTsIcPWOrGj4TXiaM5X8QBr1Wp6ush4I4SlZrlSrKihs
	 LyhiLQXZ0MXPKsJ8MruiVLD1cmIi5qT8SG2JAshnG3dHJEiMfxbvPagtrEXewADRI2z5J
	 rEb0af/PThaRXrN0v+FN6xWoKrfdjUuNTjlxZvMxNGJP/UF68e/aX1O/cilh/lv5pQ0JQ
	 d7mumYIJz2jWOy5qds/+cTolrY01x4w21kbn3cYxKPpbu1WvW8dcMJmC0rHTxJHJUpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
	b=hPlVuWYFU2rOTE01OZJf+IfwRrH4YjDpRUkUtnEAWoI6CzpZVIr6Y3iaNc7xKfULnzkQ
	 qfcSASYT4PZl+uP7020o8rv8gt6AQSbFcpeEolncWN6zFUnic4FEuxTBGB3YWIvfRZSbr
	 03rP4c3t5w/tIDkupLSiuI7w96KGpuVaLh5wA458AQr4BqU9m8JJOtDb/KBU51SWVSAwy
	 s7c63qPAKts8a5HFc9n3fa6+6eDEIjQEQn/MEhxI/1tHVI2LOWkyYqWJlzVMWGry48SgF
	 t6s5mb17/uqh4/+iIxthUsYTp275UxT68RkmaTpu8tX2HwXcbWVEJWi7SJ4n85+Q7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lw99DqZF;
	arc=none smtp.remote-ip=209.85.217.43
Received: from mail-vs1-f43.google.com (mail-vs1-f43.google.com [209.85.217.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF66606A685
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FF66606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lw99DqZF
Received: by mail-vs1-f43.google.com with SMTP id ada2fe7eead31-7db17787a16so25316137.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921429; x=1797526229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
        b=Lw99DqZFLxO916j56cyQKGydXVi/OjAkeP9tVMMnLJyTKAQwRB+QzKQJ3PZfG/PA/M
         o9/1oZABIJ5MQC8SpBsNYv3sM1YrS0p7laj2izWb0CHbDPQZ4MR853hCe8K3x/hDNgRw
         eRtjaYpCJb13mAnKK5XYFAcNivfcKnh7Fph13afeku0lg/pmWczCRVDbnk7nn3lHWpKn
         50kQCpgixNGO+rPFrsqLd6/zVnsPAdom1CF2NuO6xvaNj+25i4y44kmSpx1J/MZ+ptOv
         TX/zskohEckGekLAnp+Tf/09aLtrzpDIXjKKXhNz0Ywr3QZK30HXkCpD8Y693eFET/Eo
         NW/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921429; x=1797526229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0bquDcaeJAcP/AuSsujZKrr5rcZnNfbqSlhKHzG9nt4=;
        b=EBJvqvFJWdeTxVW7XLaqnr8c7y9TPM5UQoPla/jtmEZWCOOYJZy7db/Np23S2bN3Gn
         4URqX9dCM6gatnCPxd+ucfaewsZIxwUSTIhquqMAKA4oGzl31JcKc8nk1OR7kHXXetCJ
         pH37nsZ6+V3oz5vJrUooTu4vTB4sz6/4s3kfmcuIJwx6JFzIWe7MKJ5pXdhBs3EkzxA+
         pg7KABFe3xjWhnR5ClwkbtEAkKoRYAKxp01qpMclCU/Jaw83NFsckH06zcm6/T8PEt4a
         ngKZuyRReCBCBU9NuJ99t9KVLzcd23N2Bh5p4qRBRlrEhvnlQm4ErGz9NGMDFv2C7WOi
         BJPA==
X-Gm-Message-State: AB4q+uFYnOacQU0ztGkzhsmEQ6L5jdeEuXeKnopIBQQjFImDxQKwkugB
	WTLMnor3b6mFSvDFY9fRgMWEiZHfp/W6v9AGnHoGLXA3KN1ZtWwjxDklFzUBxYle
X-Gm-Gg: AZFdTZdk55I2mlYFp0QMrP5+U9aaKAVfYqFRNF3fUWPwxS56ECfIGAhFp++rUKk/lJq
	bfF1S4twjWdaW3pI9FPTu1WeVo5eIqUF9l3UpfQiidgW64ecYOB4xWrwSG1AARA+xUad3LaCC9b
	70dtuXeklUeBmLVUC7ubDj4Iqt4fztDvi4T0YZAi4tGdBFTGsGQCfCN5WzSz44tP0OBh4ouVvVs
	peCEe4g9atRJMOyaM5Wt5yFSI5qIKPO0TAHfiM/TqdoUrVgHQqZvul76srEI0H2vpZuCpqgG8jB
	H4mNT4HCNzZweR8sCf6e2hrYJkNotruyvx4RhpILQyuzUlBh1j+yvl7GfTReOARnducDotOOSvn
	Angixcg0p2xm4JlcAuCGBbsxjSy3Sdg4qoBQDBpkK9/3ZMeu9m6zZojWaj1Nb74Qmp/efzGTRuv
	3IawhfGXlt48RUrNT2y0vM/mI3yqw9jwHHVDDWnIrcFQa/7mnHg2Nc8fP/47qQftkV/1xwU3teW
	C8zgq6PL3IOCr54rm1yqNBszeBcYnyaSutrHlQkjHRr86AdCHLKdnnGmYJD9AVHA1C6HbSyi3Sg
	kjzNdvYGs34LysCz6+23K+qtXnW/H+p1E8TnAtmTGcWoEQPBQydi8cFNWTqs9eFuvM0OoiOsJo6
	IRcHLwH6dCXWpHyx7h+fuSk1ChShA6q49WnM7FQHiAsdo3s6ux4wayelgGio9hah8cbQev2nBO7
	Dz0Q==
X-Received: by 2002:a05:6102:1608:b0:7ce:a69d:b020 with SMTP id ada2fe7eead31-7db48ae310cmr3491770137.5.1796921429042;
        Thu, 10 Dec 2026 08:50:29 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.28
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:28 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 16/39] device: Fix accepting profiles before connection is known
Date: Thu, 10 Dec 2026 11:49:40 -0500
Message-ID: <20261210165003.3579200-17-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

An ATT channel may be accepted before the MGMT Device Connected event is
processed, in which case btd_device_is_initiator() tells whether a
connection attempt of our own is pending rather than whether this
connection was initiated locally. If the remote connected first, e.g. an
acceptor reconnecting to its initiator while the initiator connects to
it, the profiles were accepted as initiator, so the acceptor also acted
as BAP client and configured the ASEs of the initiator with the same CIG
and CIS IDs the initiator used for its own streams, which then never
started.

Wait for the connection to be known before accepting the profiles.

Fixes: 73b301372b21 ("device: Fix not setting initiator")
Assisted-by: OpenCode:claude-opus-5.5
---
 src/device.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/src/device.c b/src/device.c
index 08a921cef4e5..65db94d1d215 100644
--- a/src/device.c
+++ b/src/device.c
@@ -206,6 +206,7 @@ struct btd_device {
 	struct btd_bearer *bredr;
 	struct btd_bearer *le;
 	bool		pending_paired;		/* "Paired" waiting for SDP */
+	bool		pending_accept;		/* Accept on connection */
 	bool		svc_refreshed;
 	bool		refresh_discovery;
 
@@ -857,6 +858,8 @@ static void gatt_server_cleanup(struct btd_device *device)
 
 static void attio_cleanup(struct btd_device *device)
 {
+	device->pending_accept = false;
+
 	if (device->att_disconn_id)
 		bt_att_unregister_disconnect(device->att,
 							device->att_disconn_id);
@@ -3936,6 +3939,8 @@ static void device_update_last_used(struct btd_device *device,
 	store_device_info(device);
 }
 
+static void device_accept_gatt_profiles(struct btd_device *device);
+
 void device_add_connection(struct btd_device *dev, uint8_t bdaddr_type,
 							uint32_t flags)
 {
@@ -3972,6 +3977,9 @@ void device_add_connection(struct btd_device *dev, uint8_t bdaddr_type,
 	state->connected = true;
 	state->initiator = flags & BIT(3);
 
+	if (dev->pending_accept)
+		device_accept_gatt_profiles(dev);
+
 	if (dev->le_state.connected && dev->bredr_state.connected)
 		return;
 
@@ -4087,6 +4095,7 @@ void device_remove_connection(struct btd_device *device, uint8_t bdaddr_type,
 	state->connected = false;
 	state->initiator = false;
 	state->disconn_reason = reason;
+	device->pending_accept = false;
 	device->general_connect = FALSE;
 
 	device_set_svc_refreshed(device, false);
@@ -4923,9 +4932,23 @@ static void device_add_gatt_services(struct btd_device *device)
 static void device_accept_gatt_profiles(struct btd_device *device)
 {
 	GSList *l;
-	bool initiator = btd_device_is_initiator(device);
+	bool initiator;
 	GSList *services;
 
+	/* Whether the connection was initiated locally is only known once
+	 * the MGMT Device Connected event has been processed: an ATT channel
+	 * may be accepted before, e.g. while a connection attempt of our own
+	 * is still pending and the remote connects first, so wait for it.
+	 */
+	if (!device->le_state.connected && !device->bredr_state.connected) {
+		DBG("Waiting for the connection to accept profiles");
+		device->pending_accept = true;
+		return;
+	}
+
+	device->pending_accept = false;
+	initiator = btd_device_is_initiator(device);
+
 	DBG("initiator %s", initiator ? "true" : "false");
 
 	/* Accept in profile priority order */
-- 
2.56.1

