Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638615;
	b=wNlqYK93iDm5SJ6lwEcj2JGyIQeAN5Cm//LimAnZbtzA57MW9zp+Lfa2ibp5m+5tAhEi
	 kA8xmtXZP9zHk/VuNfEkXF7W+iFNIh8C7b2TsK+bdI1+caxSFj+ASsfpOLWT6UXdo0kWU
	 yRO1LqP/ltPwkpiBXAS3ytxXzrRJlGpk2+mZvuS/HMVwWgSSlBoLsG5Kz32CEu16TXi8Z
	 5FJ4hqT4WaV2VZpun5nfyyIWq0yNLuXMN7IWTSvdOOzDYp2fM3KsMuHZ4MJA+vk0Vup7O
	 YivDwNi8Ch9QxillQeNzl9jPciPUeP+1Rhu1tqz4CRvatPQAY2zxU82FBz89fsAjW+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638615;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WJm0i+NYilsMNXIJR/vaaT+wQbaqyV2XUTZXjcaknAM=;
	b=PZ1YZay12+PtzcMpofinhRy1T2lZS5pIcpJZ4WRJRAVOq6aoXpnUgXFeSg+/DD52HMKs
	 zoKfkqVYxVat38WfrbgMQt6eUOpb2nzx09JKkJBsHmhoPWpQEwetcs2bTZLUb1B4RfYXS
	 AD/QXDm6q15Z9sUmQYi9vVd8KuDA5xUIP0bsizsjJuPVl9QdnrROKBH8rUUYRpQP36t8b
	 5SyZF6tmpLhluSQLqp5cSePBEl4AzDdg42t2fSOzS8UL8ZppeUUdRUeX2paVbEtwC3MPi
	 i73lbOR2lBf91HCGpx6HN1ZqcWQ79ICByluEL24CJIke3i2sWnuSYjnsAd3AOBaJoEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=s+8WzQ7f;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997F8606A31F
	for <linux-bluetooth@vger.kernel.org>; Wed, 30 Dec 2026 13:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=s+8WzQ7f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798638611; x=1798897811;
	bh=WJm0i+NYilsMNXIJR/vaaT+wQbaqyV2XUTZXjcaknAM=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=s+8WzQ7fx9g1Q3DRM616jo7Nmj4Ml1JzZcL1E7BCkUl9y5jqralUVpm0TO1z/2WYi
	 Xq5NfAf3OeGCnvTYKg0hRKpqDCCMmLuCrXbX5K19LFo3xetxttgai+xuAsxETXV4Wg
	 jpWjXxoRA64B+gWMjxNDEo0RVZu1U4DscnBM0I9Ztf1JeDRsDPcNae2zal9okjgQE8
	 r6xYIgREFcpnTnHSbr27WqKDOevG+sFyoLHjWYzE49wZKn0wYViR31LR1QHL79+Ie/
	 S79vLPtO8EtNwbhAL22iJNl9a/6NpQY8oAi1n5ESimEuPnDYqndJH1Cy9piUTsicSx
	 UHVNVcYnpi0EQ==
Date: Wed, 30 Dec 2026 13:50:06 +0000
To: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>
From: Derya Silahtar <ddpasa@proton.me>
Subject: [PATCH BlueZ] a2dp: Fix silent playback on dual-role Bluetooth  devices
Message-ID: <YY34FE-GAA6ctlRsvzgulObgMlqKn6XmC_kOiafSFUC2FnOpHinS6o-6fFCuJUBP4HMNiAok8ZQZFBTbsQRAGpgBZLv-LPNBwuBvthAd45E=@proton.me>
Feedback-ID: 244657776:user:proton
X-Pm-Message-ID: 108445d3af7a27c08f4e24fa7dd0b6f5fb905cf7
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

Since BlueZ 5.88, many Bluetooth audio devices connect successfully
but produce no audible sound, despite the audio transport being active
and media packets being transmitted normally.

These devices advertise both A2DP Sink and Source roles. Configuring
both transports simultaneously causes some devices to stop rendering
audio or reject subsequent playback requests.

This commit introduces a mechanism allowing profiles to skip redundant
automatic connections. For A2DP, when the remote device has
successfully connected as an Audio Sink and its Class of Device has
the Rendering bit set and the Capturing bit clear, BlueZ skips
automatically establishing the reverse Audio Source connection.

Fixes: eda4262191ba ("audio: Fix stale AVDTP connecting state")
Link: https://github.com/bluez/bluez/issues/2786
Link: https://github.com/bluez/bluez/issues/3088
Assisted-by: OpenCode:Qwen4-35B-A3B
---
 profiles/audio/a2dp.c | 23 +++++++++++++++++++++++
 src/device.c          | 21 ++++++++++++++-------
 src/profile.h         |  6 ++++++
 3 files changed, 43 insertions(+), 7 deletions(-)

diff --git a/profiles/audio/a2dp.c b/profiles/audio/a2dp.c
index d4d100986..58d2e11bf 100644
--- a/profiles/audio/a2dp.c
+++ b/profiles/audio/a2dp.c
@@ -61,6 +61,9 @@
=20
 #define AVDTP_PSM 25
=20
+#define COD_RENDERING BIT(18)
+#define COD_CAPTURING BIT(19)
+
 #define MEDIA_ENDPOINT_INTERFACE "org.bluez.MediaEndpoint1"
=20
 struct a2dp_stream {
@@ -3681,6 +3684,25 @@ static void a2dp_sink_remove(struct btd_service *ser=
vice)
 =09sink_unregister(service);
 }
=20
+static bool skip_source_auto_connect(struct btd_service *service)
+{
+=09struct btd_device *dev =3D btd_service_get_device(service);
+=09uint32_t class =3D btd_device_get_class(dev);
+=09struct btd_service *sink;
+
+=09/*
+=09 * Some speakers advertise both roles but stop playing when both
+=09 * streams are opened. A2DP 1.4 section 5.5.1 requires a source
+=09 * to set Capturing. Prefer a working sink on rendering-only peers.
+=09 */
+=09if (!(class & COD_RENDERING) || (class & COD_CAPTURING))
+=09=09return false;
+
+=09sink =3D btd_device_get_service(dev, A2DP_SINK_UUID);
+=09return sink && btd_service_get_state(sink) =3D=3D
+=09=09=09=09=09=09BTD_SERVICE_STATE_CONNECTED;
+}
+
 static int a2dp_source_connect(struct btd_service *service)
 {
 =09struct btd_device *dev =3D btd_service_get_device(service);
@@ -3867,6 +3889,7 @@ static struct btd_profile a2dp_source_profile =3D {
 =09.device_remove=09=3D a2dp_source_remove,
=20
 =09.auto_connect=09=3D true,
+=09.skip_auto_connect =3D skip_source_auto_connect,
 =09.connect=09=3D a2dp_source_connect,
 =09.disconnect=09=3D a2dp_source_disconnect,
=20
diff --git a/src/device.c b/src/device.c
index 062c99011..2f8b7ad67 100644
--- a/src/device.c
+++ b/src/device.c
@@ -2417,15 +2417,22 @@ static DBusMessage *dev_disconnect(DBusConnection *=
conn, DBusMessage *msg,
 =09return NULL;
 }
=20
-static int connect_next(struct btd_device *dev)
+static int connect_next(struct btd_device *dev, bool auto_connect)
 {
 =09struct btd_service *service;
+=09struct btd_profile *p;
 =09int err =3D -ENOENT;
=20
 =09while (dev->pending) {
 =09=09service =3D dev->pending->data;
+=09=09p =3D btd_service_get_profile(service);
+
+=09=09if (auto_connect && p->skip_auto_connect &&
+=09=09=09=09=09=09p->skip_auto_connect(service))
+=09=09=09err =3D -EALREADY;
+=09=09else
+=09=09=09err =3D btd_service_connect(service);
=20
-=09=09err =3D btd_service_connect(service);
 =09=09if (!err)
 =09=09=09return 0;
=20
@@ -2471,7 +2478,7 @@ static void device_profile_connected(struct btd_devic=
e *dev,
 =09if (profile !=3D btd_service_get_profile(pending))
 =09=09return;
=20
-=09if (connect_next(dev) =3D=3D 0)
+=09if (connect_next(dev, true) =3D=3D 0)
 =09=09return;
=20
 done:
@@ -2806,7 +2813,7 @@ static void device_browse_cb(struct btd_device *dev, =
int err, void *user_data)
 =09/* If there are not errors with discovery proceed conecting services */
 =09if (!err) {
 =09=09dev->pending =3D create_pending_list(dev, NULL);
-=09=09connect_next(dev);
+=09=09connect_next(dev, true);
 =09}
 }
=20
@@ -2854,7 +2861,7 @@ int btd_device_connect_services(struct btd_device *de=
v, GSList *services)
 =09=09dev->pending =3D create_pending_list(dev, NULL);
 =09}
=20
-=09return connect_next(dev);
+=09return connect_next(dev, true);
 }
=20
 DBusMessage *device_connect_profiles(struct btd_device *dev,
@@ -2895,7 +2902,7 @@ DBusMessage *device_connect_profiles(struct btd_devic=
e *dev,
 =09=09goto resolve_services;
 =09}
=20
-=09err =3D connect_next(dev);
+=09err =3D connect_next(dev, !uuid);
 =09if (err < 0) {
 =09=09if (err =3D=3D -EALREADY)
 =09=09=09return dbus_message_new_method_return(msg);
@@ -5958,7 +5965,7 @@ void device_probe_profile(gpointer a, gpointer b)
 =09device->pending =3D g_slist_append(device->pending, service);
=20
 =09if (g_slist_length(device->pending) =3D=3D 1)
-=09=09connect_next(device);
+=09=09connect_next(device, true);
 }
=20
 void device_remove_profile(gpointer a, gpointer b)
diff --git a/src/profile.h b/src/profile.h
index 941dd2f54..a59beb15d 100644
--- a/src/profile.h
+++ b/src/profile.h
@@ -82,6 +82,12 @@ struct btd_profile {
 =09=09=09=09=09=09struct btd_adapter *adapter);
 =09void (*adapter_remove) (struct btd_profile *p,
 =09=09=09=09=09=09struct btd_adapter *adapter);
+
+=09/*
+=09 * Return true if an earlier service already satisfied the request.
+=09 * Checked just before connecting, except for ConnectProfile.
+=09 */
+=09bool (*skip_auto_connect)(struct btd_service *service);
 };
=20
 void btd_profile_foreach(void (*func)(struct btd_profile *p, void *data),
--=20
2.98.0

