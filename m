Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269316;
	b=pHUi6jDgIXc7cR2wX63P+X07sAvsmUyf5d0DHBofDxbhNEQVrLIFi0CYiTFqOcPVeg5R
	 tcGmQiBcoBqFNWfPrTLotLh5fqemZuoxMr5QDLh6CzuSaZ3OvHshKFsOFDGiGqWcToZ2k
	 G7EtXI//y1PPMeLj+P/Vyy4Aw61bwIUcbeTHxNW7taDFDQklh4ja4mA8podMwsaoeOMV+
	 3uzrNKmQhpPdvSeeNWe4+BILmxMJKhL2k1Frmtb+XQD5kcL7ZsL2SolBp/Bcp8u6YhHED
	 WHAH2fHAcfRhJEknpaUS+uxN/2mL0vLRm3noq8OGKTO1YczdoyLGETDd398lEFMAPEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JLoyRZMgThl1onNjOgNzbKibtATp/EpUu7NedM208IY=;
	b=MOS1VyKJM8vbl5XUguQRPS5ExW0KIH8A0ElhcwppXx6I5P/GdH4TcFahY0zQC8x19pg+
	 gQSgO6/aXMlhY93EfMw3fjcPYdnjyZ1DhrBIGDBxyN/PDHaOu23ci75OFra0yr18sGRv1
	 f/082m32+Z5C/3H1EjEnDI/DLOGBsZGorUS82YR/TU6MfhLladLxii54/PRr8ZRNWbVd8
	 S2RfzmwsiCnW7f7IzRjX+eFE+/DxVa/7tlh485WBclj58TvTWUiS5VfYRnOPaMA92of3b
	 47bJ5tTajNqBT5J8tlkam24RPKItzmk0J/0WkbVxmOymMgs8ltTZ4vP0ijGQft7umVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CWQf3F0V;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC43606A32C
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC43606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CWQf3F0V
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f01145a64bso1377383e0c.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:28:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269315; x=1797874115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JLoyRZMgThl1onNjOgNzbKibtATp/EpUu7NedM208IY=;
        b=CWQf3F0V4BXwygvHa2RvT/y/oS9KrrjuG6S6IwHBMBvYCKoEB0bhvpUXzeY3x1QSLd
         u7H9NXSjzQjXDJSWPSJkpubRB/R/qDo1XHa1wYzUwEcyKwyinoLdAb3zKZ4j/kJ4OgzM
         qcghCuNPNLKWzIlfQyJaiKqPJukGKWP/MUoNjfqJxSaKEn6JccdY8VgGyKvk+IpB9zNX
         8niVHA2rhfuNpaeQNbc08+mIW1FoIMXIuBurv+TT1f/Zzue13cnWAwnfv0Ta9YoCrNUR
         VZkHnvUYBWaRXzzlT2EuM/ZyuzSB4sYqHGX7FTaQDyewr4P2Osni9B0lpr4g70ZiZcLv
         MNqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269315; x=1797874115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=JLoyRZMgThl1onNjOgNzbKibtATp/EpUu7NedM208IY=;
        b=HUqnY9LCI7QKF6ML11rSHTk+p54Urt8nGGADrV1/e1aTAzL6IDZJYTFxWombd76+SY
         riU4sTq7EYA2m3urSHWDiz43pwf2+19liX7HBxCX/GxBBj6DS8aDU0CTMrFocZJ5D1cl
         k3PltGVgrPjupTZFGQ5Jw0xH/I7LKHyinbWL9eCWuTbsmYr3KHUBcb5Sn2bzMi8iyUIa
         3NN60TBvRDbFYs9oNR83YQbnMLPJYeFT8xIH2QR46urrVqOLRZIn8qjy304bBp0VwOx6
         eufFbWn/pAH1baAjh4I7dggLuSZH/OWw0oEWY89uT6wzp7bxRH5J65MjAyi4MepRq7Mi
         cbTg==
X-Gm-Message-State: AB4q+uG6i5dXrv092Rp6L6L6YQHpAL7py+yeQll7pICGfGzHO1z/cl5V
	K5ub8jhCAVh3o2ekJqlezFIMSkx+SHLIep0W3CX/xyJnoCAdC9HKJq92mGUcZsGf
X-Gm-Gg: AZFdTZfK1ouSQN0+Won1UDe3xNsE0Vv8tY2eQIxHI+X4X3TlmKwxfOcgCt9GJ5rW92l
	vX70ng1FwmBDxq5RHxwvkTVIkOiek+yPZ39CGSdX0obR8jlNFDcmXUDBdMPkdRYIBIhnzDvPo4C
	yQr1yUSy7LdjiaLFAOLb+xSPCtKK3o1pD9xcYL5LqIEN65D9ngDJ8A4m2AnNUBGFomG1FVp3SuM
	hMv2rrqOE6k3oAhWSREgN636KmY+iKqQ2WHA0y82aSD283RyHeoV24lODgx6UO+TiLJUfpka8Qd
	/UDcZpXZVR88LL/1FvJOQSK6sc4fxxhC1x2tO7p0phnrySWwERLtM1h5DQGluokqQkz4bJqwqHd
	81KFYjY2BVRb0OUCdQJORXCgAbTotY5QmawPJjADLX6L0yUoqEDwcBgN4+FGXZ/jCZs9gwV92lB
	qTiUQQYDGK1HpvZBt4pF7WnhaCV8dvhfuOCuBZRS/5tbqUxKBMo9JpFJIXYTqBoIHo/hbwySsvJ
	ZGqaLYMDS1EG9PTbBUn4VNjswvat6/HYTyDHOQHjBAPdK3KG+5X1eI83DbiaeqVs3tVwuc39Pvj
	f4EDVN8ybuF+U42+v0z+n+F00c9CAJ92z5l89Px8CvpYcfuyno1MCOyDk7UE/KKKhBUYQ6x7w4x
	gE7cvfqhg+QzLfJ6ePplYudQk8jiQH0upGYswCFwrsXMJXzdwVUwAwJalypwo3ycBrFCHSxaema
	v3
X-Received: by 2002:a05:6122:1804:b0:5f0:4f60:fe64 with SMTP id 71dfb90a1353d-5f17ea8d679mr3830391e0c.4.1797269314772;
        Mon, 14 Dec 2026 09:28:34 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17de72651sm1869484e0c.1.2026.12.14.09.28.34
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:28:34 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 2/3] transport: Omit Latency and Retransmissions of a Broadcast Sink
Date: Mon, 14 Dec 2026 12:28:21 -0500
Message-ID: <20261214172822.1053639-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214172822.1053639-1-luiz.dentz@gmail.com>
References: <20261214172822.1053639-1-luiz.dentz@gmail.com>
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

The QoS of a Broadcast Sink transport reported a Latency and
Retransmissions, which are the defaults its PA sync socket was set up
with, or 0, as the ones of the Broadcast Source are not sent over the
air.

Omit them from the QoS of a Broadcast Sink.

Assisted-by: OpenCode:claude-opus-5.5
---
 profiles/audio/transport.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/profiles/audio/transport.c b/profiles/audio/transport.c
index 77bc5929d358..ef6ad1bacf86 100644
--- a/profiles/audio/transport.c
+++ b/profiles/audio/transport.c
@@ -1346,6 +1346,14 @@ static void append_io_qos(DBusMessageIter *dict, struct bt_bap_io_qos *qos)
 	dict_append_entry(dict, "Retransmissions", DBUS_TYPE_BYTE, &qos->rtn);
 }
 
+static void append_bcast_sink_io_qos(DBusMessageIter *dict,
+					struct bt_bap_io_qos *qos)
+{
+	dict_append_entry(dict, "Interval", DBUS_TYPE_UINT32, &qos->interval);
+	dict_append_entry(dict, "SDU", DBUS_TYPE_UINT16, &qos->sdu);
+	dict_append_entry(dict, "PHY", DBUS_TYPE_BYTE, &qos->phys);
+}
+
 static gboolean get_ucast_qos(const GDBusPropertyTable *property,
 					DBusMessageIter *iter, void *data)
 {
@@ -1695,7 +1703,14 @@ static gboolean get_bcast_qos(const GDBusPropertyTable *property,
 	dict_append_entry(&dict, "PresentationDelay", DBUS_TYPE_UINT32,
 					&bap->qos.bcast.delay);
 
-	append_io_qos(&dict, &bap->qos.bcast.io_qos);
+	/* The retransmissions and maximum transport latency a Broadcast
+	 * Source sets up its BIG with are not sent over the air.
+	 */
+	if (!strcmp(media_endpoint_get_uuid(transport->endpoint),
+						BAA_SERVICE_UUID))
+		append_bcast_sink_io_qos(&dict, &bap->qos.bcast.io_qos);
+	else
+		append_io_qos(&dict, &bap->qos.bcast.io_qos);
 
 	dbus_message_iter_close_container(iter, &dict);
 
-- 
2.56.1

