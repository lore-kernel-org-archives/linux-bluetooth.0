Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667864;
	b=WnFZOHxnKubx2+Z4o7WQrPkuFHMi2PikwGNEgxmR+9dLrHbrjy6Cg2vYov/N0G2uchvh
	 RbUG0bza66EtAGrqtZUdi+DHoiMN3UESoJseVyWUc1h0stJjsDo0ZUfabzrMMylzy6L6b
	 ECOSRSa/w1dAvgJlmmp45XrEzmWlwjsMCVz+Gk5ecdF2Aj3HJkRsMpf6M5l5GPVmYLYWW
	 X2zOs5NJs4Urm7UaE6F0nO78qZ7h+Ea0lXjLGZsjqFeczXZuUmvIh5b5akwtob4XoYQip
	 PASj8v0+JtGK6BXxQaYPVrc7qrSa6xokBTIjKnU12YWUw38BpXX12+MTPMi4pxcc2ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667864;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RbQaEfMrn1Z7DKwl6a+WqTvWO+EYb0PZddq20mDdVjU=;
	b=R5xEusfu7UiM0LhdN4dM7+qUhCZ3O2UBWP2nfdISNj0JcJWMbpIUjbqz+PA9WmQhAEIT
	 Ci/AEDD6nJvVeKSkOMaNyr4IRoxr/iGwmrvv3oKkjRHnivJWlML+S4cUgASPfRi0dQasj
	 iOEpKfrjct5CIZ7w3Ed4uxZsZgIdkBlPOkMStPafyDv3N2ean83ZKzSwa0bKjwDEiDPgs
	 ljoKH3jQyT9XyCrxl/HhKFag2oWwdsGoyxEVHghKWaVoRlnxMmf6eHqYNhaWvBpw0V283
	 7WKF1bH99fk649L2Sbz4V+WsEWjG3tmuhUEphkxbJJ4xQJhBNugMGSwUQ98bz+XYN3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=aoo7zdbxrrfobferyebrkye52q.protonmail2 header.b=XVdHQzqO;
	arc=none smtp.remote-ip=79.135.106.119
Received: from mail-106119.protonmail.ch (mail-106119.protonmail.ch [79.135.106.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB2C606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 08:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB2C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=aoo7zdbxrrfobferyebrkye52q.protonmail2 header.b=XVdHQzqO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=aoo7zdbxrrfobferyebrkye52q.protonmail2; t=1797667861;
	x=1797927061; bh=RbQaEfMrn1Z7DKwl6a+WqTvWO+EYb0PZddq20mDdVjU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XVdHQzqOcugwuSOOr4rti6OiSk6oxfuC/W2e0tniZ8pNklZU8KAoAljRO4hzPiJuU
	 wpeMq75IWI4XBo4EZh0QdhfJFa8z4IbTAsmDDEWBS+XmQ7MGS4wDxQxTEWFzBk1Abe
	 3kaae+VTBmgDsRzm3xSbecNowxEz0dpqeqhTXmNmxV5+6xWmfxUUkhLR/LXfVqQN4M
	 UsrKSI4g4j4YJ9ocoJVTn2gzk65r7vd1QbIvy+DkIiPyX2JDAHbYubcRKOJU9b3NxN
	 k84oI+Ssg0f94kQMDGFW0uY7lNV743XRpKWP+lMMLlKG5wOJVNANMLvtMNSMyewj81
	 9P7wD1hkZVR1Q==
Date: Sat, 19 Dec 2026 08:10:57 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH v2 1/2] Bluetooth: Add a management command to update the active LE interval
Message-ID: <20261219081013.669804-2-cochcoder@proton.me>
In-Reply-To: <20261219081013.669804-1-cochcoder@proton.me>
References: <20261219060120.116861-1-cochcoder@proton.me> <20261219081013.669804-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: cf5affbb3f2cca99a05a8bdde5c45756bf68d49c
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

Load Connection Parameters stores values used for future connections.
When ASHA uses it to request its streaming interval and a short
supervision timeout, a subsequent link can start with those values.
Andrea Mastellone observed repeated early timeouts near the edge of range
when a one-second supervision timeout carried over to new connections.

Add a management command to request an interval on an existing central
LE link. Use the active link's latency and supervision timeout, validate
the effective interval with subrating, and leave the stored reconnect
parameters alone. Report whether the request was queued and let the HCI
completion report the outcome of the controller procedure.

AI assistance: gpt-6.2-astra
AI assistance: gpt-6.2-sol

Codex helped implement the command and its offline validation.

Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
 include/net/bluetooth/mgmt.h |   7 +++
 net/bluetooth/mgmt.c         | 118 +++++++++++++++++++++++++++++++++++
 2 files changed, 125 insertions(+)

diff --git a/include/net/bluetooth/mgmt.h b/include/net/bluetooth/mgmt.h
index 17bdd63..308bedc 100644
--- a/include/net/bluetooth/mgmt.h
+++ b/include/net/bluetooth/mgmt.h
@@ -912,6 +912,13 @@ struct mgmt_cp_load_conn_subrate {
 } __packed;
 #define MGMT_LOAD_CONN_SUBRATE_SIZE=092
=20
+#define MGMT_OP_UPDATE_LE_CONN_INTERVAL=090x005F
+struct mgmt_cp_update_le_conn_interval {
+=09struct mgmt_addr_info addr;
+=09__le16 interval;
+} __packed;
+#define MGMT_UPDATE_LE_CONN_INTERVAL_SIZE=099
+
 #define MGMT_EV_CMD_COMPLETE=09=090x0001
 struct mgmt_ev_cmd_complete {
 =09__le16=09opcode;
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 51dea11..b0f4de5 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -130,6 +130,7 @@ static const u16 mgmt_commands[] =3D {
 =09MGMT_OP_MESH_SEND,
 =09MGMT_OP_MESH_SEND_CANCEL,
 =09MGMT_OP_HCI_CMD_SYNC,
+=09MGMT_OP_UPDATE_LE_CONN_INTERVAL,
 };
=20
 static const u16 mgmt_events[] =3D {
@@ -8353,6 +8354,121 @@ static void conn_update_sync_destroy(struct hci_dev=
 *hdev, void *data, int err)
 =09hci_conn_put(data);
 }
=20
+struct le_interval_update {
+=09struct hci_conn *conn;
+=09u16 interval;
+};
+
+static int update_le_interval_sync(struct hci_dev *hdev, void *data)
+{
+=09struct le_interval_update *update =3D data;
+=09struct hci_conn *conn =3D update->conn;
+=09struct hci_conn_params params =3D {};
+=09u16 interval =3D update->interval;
+=09int err =3D 0;
+
+=09hci_dev_lock(hdev);
+
+=09if (!hci_conn_valid(hdev, conn) || conn->state !=3D BT_CONNECTED) {
+=09=09err =3D -ENOTCONN;
+=09=09goto unlock;
+=09}
+
+=09if (conn->le_conn_interval =3D=3D interval)
+=09=09goto unlock;
+
+=09params.conn_min_interval =3D interval;
+=09params.conn_max_interval =3D interval;
+=09params.conn_latency =3D conn->le_conn_latency;
+=09params.supervision_timeout =3D conn->le_supv_timeout;
+
+=09err =3D hci_check_conn_params(interval, interval, params.conn_latency,
+=09=09=09=09    params.supervision_timeout);
+=09if (err)
+=09=09goto unlock;
+
+=09/* Timeout in 10 ms units must exceed twice the effective interval. */
+=09if (params.supervision_timeout * 4 <=3D (u64)interval *
+=09    (params.conn_latency + 1) * max_t(u16, conn->le_subrate, 1)) {
+=09=09err =3D -EINVAL;
+=09=09goto unlock;
+=09}
+
+=09hci_dev_unlock(hdev);
+
+=09return hci_le_conn_update_sync(hdev, conn, &params);
+
+unlock:
+=09hci_dev_unlock(hdev);
+=09return err;
+}
+
+static void update_le_interval_destroy(struct hci_dev *hdev, void *data,
+=09=09=09=09       int err)
+{
+=09struct le_interval_update *update =3D data;
+
+=09hci_conn_put(update->conn);
+=09kfree(update);
+}
+
+static int update_le_conn_interval(struct sock *sk, struct hci_dev *hdev,
+=09=09=09=09   void *data, u16 len)
+{
+=09struct mgmt_cp_update_le_conn_interval *cp =3D data;
+=09u16 interval =3D le16_to_cpu(cp->interval);
+=09struct le_interval_update *update;
+=09u8 status =3D MGMT_STATUS_INVALID_PARAMS;
+=09struct hci_conn *conn;
+
+=09if (!lmp_le_capable(hdev)) {
+=09=09status =3D MGMT_STATUS_NOT_SUPPORTED;
+=09=09goto complete;
+=09}
+
+=09if ((cp->addr.type !=3D BDADDR_LE_PUBLIC &&
+=09     cp->addr.type !=3D BDADDR_LE_RANDOM) ||
+=09    !bacmp(&cp->addr.bdaddr, BDADDR_ANY) ||
+=09    interval < 6 || interval > 3200)
+=09=09goto complete;
+
+=09hci_dev_lock(hdev);
+=09conn =3D hci_conn_hash_lookup_le(hdev, &cp->addr.bdaddr,
+=09=09=09=09       le_addr_type(cp->addr.type));
+=09if (!conn || conn->state !=3D BT_CONNECTED) {
+=09=09status =3D MGMT_STATUS_NOT_CONNECTED;
+=09=09goto unlock;
+=09}
+
+=09if (conn->role !=3D HCI_ROLE_MASTER) {
+=09=09status =3D MGMT_STATUS_NOT_SUPPORTED;
+=09=09goto unlock;
+=09}
+
+=09update =3D kmalloc_obj(*update);
+=09if (!update) {
+=09=09status =3D MGMT_STATUS_NO_RESOURCES;
+=09=09goto unlock;
+=09}
+
+=09update->conn =3D hci_conn_get(conn);
+=09update->interval =3D interval;
+
+=09if (hci_cmd_sync_queue(hdev, update_le_interval_sync, update,
+=09=09=09       update_le_interval_destroy) < 0) {
+=09=09update_le_interval_destroy(hdev, update, 0);
+=09=09status =3D MGMT_STATUS_FAILED;
+=09} else {
+=09=09status =3D MGMT_STATUS_SUCCESS;
+=09}
+
+unlock:
+=09hci_dev_unlock(hdev);
+complete:
+=09return mgmt_cmd_complete(sk, hdev->id, MGMT_OP_UPDATE_LE_CONN_INTERVAL,
+=09=09=09=09 status, &cp->addr, sizeof(cp->addr));
+}
+
 static int load_conn_param(struct sock *sk, struct hci_dev *hdev, void *da=
ta,
 =09=09=09   u16 len)
 {
@@ -10061,6 +10177,8 @@ static const struct hci_mgmt_handler mgmt_handlers[=
] =3D {
 =09{ mgmt_hci_cmd_sync,       MGMT_HCI_CMD_SYNC_SIZE, HCI_MGMT_VAR_LEN },
 =09{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 =09=09=09=09=09=09HCI_MGMT_VAR_LEN },
+=09[MGMT_OP_UPDATE_LE_CONN_INTERVAL] =3D { update_le_conn_interval,
+=09=09=09=09=09   MGMT_UPDATE_LE_CONN_INTERVAL_SIZE },
 };
=20
 void mgmt_index_added(struct hci_dev *hdev)
--=20
2.56.1


