Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660521;
	b=1NlhO34XgFsOw3boP4vFC9e2+Ujfl8U8bP8JdPPPtfjcVOMreg3R6OJ4MZf6NT7pMxc0
	 n2Gava4+SYqgiyXVqqNbnOSTkUQWy0tC2fIMT6kmQj0p7iFWzqjgS/DSfcu3dgJZR2Vbg
	 6NkhpCltM8EdfvO6dM+QYDQhOFNPDlVuUzMZuYFY8eT1KRk7UTNIasCIhJY24NJf627nM
	 AaxWr31OL5o1e9qgFbbpcosviP3/Q/GrVrvKhW8kZEb5ZgPzjZjmvmHht3osUojsgRXlk
	 NmWsOk8PI1RGBx3ieEVwhCQkEur2GqTgkcEToUU+mBylRbrqzcwk+p4aqWZ8QuMs0fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660521;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=gP/nQtB/zV4XT9yb0XzHlqbVAOI35j6/qfe8aSXYaEE=;
	b=xhCwCi90yBINKhb1b2BJX8xgHZZWYgbxUY60mckttYzfdWvfizYQD01SZDT4OIp/0/WY
	 Xp5ljMWxaWHEcZlwLRMlTnJcSW+LJ0DZu+tX1NkBOdSyNA7on3yprwj2ngmCwMAPgUXQy
	 9jyt0xT+v2kF6ObtTtlbTTRtF259x7S3/SfiHhx8IQLj1+xlg5t67aGxATFYnfyCpVA6X
	 zX3f+L4Hpl2V92Bbd55kdK3Eo1G0UGNbTgM2cMC59yhM5X+Hi7ToCljbHigXLmB7eV0Gr
	 PDuVOx+mPsq+BOhQbxCxFOXJf+2djLpVJ0WdHlKb+IOkGwbdGjgVuUUPVDyuvigfJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mgJaHBKp;
	arc=none smtp.remote-ip=79.135.106.30
Received: from mail-10630.protonmail.ch (mail-10630.protonmail.ch [79.135.106.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03357606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 06:08:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03357606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=mgJaHBKp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797660519; x=1797919719;
	bh=gP/nQtB/zV4XT9yb0XzHlqbVAOI35j6/qfe8aSXYaEE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=mgJaHBKpc53rrD7/2Hzz9wdC10Kkm8bacsu7wiKBK90N9VG42Y7H8Ie44hV3wKi6Z
	 2629h+5fy5blCR77Vb9mwtk9jEoZhEeeGLCv18mQUIX1QJMBk5BGubRbHxiSIgGF9j
	 PPSc8XCpwLBLZBeTCHkHFAN0tQmtKaNeGKaKqkbBChEENTjx991yn46444WtH7pMnS
	 aX8uemopTvpwfyzuxzAP2ZrCVClDgYddoLqSght+G6Yf8VB38pQSHRETcqMdaNMOHZ
	 8UEVBmhh8R5FYee7xGpMuAL3itKJ1QJHKD9/lF664R4awFn6LOcjEJKhAZhyicQ3gG
	 U48LdVUBwHwdA==
Date: Sat, 19 Dec 2026 06:08:32 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH BlueZ v3 1/2] profiles/audio: Request the ASHA interval on the active LE link
Message-ID: <20261219060757.157042-2-cochcoder@proton.me>
In-Reply-To: <20261219060757.157042-1-cochcoder@proton.me>
References: <20261211062837.22768-1-cochcoder@proton.me> <cover.1797037665.git.cochcoder@proton.me> <20261219060757.157042-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: eaedb21bb70039a6357677085d20f5a09d893fc8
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

The ASHA streaming tuple can become the kernel's tuple for the next
connection. A one-second supervision timeout then makes it easier for
a reconnect to time out near the edge of range.

Request the 20 ms interval on the active ACL at attach when discovery
allows it and again at Acquire. The companion kernel operation retains
the current latency and supervision timeout and leaves the stored
parameters untouched. Keep the legacy Acquire path on older kernels.
Proceed with CoC setup and START without waiting for the update.

Assisted-by: Codex:gpt-6.2-sol
---
 doc/mgmt-protocol.rst | 28 +++++++++++++++++++++++++
 lib/bluetooth/mgmt.h  |  9 +++++++-
 profiles/audio/asha.c | 49 ++++++++++++++++++++++++++++++++++++++-----
 src/adapter.c         | 31 +++++++++++++++++++++++++++
 src/adapter.h         |  4 ++++
 src/device.c          |  7 +++++++
 src/device.h          |  2 ++
 7 files changed, 124 insertions(+), 6 deletions(-)

diff --git a/doc/mgmt-protocol.rst b/doc/mgmt-protocol.rst
index c4e1421..5c5a877 100644
--- a/doc/mgmt-protocol.rst
+++ b/doc/mgmt-protocol.rst
@@ -4278,6 +4278,34 @@ Possible errors:
 :Invalid Index:
 :Not Supported:
=20
+Update LE Connection Interval
+`````````````````````````````
+
+:Command Code:=09=090x005f (provisional)
+:Controller Index:=09<controller id>
+:Command Parameters:=09Address (6 Octets)
+:...:=09=09=09Address_Type (1 Octet)
+:...:=09=09=09Interval (2 Octets)
+:Return Parameters:=09Address (6 Octets)
+:...:=09=09=09Address_Type (1 Octet)
+
+Request an interval in units of 1.25 ms (range 6 to 3200) for an existing
+LE connection in the central role. Address_Type is 0x01 (LE Public) or
+0x02 (LE Random). The controller uses the link's current peripheral latenc=
y
+and supervision timeout. An interval that is already active needs no updat=
e.
+This command does not store parameters for a future connection.
+
+Successful Command Complete reports that the request was queued. The link
+can disappear or reject the update after that. Observe the LE Connection
+Update Complete event in an HCI trace to confirm the active interval.
+
+:Invalid Parameters:
+:Invalid Index:
+:Not Connected:
+:Not Supported:
+:No Resources:
+:Failed:
+
 Events
 ------
=20
diff --git a/lib/bluetooth/mgmt.h b/lib/bluetooth/mgmt.h
index af71be8..f506158 100644
--- a/lib/bluetooth/mgmt.h
+++ b/lib/bluetooth/mgmt.h
@@ -838,6 +838,12 @@ struct mgmt_cp_load_conn_subrate {
 =09struct mgmt_conn_subrate params[];
 } __packed;
=20
+#define MGMT_OP_UPDATE_LE_CONN_INTERVAL=090x005F
+struct mgmt_cp_update_le_conn_interval {
+=09struct mgmt_addr_info addr;
+=09uint16_t interval;
+} __packed;
+
 #define MGMT_EV_CMD_COMPLETE=09=090x0001
 struct mgmt_ev_cmd_complete {
 =09uint16_t opcode;
@@ -1250,6 +1256,7 @@ static const char *mgmt_op[] =3D {
 =09"Mesh Send Cancel",
 =09"HCI Cmd Sync",
 =09"Load Connection Subrate",
+=09[MGMT_OP_UPDATE_LE_CONN_INTERVAL] =3D "Update LE Connection Interval",
 };
=20
 static const char *mgmt_ev[] =3D {
@@ -1339,7 +1346,7 @@ static const char *mgmt_status[] =3D {
=20
 static inline const char *mgmt_opstr(uint16_t op)
 {
-=09if (op >=3D NELEM(mgmt_op))
+=09if (op >=3D NELEM(mgmt_op) || !mgmt_op[op])
 =09=09return "<unknown opcode>";
 =09return mgmt_op[op];
 }
diff --git a/profiles/audio/asha.c b/profiles/audio/asha.c
index c593248..f15cc15 100644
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
@@ -63,8 +65,35 @@ struct bt_asha_device {
 =09uint16_t imtu, omtu;
=20
 =09unsigned int resume_id;
+=09unsigned int gatt_ready_id;
 };
=20
+#define ASHA_CONN_INTERVAL 0x0010 /* 20 ms in 1.25 ms units */
+
+static void asha_request_interval(struct bt_asha_device *dev)
+{
+=09btd_device_request_le_interval(dev->device, ASHA_CONN_INTERVAL);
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
@@ -193,11 +222,11 @@ unsigned int bt_asha_device_start(struct bt_asha_devi=
ce *asha_dev,
 {
 =09int ret;
=20
-=09btd_device_set_conn_param(asha_dev->device,
-=09=09=090x0010 /* min interval =3D 1.25ms intervals =3D> 20ms */,
-=09=09=090x0010 /* max interval =3D 1.25ms intervals =3D> 20ms */,
-=09=09=090x000A /* 10 events' latency */,
-=09=09=090x0064 /* 1s timeout */);
+=09if (bt_gatt_client_is_ready(asha_dev->asha->client) &&
+=09    !btd_device_request_le_interval(asha_dev->device,
+=09=09=09=09=09=09ASHA_CONN_INTERVAL))
+=09=09btd_device_set_conn_param(asha_dev->device, ASHA_CONN_INTERVAL,
+=09=09=09=09ASHA_CONN_INTERVAL, 0x000A, 0x0064);
=20
 =09ret =3D asha_connect_socket(asha_dev, cb, user_data);
=20
@@ -403,6 +432,7 @@ static void asha_source_device_remove(struct btd_servic=
e *service)
 =09=09return;
 =09}
=20
+=09asha_cancel_gatt_ready(asha_dev);
 =09bt_asha_free(asha_dev->asha);
 =09g_free(asha_dev);
 }
@@ -500,6 +530,14 @@ static int asha_source_accept(struct btd_service *serv=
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
@@ -520,6 +558,7 @@ static int asha_source_disconnect(struct btd_service *s=
ervice)
 =09=09return -1;
 =09}
=20
+=09asha_cancel_gatt_ready(asha_dev);
 =09asha_source_endpoint_unregister(asha_dev);
 =09bt_asha_reset(asha_dev->asha);
=20
diff --git a/src/adapter.c b/src/adapter.c
index 39f51e4..e0b0c5f 100644
--- a/src/adapter.c
+++ b/src/adapter.c
@@ -4851,6 +4851,34 @@ static void load_conn_params(struct btd_adapter *ada=
pter, GSList *params)
 =09=09btd_error(adapter->dev_id, "Load connection parameters failed");
 }
=20
+static void update_le_interval_complete(uint8_t status, uint16_t length,
+=09=09=09=09=09const void *param, void *user_data)
+{
+=09if (status !=3D MGMT_STATUS_SUCCESS)
+=09=09DBG("Update LE connection interval: %s", mgmt_errstr(status));
+}
+
+bool btd_adapter_request_le_interval(struct btd_adapter *adapter,
+=09=09=09=09const bdaddr_t *peer, uint8_t type,
+=09=09=09=09uint16_t interval)
+{
+=09struct mgmt_cp_update_le_conn_interval cp;
+
+=09if (!btd_has_kernel_features(KERNEL_UPDATE_LE_CONN_INTERVAL))
+=09=09return false;
+
+=09bacpy(&cp.addr.bdaddr, peer);
+=09cp.addr.type =3D type;
+=09cp.interval =3D htobs(interval);
+
+=09if (!mgmt_send(adapter->mgmt, MGMT_OP_UPDATE_LE_CONN_INTERVAL,
+=09=09=09adapter->dev_id, sizeof(cp), &cp,
+=09=09=09update_le_interval_complete, NULL, NULL))
+=09=09DBG("Could not queue LE connection interval request");
+
+=09return true;
+}
+
 void btd_adapter_load_conn_param(struct btd_adapter *adapter,
 =09=09=09=09const bdaddr_t *peer, uint8_t bdaddr_type,
 =09=09=09=09uint16_t min_interval, uint16_t max_interval,
@@ -11443,6 +11471,9 @@ static void read_commands_complete(uint8_t status, =
uint16_t length,
 =09=09=09DBG("kernel supports controller cap command");
 =09=09=09kernel_features |=3D KERNEL_HAS_CONTROLLER_CAP_CMD;
 =09=09=09break;
+=09=09case MGMT_OP_UPDATE_LE_CONN_INTERVAL:
+=09=09=09kernel_features |=3D KERNEL_UPDATE_LE_CONN_INTERVAL;
+=09=09=09break;
 =09=09default:
 =09=09=09break;
 =09=09}
diff --git a/src/adapter.h b/src/adapter.h
index 63016c8..440525b 100644
--- a/src/adapter.h
+++ b/src/adapter.h
@@ -294,6 +294,7 @@ enum kernel_features {
 =09KERNEL_HAS_RESUME_EVT=09=09=3D 1 << 4,
 =09KERNEL_HAS_EXT_ADV_ADD_CMDS=09=3D 1 << 5,
 =09KERNEL_HAS_CONTROLLER_CAP_CMD=09=3D 1 << 6,
+=09KERNEL_UPDATE_LE_CONN_INTERVAL=09=3D 1 << 7,
 };
=20
 bool btd_has_kernel_features(uint32_t feature);
@@ -306,6 +307,9 @@ bool btd_adapter_is_profile_allowed(struct btd_adapter =
*adapter,
 =09=09=09=09=09const struct btd_profile *profile);
 void btd_adapter_reapply_allowed_uuids(struct btd_adapter *adapter);
=20
+bool btd_adapter_request_le_interval(struct btd_adapter *adapter,
+=09=09=09=09const bdaddr_t *peer, uint8_t type,
+=09=09=09=09uint16_t interval);
 void btd_adapter_load_conn_param(struct btd_adapter *adapter,
 =09=09=09=09const bdaddr_t *peer, uint8_t bdaddr_type,
 =09=09=09=09uint16_t min_interval, uint16_t max_interval,
diff --git a/src/device.c b/src/device.c
index 08a921c..1b04a09 100644
--- a/src/device.c
+++ b/src/device.c
@@ -8540,6 +8540,13 @@ void btd_device_foreach_ad(struct btd_device *dev, b=
t_ad_func_t func,
 =09bt_ad_foreach_data(dev->ad, func, data);
 }
=20
+bool btd_device_request_le_interval(struct btd_device *device,
+=09=09=09=09=09uint16_t interval)
+{
+=09return btd_adapter_request_le_interval(device->adapter, &device->bdaddr=
,
+=09=09=09=09=09=09device->bdaddr_type, interval);
+}
+
 void btd_device_set_conn_param(struct btd_device *device, uint16_t min_int=
erval,
 =09=09=09=09=09uint16_t max_interval, uint16_t latency,
 =09=09=09=09=09uint16_t timeout)
diff --git a/src/device.h b/src/device.h
index 7fb06a3..23ca424 100644
--- a/src/device.h
+++ b/src/device.h
@@ -250,6 +250,8 @@ typedef void (*bt_device_ad_func_t)(void *data, void *u=
ser_data);
=20
 void btd_device_foreach_ad(struct btd_device *dev, bt_device_ad_func_t fun=
c,
 =09=09=09=09=09=09=09void *data);
+bool btd_device_request_le_interval(struct btd_device *device,
+=09=09=09=09=09uint16_t interval);
 void btd_device_set_conn_param(struct btd_device *device, uint16_t min_int=
erval,
 =09=09=09=09=09uint16_t max_interval, uint16_t latency,
 =09=09=09=09=09uint16_t timeout);
--=20
2.56.1


