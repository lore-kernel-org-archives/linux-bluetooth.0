Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047502;
	b=HLWsm4SUYrd5omt4Mv6h3ALuh01J0KlRM4JHmOIGVz1XmrupWh0WNfstEZTd02LYZGv1
	 X4Uo6LGlJN4+FWzs5L4YV5dnqqcX5aRCOXvUY9JKsmuOWAt66l09BZfkoDG11h2CnRV8M
	 HcfQVjyvahw+Mh3QTxuqvGfZ5z8Rzlr9Z3b+GbIlbcXOU6pcfw9WJXRthB+h9OIvWLjAd
	 wAlM09hbOefftRkXsrmceSQP/jM5FzzrvBHKZk6nBozud+yYEwd5jvpXA6xdTfab+fCuC
	 8meYuLjZrpJ4721WVg3+5iQA3PVwfLueFuQ5LhxY8kqedqcvIANlfn4ok5dhMdRrC/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047502;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7HS7YtvIKzi9rHmUojnysbHUxAdW3ejTQP4iURwIJUc=;
	b=kRHxTs4z7FZABiyWBIIchdNGVEaUxA3MdmrMCIj5h+ZAI8C6VAxp8HXStwVeoPaM4arH
	 GwcyNrZl1yxHgo3F5IjzsMe0chv4tHYvCH3jexf4ak+fxJJiTTLGXj0b3UjRsOI530/lV
	 W5p2FX8LnR41hubuBeZPIlHCyHmHX8AVh1KRJETOZ8Uo+IYUFz74Tmyy1ZIKR+cGd4Pfh
	 46ZpJ+bvUudbmw67Jxr1OzW36ltTGGEJVGgqdkRpQiHWtFVn2Cg3Ou4s1CNsNgQhcNAHv
	 5VU3OboKzzCy4NumXwdCYuUT8RJi0G681W3O98HJtyiVZU2vwx1gAEPiZE9E4X63gDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=szatsazccffyzhjcskrt4ujn64.protonmail2 header.b=JAgPQHc1;
	arc=none smtp.remote-ip=109.224.244.122
Received: from mail-244122.protonmail.ch (mail-244122.protonmail.ch [109.224.244.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBE0606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 03:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BBE0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=szatsazccffyzhjcskrt4ujn64.protonmail2 header.b=JAgPQHc1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=szatsazccffyzhjcskrt4ujn64.protonmail2; t=1797047498;
	x=1797306698; bh=7HS7YtvIKzi9rHmUojnysbHUxAdW3ejTQP4iURwIJUc=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JAgPQHc1E4Jg5+ZOVSEgVihSLqE7U/pTq0If1QpToDoVa+kY/g0WyO/hBQFY1MMKF
	 N/ktL9+7xQYuEEsrDlHeFdH84HW3wguYFIRjC+e760qDGMiV4Mt59y2TTpWQmAaPat
	 KJwyHoCcke4ilVkz4JaS2/3ZT/eCIHIAy3Tem50P3K1ZHnRoiZfSGSP/Y2wV0116IT
	 ciXKETNfoK9ao+kLJ4CjNJeePTrf8x3ySM6jYwpRzzONL9mrgzn/HJO12dFK9aQQ2K
	 7s6ve0oE2LRiRgx1hA6xsO9fHaVTmJlkwSxNfAFuHMfl5g6X2yI9vQcNB4xw7dtqh4
	 hBm++dWSpUVSQ==
Date: Sat, 12 Dec 2026 03:51:34 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: Andrea Mastellone <artu72@gmail.com>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH BlueZ v2 2/2] profiles/audio: Request LE 2M PHY when ASHA attaches
Message-ID: <8d9189b77a33ba6c0f5554979bb497c262312bcb.1797037665.git.cochcoder@proton.me>
In-Reply-To: <cover.1797037665.git.cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me> <cover.1797037665.git.cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 5e88e43cce97b79c9e069aacc853bb0e6992b702
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Request LE 2M in both directions on the ATT socket at ASHA attach so
the controller can start PHY negotiation before the audio CoC opens.

A cached reconnect can attach before GATT is ready. If the first ATT
request fails, retry at GATT readiness while the audio CoC is closed.
Keep the existing CoC request when ATT could not submit the preference.

PHY negotiation is asynchronous. Leave START timing unchanged.

Assisted-by: Codex:gpt-6.2-sol
---
 profiles/audio/asha.c | 50 ++++++++++++++++++++++++++++++++-----------
 1 file changed, 38 insertions(+), 12 deletions(-)

diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
index 8a118e3aa..0d8c81d3d 100644
--- a/profiles/audio/asha.c
+++ b/profiles/audio/asha.c
@@ -66,6 +66,7 @@ struct bt_asha_device {
=20
 =09unsigned int resume_id;
 =09unsigned int gatt_ready_id;
+=09bool att_phy_requested;
 };
=20
 static void asha_request_interval(struct bt_asha_device *dev)
@@ -77,14 +78,36 @@ static void asha_request_interval(struct bt_asha_device=
 *dev)
 =09=09=090x0064 /* 1s timeout */);
 }
=20
+static bool asha_request_att_phy(struct bt_asha_device *dev)
+{
+=09struct bt_att *att =3D bt_gatt_client_get_att(dev->asha->client);
+=09uint32_t phys =3D BT_PHY_LE_2M_TX | BT_PHY_LE_2M_RX;
+=09int fd =3D bt_att_get_fd(att);
+
+=09if (fd < 0)
+=09=09return false;
+
+=09if (setsockopt(fd, SOL_BLUETOOTH, BT_PHY, &phys, sizeof(phys)) < 0) {
+=09=09DBG("Could not request LE 2M on ATT: %s", strerror(errno));
+=09=09return false;
+=09}
+
+=09return true;
+}
+
 static void asha_gatt_ready(bool success, uint8_t att_ecode, void *user_da=
ta)
 {
 =09struct bt_asha_device *dev =3D user_data;
=20
 =09dev->gatt_ready_id =3D 0;
=20
-=09if (success)
-=09=09asha_request_interval(dev);
+=09if (!success)
+=09=09return;
+
+=09if (!dev->att_phy_requested && !dev->io)
+=09=09dev->att_phy_requested =3D asha_request_att_phy(dev);
+
+=09asha_request_interval(dev);
 }
=20
 static void asha_cancel_gatt_ready(struct bt_asha_device *dev)
@@ -138,8 +161,6 @@ static void connect_cb(GIOChannel *io, GError *err, gpo=
inter user_data)
 =09struct connect_data *conn_data =3D user_data;
 =09struct bt_asha_device *asha_dev =3D conn_data->asha_dev;
 =09GError *gerr =3D NULL;
-=09uint32_t phys;
-=09int fd;
=20
 =09if (err) {
 =09=09error("%s", err->message);
@@ -157,14 +178,17 @@ static void connect_cb(GIOChannel *io, GError *err, g=
pointer user_data)
 =09=09g_error_free(gerr);
 =09}
=20
-=09/*
-=09 * Allow LE 2M with LE 1M fallback. Older kernels may lack BT_PHY.
-=09 */
-=09phys =3D BT_PHY_LE_1M_TX | BT_PHY_LE_1M_RX |
-=09=09=09BT_PHY_LE_2M_TX | BT_PHY_LE_2M_RX;
-=09fd =3D g_io_channel_unix_get_fd(io);
-=09if (setsockopt(fd, SOL_BLUETOOTH, BT_PHY, &phys, sizeof(phys)) < 0)
-=09=09DBG("Could not set LE 2M PHY preference: %s", strerror(errno));
+=09/* Fall back to the CoC if ATT did not accept the request. */
+=09if (!asha_dev->att_phy_requested) {
+=09=09int fd =3D g_io_channel_unix_get_fd(io);
+=09=09uint32_t phys =3D BT_PHY_LE_1M_TX | BT_PHY_LE_1M_RX |
+=09=09=09=09BT_PHY_LE_2M_TX | BT_PHY_LE_2M_RX;
+
+=09=09if (setsockopt(fd, SOL_BLUETOOTH, BT_PHY, &phys,
+=09=09=09=09=09=09=09sizeof(phys)) < 0)
+=09=09=09DBG("Could not set CoC PHY preference: %s",
+=09=09=09=09=09=09=09strerror(errno));
+=09}
=20
 =09asha_dev->io =3D io;
=20
@@ -529,6 +553,8 @@ static int asha_source_accept(struct btd_service *servi=
ce)
 =09=09return -1;
 =09}
=20
+=09asha_dev->att_phy_requested =3D asha_request_att_phy(asha_dev);
+
 =09/* Cached services can be accepted before discovery finishes. */
 =09client =3D asha_dev->asha->client;
 =09if (bt_gatt_client_is_ready(client))
--=20
2.56.1


