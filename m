Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929808;
	b=fph2NheZYlOaukzFDOUlMyxY+8thaWEYBz39j4Kp18i+NvyYFOnXoy6DBX1OqIyqV682
	 /dVnKiQvh4xEy1aFwTE+9Gmx2YgOaq0JvGV0NijCzgo5oDjNMJQKaOWGyNxFVeJkQwkuK
	 LgrUKeXokrX7a4Bo/eJjE5Kg4jAuvBBtb0nIw5z3M6pzyv57KjsWkh9ZvhqZJ5Z7WiNnB
	 tyxZhXcypvJyYATI4rlIybZieFEycxLHd5RMy/w8FNk7DJF0rsQfQbHkZG7xpe1IsSvHJ
	 1v5FMa4zneH39BqPl8EkjoUk72QxlNlmtgzE/hku95GqEeEQvnFUOQ3Ra69XRhl6QJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929808;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=081Sbel3lfHdceG/tBgIzV1hoVAvE8jxScBkkTQhhPQ=;
	b=z7sz9jNb0CoMWs0X9VwvJPlNMTz+sbp7BDXXhJLHyFI7XC2SLIEJtRApmQ3BuuOxNL2s
	 KtEwsuyQVTce8b+2UhDEEnZDlV3f3OTbgG/u6+q/EBQhVqqKHp0dAkH0rkpjOdEkXJeQI
	 lAjg/pZX7pAzbHs+wN7/Xj/Dk61h34v4e6wNuelj1pej/Ts87yho11E4vPZCkcRVCGFDa
	 0n/5D1Q9bfvAOEtuHYdeo02Re62ZN6ScCxpyaxeA0JEPZKy7bjTadNrMMVxUy4pWLmFHa
	 PWSE+u8XdsjCBms4VWR9fJNeqApQVg8aKTecI7ZFn6tcrLpiXlY4yZi4ikSDtCFMlGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=biJO2Pzv;
	arc=none smtp.remote-ip=79.135.106.118
Received: from mail-106118.protonmail.ch (mail-106118.protonmail.ch [79.135.106.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76002606A31A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 19:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76002606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=biJO2Pzv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796929803; x=1797189003;
	bh=081Sbel3lfHdceG/tBgIzV1hoVAvE8jxScBkkTQhhPQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=biJO2Pzv+yn3QZ787xMYmij5z0vBb2OWEXPfUPONvdI87JlsxkCzGqGPIP+3zD/tH
	 rRSfN2CweDUSdqgg3JcU4o/k7MfW8FnIF80aiitlIYI0VCSOQSETLL1P4z61LgXsMF
	 QAltpawTespi4yhm4G/n9oz4JPDk+v1U3pP4wiA/KyMKIrw+ry6tNL2vjqfL+/j+rz
	 jh2MMsJFzyVE6pMtH6AjOgXD/Zfh7uhSitBt3dGqjeSzpGAmX5FiBQ8q/7RBw/no4n
	 VNaHAbOeTQMN6CPCs2xHwX+vUpnJjcOn9TYQiqUkGzXcDQQTKOOX2md/pEo2shMOhA
	 OrTaH8AZZgR1w==
Date: Thu, 10 Dec 2026 19:09:58 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com, artu72@gmail.com
Subject: [RFC PATCH v5 2/2] Bluetooth: Load LE connection event length hints through MGMT
Message-ID: <20261210190935.259218-3-cochcoder@proton.me>
In-Reply-To: <20261210190935.259218-1-cochcoder@proton.me>
References: <20261203184044.134357-1-cochcoder@proton.me> <20261204010225.3029996-1-cochcoder@proton.me> <20261210190935.259218-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: 46603f4cb3b2534217383afab0d54942e19307e3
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

LE connection event length hints are connection parameters. Expose
them through a privileged per-peer MGMT command without changing
the existing Load Connection Parameters wire format.

Store hints for future central connections. For a central link that
is up, queue an LE Connection Update using the current connection
parameters and commit the hints only after the update succeeds.
Zero for both values clears the hints. The controller can choose
whether to honor them.

Preserve hints across parameter cleanup, resolve pending RPA links and
protect IRK access with RCU. Wait for updates to complete, handle links
in configuration, and report failed or stale hint commits to MGMT.

Codex folded the supplied MGMT and hint lifetime fixes and prepared
the offline validation.

AI assistance: gpt-6.1-sol

Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
 include/net/bluetooth/hci_core.h |   9 ++
 include/net/bluetooth/mgmt.h     |   8 ++
 net/bluetooth/hci_conn.c         |  10 +-
 net/bluetooth/hci_core.c         |   3 +
 net/bluetooth/hci_event.c        |  22 +++-
 net/bluetooth/hci_sync.c         |  65 ++++++++---
 net/bluetooth/mgmt.c             | 195 +++++++++++++++++++++++++++++++
 7 files changed, 290 insertions(+), 22 deletions(-)

diff --git a/include/net/bluetooth/hci_core.h b/include/net/bluetooth/hci_c=
ore.h
index 94b1e0c57..e79b0302a 100644
--- a/include/net/bluetooth/hci_core.h
+++ b/include/net/bluetooth/hci_core.h
@@ -787,6 +787,8 @@ struct hci_conn {
 =09__u16=09=09le_conn_min_interval;
 =09__u16=09=09le_conn_max_interval;
 =09__u16=09=09le_conn_interval;
+=09__le16=09=09le_min_ce_len;
+=09__le16=09=09le_max_ce_len;
 =09__u16=09=09le_conn_latency;
 =09__u16=09=09le_supv_timeout;
 =09__u16=09=09le_rate_interval;
@@ -886,6 +888,8 @@ struct hci_conn_params {
 =09u16 conn_max_interval;
 =09u16 conn_latency;
 =09u16 supervision_timeout;
+=09__le16 min_ce_len;
+=09__le16 max_ce_len;
=20
 =09u16 rate_min_interval;
 =09u16 rate_max_interval;
@@ -1950,6 +1954,11 @@ int hci_bdaddr_list_del_with_irk(struct list_head *l=
ist, bdaddr_t *bdaddr,
 =09=09=09=09 u8 type);
 void hci_bdaddr_list_clear(struct list_head *list);
=20
+static inline bool hci_conn_params_has_ce_len(const struct hci_conn_params=
 *p)
+{
+=09return p->min_ce_len || p->max_ce_len;
+}
+
 struct hci_conn_params *hci_conn_params_lookup(struct hci_dev *hdev,
 =09=09=09=09=09       bdaddr_t *addr, u8 addr_type);
 struct hci_conn_params *hci_conn_params_add(struct hci_dev *hdev,
diff --git a/include/net/bluetooth/mgmt.h b/include/net/bluetooth/mgmt.h
index 17bdd6345..786039374 100644
--- a/include/net/bluetooth/mgmt.h
+++ b/include/net/bluetooth/mgmt.h
@@ -912,6 +912,14 @@ struct mgmt_cp_load_conn_subrate {
 } __packed;
 #define MGMT_LOAD_CONN_SUBRATE_SIZE=092
=20
+#define MGMT_OP_LOAD_CONN_EVENT_LEN=090x005D
+struct mgmt_cp_load_conn_event_len {
+=09struct mgmt_addr_info addr;
+=09__le16 min_ce_len;
+=09__le16 max_ce_len;
+} __packed;
+#define MGMT_LOAD_CONN_EVENT_LEN_SIZE=0911
+
 #define MGMT_EV_CMD_COMPLETE=09=090x0001
 struct mgmt_ev_cmd_complete {
 =09__le16=09opcode;
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 0a4dec70b..94dfd5809 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -117,6 +117,10 @@ void hci_connect_le_scan_cleanup(struct hci_conn *conn=
, u8 status)
=20
 =09switch (params->auto_connect) {
 =09case HCI_AUTO_CONN_EXPLICIT:
+=09=09if (hci_conn_params_has_ce_len(params)) {
+=09=09=09params->auto_connect =3D HCI_AUTO_CONN_DISABLED;
+=09=09=09break;
+=09=09}
 =09=09hci_conn_params_del(hdev, bdaddr, bdaddr_type);
 =09=09/* return instead of break to avoid duplicate scan update */
 =09=09return;
@@ -536,9 +540,9 @@ static int le_conn_update_sync(struct hci_dev *hdev, vo=
id *data)
 =09cp.conn_interval_max=09=3D cpu_to_le16(d->max);
 =09cp.conn_latency=09=09=3D cpu_to_le16(d->latency);
 =09cp.supervision_timeout=09=3D cpu_to_le16(d->to_multiplier);
-=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
-=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
-=09timeout=09=09=09=3D conn->conn_timeout;
+=09cp.min_ce_len=09=09=3D conn->le_min_ce_len;
+=09cp.max_ce_len=09=09=3D conn->le_max_ce_len;
+=09timeout=09=09=09=3D conn->conn_timeout ?: HCI_LE_CONN_TIMEOUT;
=20
 =09hci_dev_unlock(hdev);
=20
diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index d7ab192ff..90cfd6cd7 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -2485,6 +2485,9 @@ void hci_conn_params_clear_disabled(struct hci_dev *h=
dev)
 =09=09if (params->auto_connect !=3D HCI_AUTO_CONN_DISABLED)
 =09=09=09continue;
=20
+=09=09if (hci_conn_params_has_ce_len(params))
+=09=09=09continue;
+
 =09=09/* If trying to establish one time connection to disabled
 =09=09 * device, leave the params, but mark them as just once.
 =09=09 */
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index ad75894d5..3854b499f 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -6580,6 +6580,16 @@ static void le_conn_complete_evt(struct hci_dev *hde=
v, u8 status,
 =09conn->le_supv_timeout =3D supervision_timeout;
 =09le_conn_update_rate(hdev, conn);
=20
+=09/* Covers accept list connections, and hints changed while an RPA
+=09 * kept MGMT from finding the pending connection.
+=09 */
+=09if (conn->role =3D=3D HCI_ROLE_MASTER) {
+=09=09params =3D hci_conn_params_lookup(hdev, &conn->dst,
+=09=09=09=09=09=09conn->dst_type);
+=09=09conn->le_min_ce_len =3D params ? params->min_ce_len : 0;
+=09=09conn->le_max_ce_len =3D params ? params->max_ce_len : 0;
+=09}
+
 =09hci_debugfs_create_conn(conn);
 =09hci_conn_add_sysfs(conn);
=20
@@ -6609,8 +6619,12 @@ static void le_conn_complete_evt(struct hci_dev *hde=
v, u8 status,
=20
 =09=09=09switch (params->auto_connect) {
 =09=09=09case HCI_AUTO_CONN_EXPLICIT:
-=09=09=09=09hci_conn_params_del(hdev, &conn->dst,
-=09=09=09=09=09=09    conn->dst_type);
+=09=09=09=09if (hci_conn_params_has_ce_len(params))
+=09=09=09=09=09params->auto_connect =3D
+=09=09=09=09=09=09HCI_AUTO_CONN_DISABLED;
+=09=09=09=09else
+=09=09=09=09=09hci_conn_params_del(hdev, &conn->dst,
+=09=09=09=09=09=09=09    conn->dst_type);
 =09=09=09=09break;
 =09=09=09case HCI_AUTO_CONN_REPORT:
 =09=09=09=09hci_pend_le_list_add(params,
@@ -7675,8 +7689,8 @@ static void hci_le_remote_conn_param_req_evt(struct h=
ci_dev *hdev, void *data,
 =09cp.interval_max =3D ev->interval_max;
 =09cp.latency =3D ev->latency;
 =09cp.timeout =3D ev->timeout;
-=09cp.min_ce_len =3D 0;
-=09cp.max_ce_len =3D 0;
+=09cp.min_ce_len =3D hcon->le_min_ce_len;
+=09cp.max_ce_len =3D hcon->le_max_ce_len;
=20
 =09hci_send_cmd(hdev, HCI_OP_LE_CONN_PARAM_REQ_REPLY, sizeof(cp), &cp);
=20
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 0ce14b76b..eae707252 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -7713,7 +7713,8 @@ static int hci_le_directed_advertising_sync(struct hc=
i_dev *hdev,
 }
=20
 static void set_ext_conn_params(struct hci_conn *conn,
-=09=09=09=09struct hci_cp_le_ext_conn_param *p)
+=09=09=09=09struct hci_cp_le_ext_conn_param *p,
+=09=09=09=09__le16 min_ce_len, __le16 max_ce_len)
 {
 =09struct hci_dev *hdev =3D conn->hdev;
=20
@@ -7725,12 +7726,13 @@ static void set_ext_conn_params(struct hci_conn *co=
nn,
 =09p->conn_interval_max =3D cpu_to_le16(conn->le_conn_max_interval);
 =09p->conn_latency =3D cpu_to_le16(conn->le_conn_latency);
 =09p->supervision_timeout =3D cpu_to_le16(conn->le_supv_timeout);
-=09p->min_ce_len =3D cpu_to_le16(0x0000);
-=09p->max_ce_len =3D cpu_to_le16(0x0000);
+=09p->min_ce_len =3D min_ce_len;
+=09p->max_ce_len =3D max_ce_len;
 }
=20
 static int hci_le_ext_create_conn_sync(struct hci_dev *hdev,
-=09=09=09=09       struct hci_conn *conn, u8 own_addr_type)
+=09=09=09=09       struct hci_conn *conn, u8 own_addr_type,
+=09=09=09=09       __le16 min_ce_len, __le16 max_ce_len)
 {
 =09struct hci_cp_le_ext_create_conn *cp;
 =09struct hci_cp_le_ext_conn_param *p;
@@ -7751,7 +7753,7 @@ static int hci_le_ext_create_conn_sync(struct hci_dev=
 *hdev,
 =09if (scan_1m(hdev) && (conn->le_adv_phy =3D=3D HCI_ADV_PHY_1M ||
 =09=09=09      conn->le_adv_sec_phy =3D=3D HCI_ADV_PHY_1M)) {
 =09=09cp->phys |=3D LE_SCAN_PHY_1M;
-=09=09set_ext_conn_params(conn, p);
+=09=09set_ext_conn_params(conn, p, min_ce_len, max_ce_len);
=20
 =09=09p++;
 =09=09plen +=3D sizeof(*p);
@@ -7760,7 +7762,7 @@ static int hci_le_ext_create_conn_sync(struct hci_dev=
 *hdev,
 =09if (scan_2m(hdev) && (conn->le_adv_phy =3D=3D HCI_ADV_PHY_2M ||
 =09=09=09      conn->le_adv_sec_phy =3D=3D HCI_ADV_PHY_2M)) {
 =09=09cp->phys |=3D LE_SCAN_PHY_2M;
-=09=09set_ext_conn_params(conn, p);
+=09=09set_ext_conn_params(conn, p, min_ce_len, max_ce_len);
=20
 =09=09p++;
 =09=09plen +=3D sizeof(*p);
@@ -7769,7 +7771,7 @@ static int hci_le_ext_create_conn_sync(struct hci_dev=
 *hdev,
 =09if (scan_coded(hdev) && (conn->le_adv_phy =3D=3D HCI_ADV_PHY_CODED ||
 =09=09=09=09 conn->le_adv_sec_phy =3D=3D HCI_ADV_PHY_CODED)) {
 =09=09cp->phys |=3D LE_SCAN_PHY_CODED;
-=09=09set_ext_conn_params(conn, p);
+=09=09set_ext_conn_params(conn, p, min_ce_len, max_ce_len);
=20
 =09=09plen +=3D sizeof(*p);
 =09}
@@ -7784,6 +7786,8 @@ static int hci_le_create_conn_sync(struct hci_dev *hd=
ev, void *data)
 {
 =09struct hci_cp_le_create_conn cp;
 =09struct hci_conn_params *params;
+=09struct smp_irk *irk;
+=09__le16 min_ce_len, max_ce_len;
 =09u8 own_addr_type;
 =09int err;
 =09struct hci_conn *conn =3D data;
@@ -7826,19 +7830,37 @@ static int hci_le_create_conn_sync(struct hci_dev *=
hdev, void *data)
=20
 =09hci_dev_lock(hdev);
=20
-=09params =3D hci_conn_params_lookup(hdev, &conn->dst, conn->dst_type);
+=09/* Parameters are keyed by identity, not the RPA used to connect.
+=09 * SMP can free an IRK without hdev->lock, so stay in an RCU read
+=09 * section while using it.
+=09 */
+=09rcu_read_lock();
+=09irk =3D hci_get_irk(hdev, &conn->dst, conn->dst_type);
+=09if (irk)
+=09=09params =3D hci_conn_params_lookup(hdev, &irk->bdaddr,
+=09=09=09=09=09=09irk->addr_type);
+=09else
+=09=09params =3D hci_conn_params_lookup(hdev, &conn->dst, conn->dst_type);
+=09rcu_read_unlock();
 =09if (params) {
 =09=09conn->le_conn_min_interval =3D params->conn_min_interval;
 =09=09conn->le_conn_max_interval =3D params->conn_max_interval;
 =09=09conn->le_conn_latency =3D params->conn_latency;
 =09=09conn->le_supv_timeout =3D params->supervision_timeout;
+=09=09conn->le_min_ce_len =3D params->min_ce_len;
+=09=09conn->le_max_ce_len =3D params->max_ce_len;
 =09} else {
 =09=09conn->le_conn_min_interval =3D hdev->le_conn_min_interval;
 =09=09conn->le_conn_max_interval =3D hdev->le_conn_max_interval;
 =09=09conn->le_conn_latency =3D hdev->le_conn_latency;
 =09=09conn->le_supv_timeout =3D hdev->le_supv_timeout;
+=09=09conn->le_min_ce_len =3D 0;
+=09=09conn->le_max_ce_len =3D 0;
 =09}
=20
+=09min_ce_len =3D conn->le_min_ce_len;
+=09max_ce_len =3D conn->le_max_ce_len;
+
 =09hci_dev_unlock(hdev);
=20
 =09/* If controller is scanning, we stop it since some controllers are
@@ -7867,7 +7889,8 @@ static int hci_le_create_conn_sync(struct hci_dev *hd=
ev, void *data)
=20
 =09/* Send command LE Extended Create Connection if supported */
 =09if (use_ext_conn(hdev)) {
-=09=09err =3D hci_le_ext_create_conn_sync(hdev, conn, own_addr_type);
+=09=09err =3D hci_le_ext_create_conn_sync(hdev, conn, own_addr_type,
+=09=09=09=09=09=09  min_ce_len, max_ce_len);
 =09=09goto done;
 =09}
=20
@@ -7883,8 +7906,8 @@ static int hci_le_create_conn_sync(struct hci_dev *hd=
ev, void *data)
 =09cp.conn_interval_max =3D cpu_to_le16(conn->le_conn_max_interval);
 =09cp.conn_latency =3D cpu_to_le16(conn->le_conn_latency);
 =09cp.supervision_timeout =3D cpu_to_le16(conn->le_supv_timeout);
-=09cp.min_ce_len =3D cpu_to_le16(0x0000);
-=09cp.max_ce_len =3D cpu_to_le16(0x0000);
+=09cp.min_ce_len =3D min_ce_len;
+=09cp.max_ce_len =3D max_ce_len;
=20
 =09/* BLUETOOTH CORE SPECIFICATION Version 5.3 | Vol 4, Part E page 2261:
 =09 *
@@ -8378,6 +8401,14 @@ int hci_le_conn_update_sync(struct hci_dev *hdev, st=
ruct hci_conn *conn,
 =09=09=09    struct hci_conn_params *params)
 {
 =09struct hci_cp_le_conn_update cp;
+=09u32 timeout;
+
+=09hci_dev_lock(hdev);
+=09if (!hci_conn_valid(hdev, conn) ||
+=09    (conn->state !=3D BT_CONNECTED && conn->state !=3D BT_CONFIG)) {
+=09=09hci_dev_unlock(hdev);
+=09=09return -ENOTCONN;
+=09}
=20
 =09memset(&cp, 0, sizeof(cp));
 =09cp.handle=09=09=3D cpu_to_le16(conn->handle);
@@ -8385,11 +8416,15 @@ int hci_le_conn_update_sync(struct hci_dev *hdev, s=
truct hci_conn *conn,
 =09cp.conn_interval_max=09=3D cpu_to_le16(params->conn_max_interval);
 =09cp.conn_latency=09=09=3D cpu_to_le16(params->conn_latency);
 =09cp.supervision_timeout=09=3D cpu_to_le16(params->supervision_timeout);
-=09cp.min_ce_len=09=09=3D cpu_to_le16(0x0000);
-=09cp.max_ce_len=09=09=3D cpu_to_le16(0x0000);
+=09cp.min_ce_len=09=09=3D conn->le_min_ce_len;
+=09cp.max_ce_len=09=09=3D conn->le_max_ce_len;
+=09timeout=09=09=09=3D conn->conn_timeout ?: HCI_LE_CONN_TIMEOUT;
+=09hci_dev_unlock(hdev);
=20
-=09return __hci_cmd_sync_status(hdev, HCI_OP_LE_CONN_UPDATE,
-=09=09=09=09     sizeof(cp), &cp, HCI_CMD_TIMEOUT);
+=09/* Wait for completion so that the next queued update sees the new
+=09 * conn fields and cannot consume this update's event.
+=09 */
+=09return hci_le_conn_update_wait_sync(hdev, &cp, timeout);
 }
=20
 static int hci_le_conn_rate_request_sync(struct hci_dev *hdev, void *data)
diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 24bab42e2..b5a49da84 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -130,6 +130,7 @@ static const u16 mgmt_commands[] =3D {
 =09MGMT_OP_MESH_SEND,
 =09MGMT_OP_MESH_SEND_CANCEL,
 =09MGMT_OP_HCI_CMD_SYNC,
+=09MGMT_OP_LOAD_CONN_EVENT_LEN,
 };
=20
 static const u16 mgmt_events[] =3D {
@@ -8590,6 +8591,199 @@ static int load_conn_subrate(struct sock *sk, struc=
t hci_dev *hdev, void *data,
 =09=09=09=09 NULL, 0);
 }
=20
+static int conn_event_len_sync(struct hci_dev *hdev, void *data)
+{
+=09struct mgmt_pending_cmd *cmd =3D data;
+=09struct mgmt_cp_load_conn_event_len *param =3D cmd->param;
+=09struct hci_conn *conn =3D cmd->user_data;
+=09struct hci_cp_le_conn_update cp =3D {};
+=09u32 timeout;
+
+=09hci_dev_lock(hdev);
+=09if (!hci_conn_valid(hdev, conn) ||
+=09    (conn->state !=3D BT_CONNECTED && conn->state !=3D BT_CONFIG)) {
+=09=09hci_dev_unlock(hdev);
+=09=09return -ENOTCONN;
+=09}
+
+=09/* A legacy update would replace non-legacy rate parameters. */
+=09if (conn->le_subrate > 1 ||
+=09    (conn->le_rate_interval &&
+=09     (conn->le_rate_interval !=3D conn->le_conn_interval * 10 ||
+=09      conn->le_rate_latency !=3D conn->le_conn_latency ||
+=09      conn->le_rate_supv_timeout !=3D conn->le_supv_timeout))) {
+=09=09hci_dev_unlock(hdev);
+=09=09return -EOPNOTSUPP;
+=09}
+
+=09cp.handle =3D cpu_to_le16(conn->handle);
+=09cp.conn_interval_min =3D cpu_to_le16(conn->le_conn_interval);
+=09cp.conn_interval_max =3D cp.conn_interval_min;
+=09cp.conn_latency =3D cpu_to_le16(conn->le_conn_latency);
+=09cp.supervision_timeout =3D cpu_to_le16(conn->le_supv_timeout);
+=09cp.min_ce_len =3D param->min_ce_len;
+=09cp.max_ce_len =3D param->max_ce_len;
+=09timeout =3D conn->conn_timeout ?: HCI_LE_CONN_TIMEOUT;
+=09hci_dev_unlock(hdev);
+
+=09return hci_le_conn_update_wait_sync(hdev, &cp, timeout);
+}
+
+/* Caller holds hdev->lock. Clearing an unknown peer is a no-op. */
+static int conn_event_len_commit(struct hci_dev *hdev, struct hci_conn *co=
nn,
+=09=09=09=09 struct mgmt_cp_load_conn_event_len *cp, u8 type)
+{
+=09struct hci_conn_params *params;
+
+=09if (conn && hci_conn_valid(hdev, conn)) {
+=09=09conn->le_min_ce_len =3D cp->min_ce_len;
+=09=09conn->le_max_ce_len =3D cp->max_ce_len;
+=09}
+
+=09params =3D hci_conn_params_lookup(hdev, &cp->addr.bdaddr, type);
+=09if (!params) {
+=09=09if (!cp->min_ce_len && !cp->max_ce_len)
+=09=09=09return 0;
+=09=09params =3D hci_conn_params_add(hdev, &cp->addr.bdaddr, type);
+=09=09if (!params)
+=09=09=09return -ENOMEM;
+=09}
+
+=09params->min_ce_len =3D cp->min_ce_len;
+=09params->max_ce_len =3D cp->max_ce_len;
+=09return 0;
+}
+
+static u8 conn_event_len_status(int err)
+{
+=09switch (err) {
+=09case -ETIMEDOUT:
+=09=09return MGMT_STATUS_TIMEOUT;
+=09case -ENOTCONN:
+=09=09return MGMT_STATUS_NOT_CONNECTED;
+=09default:
+=09=09return mgmt_status(err);
+=09}
+}
+
+static void conn_event_len_complete(struct hci_dev *hdev, void *data, int =
err)
+{
+=09struct mgmt_pending_cmd *cmd =3D data;
+=09struct mgmt_cp_load_conn_event_len *cp =3D cmd->param;
+=09struct hci_conn *conn =3D cmd->user_data;
+
+=09if (!err) {
+=09=09hci_dev_lock(hdev);
+=09=09/* Once the link is going away a newer command may already
+=09=09 * have stored its values directly: do not overwrite them.
+=09=09 */
+=09=09if (!hci_conn_valid(hdev, conn) ||
+=09=09    (conn->state !=3D BT_CONNECTED && conn->state !=3D BT_CONFIG))
+=09=09=09err =3D -ENOTCONN;
+=09=09else
+=09=09=09err =3D conn_event_len_commit(hdev, conn, cp,
+=09=09=09=09=09=09    le_addr_type(cp->addr.type));
+=09=09hci_dev_unlock(hdev);
+=09}
+
+=09mgmt_cmd_complete(cmd->sk, hdev->id, cmd->opcode,
+=09=09=09  conn_event_len_status(err), NULL, 0);
+=09hci_conn_put(conn);
+=09mgmt_pending_free(cmd);
+}
+
+/* A connection attempt toward a peer with an IRK is tracked under the cac=
hed
+ * RPA, so look for that one too. Caller holds hdev->lock.
+ */
+static struct hci_conn *conn_event_len_lookup(struct hci_dev *hdev,
+=09=09=09=09=09      bdaddr_t *bdaddr, u8 type)
+{
+=09struct smp_irk *irk;
+=09bdaddr_t rpa;
+
+=09rcu_read_lock();
+=09irk =3D hci_find_irk_by_addr(hdev, bdaddr, type);
+=09bacpy(&rpa, irk ? &irk->rpa : BDADDR_ANY);
+=09rcu_read_unlock();
+
+=09if (bacmp(&rpa, BDADDR_ANY)) {
+=09=09struct hci_conn *conn;
+
+=09=09conn =3D hci_conn_hash_lookup_le(hdev, &rpa, ADDR_LE_DEV_RANDOM);
+=09=09if (conn)
+=09=09=09return conn;
+=09}
+
+=09return hci_conn_hash_lookup_le(hdev, bdaddr, type);
+}
+
+static int load_conn_event_len(struct sock *sk, struct hci_dev *hdev,
+=09=09=09       void *data, u16 len)
+{
+=09struct mgmt_cp_load_conn_event_len *cp =3D data;
+=09struct hci_conn *conn;
+=09u8 status;
+=09u8 type;
+
+=09if (!lmp_le_capable(hdev))
+=09=09return mgmt_cmd_status(sk, hdev->id, MGMT_OP_LOAD_CONN_EVENT_LEN,
+=09=09=09=09       MGMT_STATUS_NOT_SUPPORTED);
+
+=09if (cp->addr.type !=3D BDADDR_LE_PUBLIC && cp->addr.type !=3D BDADDR_LE=
_RANDOM)
+=09=09goto invalid;
+=09type =3D le_addr_type(cp->addr.type);
+
+=09if (!bacmp(&cp->addr.bdaddr, BDADDR_ANY) ||
+=09    !hci_is_identity_address(&cp->addr.bdaddr, type) ||
+=09    le16_to_cpu(cp->min_ce_len) > le16_to_cpu(cp->max_ce_len))
+=09=09goto invalid;
+
+=09hci_dev_lock(hdev);
+=09conn =3D conn_event_len_lookup(hdev, &cp->addr.bdaddr, type);
+=09if (conn && conn->role =3D=3D HCI_ROLE_MASTER && conn->state =3D=3D BT_=
CONNECT) {
+=09=09status =3D MGMT_STATUS_BUSY;
+=09=09goto done;
+=09}
+
+=09if (conn && conn->role =3D=3D HCI_ROLE_MASTER &&
+=09    (conn->state =3D=3D BT_CONFIG || conn->state =3D=3D BT_CONNECTED)) =
{
+=09=09struct mgmt_pending_cmd *cmd;
+=09=09int err;
+
+=09=09cmd =3D mgmt_pending_new(sk, MGMT_OP_LOAD_CONN_EVENT_LEN, hdev,
+=09=09=09=09       data, len);
+=09=09if (!cmd) {
+=09=09=09status =3D MGMT_STATUS_NO_RESOURCES;
+=09=09=09goto done;
+=09=09}
+
+=09=09cmd->user_data =3D hci_conn_get(conn);
+=09=09err =3D hci_cmd_sync_queue(hdev, conn_event_len_sync, cmd,
+=09=09=09=09=09 conn_event_len_complete);
+=09=09if (err) {
+=09=09=09hci_conn_put(conn);
+=09=09=09mgmt_pending_free(cmd);
+=09=09=09status =3D mgmt_status(err);
+=09=09=09goto done;
+=09=09}
+
+=09=09hci_dev_unlock(hdev);
+=09=09return 0;
+=09}
+
+=09status =3D conn_event_len_commit(hdev, NULL, cp, type) ?
+=09=09 MGMT_STATUS_NO_RESOURCES : MGMT_STATUS_SUCCESS;
+
+done:
+=09hci_dev_unlock(hdev);
+=09return mgmt_cmd_complete(sk, hdev->id, MGMT_OP_LOAD_CONN_EVENT_LEN,
+=09=09=09=09 status, NULL, 0);
+
+invalid:
+=09return mgmt_cmd_status(sk, hdev->id, MGMT_OP_LOAD_CONN_EVENT_LEN,
+=09=09=09       MGMT_STATUS_INVALID_PARAMS);
+}
+
 static int set_external_config(struct sock *sk, struct hci_dev *hdev,
 =09=09=09       void *data, u16 len)
 {
@@ -10058,6 +10252,7 @@ static const struct hci_mgmt_handler mgmt_handlers[=
] =3D {
 =09{ mgmt_hci_cmd_sync,       MGMT_HCI_CMD_SYNC_SIZE, HCI_MGMT_VAR_LEN },
 =09{ load_conn_subrate,       MGMT_LOAD_CONN_SUBRATE_SIZE,
 =09=09=09=09=09=09HCI_MGMT_VAR_LEN },
+=09{ load_conn_event_len,     MGMT_LOAD_CONN_EVENT_LEN_SIZE },
 };
=20
 void mgmt_index_added(struct hci_dev *hdev)

