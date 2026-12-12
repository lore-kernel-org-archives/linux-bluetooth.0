Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797047489;
	b=EZC91FiqQCvcWvERQkxJ/ogCPz9YNdb4eyrMPgJFAfXHTjDcDq+1UP0qn1XsdqLZnHmB
	 F8vdBBzKLpTtlpgyecCC41MmwRGveAcV9ukHADXa/fAJMT3XaPXo97XsUd5xxwLuqibnH
	 Kxol88LvfE1Cbz3Imn2E94G1ct0QyUJot6DkYrHK19lkAuAAWK0qid3sIElRkQ5PvSMkV
	 AHwKuHPbIdLCnfFgbLlPSFk34CV1wsBv4cmaJ6s2onv1rFJzEbnreqnxvCIpsUkquPQfP
	 tGL47VNCrewpr2W0Z1VdJvbtPu2dH3XjHoVTSaA/BDMXY4EqtSV/K3Vhts7erM885pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047489;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=6dk9VF2XWUgeM+gh6XWEPHhKhCQ2ltu6zDnEBXhzNY8=;
	b=5DUTxTi8jRlbMyEnLxR695P8NCOjxTurywlDUHxjE7CLItKX2UO4fWzRFwuJUmvQdwSl
	 UZxusQ213tRwYvzb8GGsFZ6V809RRQRZGSFcviS5guk/KSbE9oQWVEbaCR0P5+awqDbJv
	 IguszqLD+fdBqRY98KkQfso6/zR6Fs97VS5OnehDxCJ1OJDdI6m7SLZrZ4Lgqyaiozr9y
	 JRfyiqSfuZRhPSzUXKVcwaooXMUsj4iEmizwwhn/3lx5OoczQzUtFUiTKu594Zk7kVYy7
	 a0rNcyRvhei8Cq6WjuWQkcPPnpKq5tUgH5DkECgERoJzl0ZfoxVHWwGEkB4dWGW7c2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FfZCrhgm;
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1E9606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 03:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=FfZCrhgm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797047486; x=1797306686;
	bh=6dk9VF2XWUgeM+gh6XWEPHhKhCQ2ltu6zDnEBXhzNY8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=FfZCrhgmMjR9qBhswfmGWEgEFEac0u2Rm9338Ek9p5gADw2RlI5ZUy9lVxNbGnpVE
	 pMDtL7vieSrYjtZxhGgDB2aJLiBJDhlZdKw4QqbM3OEWwAut5aUbLP8uDxQlPqPjyM
	 YmbL8sfO2+7Z9tQ6+ob7APqAWqSXUVLLDJeugd6R7U0hJA58l6PaDiJacLcAOttcaY
	 vvi5WEBscWJ71dPyDv+NZ+KNn/i+SJ25XdMt9tz6jkj/i1u9+9belw9TvHCzfgiguy
	 9zJHI9vvpIMDkb+TaC5umUu5nlcGBlWlDTgXhiK1y5dBg/qE2epYtqkuG3DxpdPSkj
	 yITgBFLesCH/Q==
Date: Sat, 12 Dec 2026 03:51:23 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: Andrea Mastellone <artu72@gmail.com>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH BlueZ v2 1/2] profiles/audio: Request ASHA connection parameters after discovery
Message-ID: <1c96a8105f895e7282a4002ce470b04dae4fc330.1797037665.git.cochcoder@proton.me>
In-Reply-To: <cover.1797037665.git.cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me> <cover.1797037665.git.cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 2916a7a46db8c407220cb51c18c3e5a9db780879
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

Cached ASHA services can attach while GATT discovery is still in
progress. Wait for the GATT client to become ready before requesting
the streaming interval, so discovery can use the existing parameters.
If GATT is already ready at attach, request the interval immediately.

Keep the Acquire request after discovery, since the peer or another
profile can change the interval on the shared link. An Acquire during
discovery still opens the audio socket. The ready callback issues the
interval request when discovery succeeds.

Assisted-by: Codex:gpt-6.2-sol
---
 profiles/audio/asha.c | 48 ++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 43 insertions(+), 5 deletions(-)

diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
index c59324848..8a118e3aa 100644
--- a/profiles/audio/asha.c
+++ b/profiles/audio/asha.c
@@ -39,6 +39,8 @@
 #include "src/profile.h"
 #include "src/service.h"
 #include "src/shared/util.h"
+#include "src/shared/att.h"
+#include "src/shared/gatt-client.h"
=20
 #include "profiles/audio/asha.h"
 #include "profiles/audio/media.h"
@@ -63,8 +65,37 @@ struct bt_asha_device {
 =09uint16_t imtu, omtu;
=20
 =09unsigned int resume_id;
+=09unsigned int gatt_ready_id;
 };
=20
+static void asha_request_interval(struct bt_asha_device *dev)
+{
+=09btd_device_set_conn_param(dev->device,
+=09=09=090x0010 /* min interval =3D 1.25ms intervals =3D> 20ms */,
+=09=09=090x0010 /* max interval =3D 1.25ms intervals =3D> 20ms */,
+=09=09=090x000A /* 10 events' latency */,
+=09=09=090x0064 /* 1s timeout */);
+}
+
+static void asha_gatt_ready(bool success, uint8_t att_ecode, void *user_da=
ta)
+{
+=09struct bt_asha_device *dev =3D user_data;
+
+=09dev->gatt_ready_id =3D 0;
+
+=09if (success)
+=09=09asha_request_interval(dev);
+}
+
+static void asha_cancel_gatt_ready(struct bt_asha_device *dev)
+{
+=09if (!dev->gatt_ready_id)
+=09=09return;
+
+=09bt_gatt_client_ready_unregister(dev->asha->client, dev->gatt_ready_id);
+=09dev->gatt_ready_id =3D 0;
+}
+
 static void asha_send_interval(struct bt_asha_device *asha_dev)
 {
 =09uint32_t interval;
@@ -193,11 +224,8 @@ unsigned int bt_asha_device_start(struct bt_asha_devic=
e *asha_dev,
 {
 =09int ret;
=20
-=09btd_device_set_conn_param(asha_dev->device,
-=09=09=090x0010 /* min interval =3D 1.25ms intervals =3D> 20ms */,
-=09=09=090x0010 /* max interval =3D 1.25ms intervals =3D> 20ms */,
-=09=09=090x000A /* 10 events' latency */,
-=09=09=090x0064 /* 1s timeout */);
+=09if (bt_gatt_client_is_ready(asha_dev->asha->client))
+=09=09asha_request_interval(asha_dev);
=20
 =09ret =3D asha_connect_socket(asha_dev, cb, user_data);
=20
@@ -403,6 +431,7 @@ static void asha_source_device_remove(struct btd_servic=
e *service)
 =09=09return;
 =09}
=20
+=09asha_cancel_gatt_ready(asha_dev);
 =09bt_asha_free(asha_dev->asha);
 =09g_free(asha_dev);
 }
@@ -500,6 +529,14 @@ static int asha_source_accept(struct btd_service *serv=
ice)
 =09=09return -1;
 =09}
=20
+=09/* Cached services can be accepted before discovery finishes. */
+=09client =3D asha_dev->asha->client;
+=09if (bt_gatt_client_is_ready(client))
+=09=09asha_request_interval(asha_dev);
+=09else
+=09=09asha_dev->gatt_ready_id =3D bt_gatt_client_ready_register(client,
+=09=09=09=09=09asha_gatt_ready, asha_dev, NULL);
+
 =09btd_service_connecting_complete(service, 0);
=20
 =09return 0;
@@ -520,6 +557,7 @@ static int asha_source_disconnect(struct btd_service *s=
ervice)
 =09=09return -1;
 =09}
=20
+=09asha_cancel_gatt_ready(asha_dev);
 =09asha_source_endpoint_unregister(asha_dev);
 =09bt_asha_reset(asha_dev->asha);
=20
--=20
2.56.1


