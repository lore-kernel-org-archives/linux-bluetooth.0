Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660164;
	b=4a8oBO4F1eFdubu3big80/sEjSr4r7dUCO/D3CnnlgEwBhUmFzCSWBCfWdt2J/L4bK6W
	 LuERKnshbVCYjtjD4LZ9xSrJRjd3HDUgCGT94PLWXh3OKZG4vMxqx+0uML7KYabeqsYgu
	 fSXOnl1sp6Lt7e1W6EhxpUBB2NzN1YYxmPYYFiUVl8MTVtoffiHS5yP/woogPWd0OUJsT
	 0AHDPX3ZgK+ICLNjwP6m7ZqrGSGdlC2tQNjDA5YjB3HbzMSEGH0DACKdajYY08c+LVUt9
	 A1/wXToq/21+dUes71fDSddEyiow8MAZbb+Qjg4rTrUF+eQ+pMJRGSZ6aI6Kwh8i7TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660164;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=yW0VE2ll5XX4vHNo3gKUjGREjwHLsM4VYPhEzhk1pGg=;
	b=nkT1fqkkrZ23LGGaJsKoeZD6MvwI0VsEAwttl6g1AnNiRGr+ZD4G4Rr3AUoqzFKw7pP2
	 nan5q758hkDqdfG+Gg6A7avLhji6Bz4MtyZEmq5UkMWNjLa4UNfJwbwi6wkfO2uq1R9SH
	 lI2xUfPeiQXjk7vpjUa+px5Gnl/YN5/f1d7M5KmMtIO5JR+9v/VyVfUeDdJ5RzHSbmBxt
	 xhavJ9pDG3OwwBzpB4AExM5LjPquP5TWgZATn8Awz15P+HTgdgNb5yeweaiIsW17YXbUl
	 AZIt0m/5b+e7GiXPhPVCw67f8WO51PSU15DffH4eo5VhVHQ+cm/PA1nEGKF1Yfr68Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fJuZdciT;
	arc=none smtp.remote-ip=109.224.244.121
Received: from mail-244121.protonmail.ch (mail-244121.protonmail.ch [109.224.244.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB2D606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 06:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB2D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=fJuZdciT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797660161; x=1797919361;
	bh=yW0VE2ll5XX4vHNo3gKUjGREjwHLsM4VYPhEzhk1pGg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fJuZdciTyVhmuoVNcTipmf4g3VzIvEb4aX6anaUqXVI1qFmw8Qeb+yalmVz204gHQ
	 5BVTz2Uv53ykJm9N7Al4vo03MI7CiGGN31xxB6aEKCZmaXcWO0oLHCr06aredIO0xi
	 fSCT89yKPy2BfiuJfJejMokg2En88W/zV1J//3hJRY633OZK7amOPHG1w1fD08bzd9
	 R0Xv7JewoI7EtGHpf7tgyC2N2R9zUKNkRxZdUDTDhMqyy+se8CcINp2hg2ft+uzl88
	 5SBG1poTbkJx54OVpYZ5gWlKUDODwHW3XdS+c0UORaII+LXtoDg6O0HIPOAjGutR8J
	 lMsRabFdS2LqA==
Date: Sat, 19 Dec 2026 06:02:37 +0000
To: linux-bluetooth@vger.kernel.org
From: Kyle Pepper <cochcoder@proton.me>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, artu72@gmail.com, Kyle Pepper <cochcoder@proton.me>
Subject: [RFC PATCH 2/2] Bluetooth: btmtk: Request LE PHY update on MT7922 central links
Message-ID: <20261219060120.116861-3-cochcoder@proton.me>
In-Reply-To: <20261219060120.116861-1-cochcoder@proton.me>
References: <20261219060120.116861-1-cochcoder@proton.me>
Feedback-ID: 97716137:user:proton
X-Pm-Message-ID: cedbea01693191496254b772dcf6372cbb3acc39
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

MT7922 accepts LE Set Default PHY with 1M, 2M and Coded enabled,
but some Nucleus 8 connections stay on 1M until the host sends LE Set
PHY. On the same peer, AX210 moves to 2M without a host request.

Send LE Set PHY after remote feature exchange on new MT7922 central
links where 1M and 2M are preferred and no PHY update has arrived.
Keep 1M available and leave Coded and HDT selection alone. Serialize the
command and wait only for Command Status in the worker.

Link: https://lore.kernel.org/linux-bluetooth/8d9189b77a33ba6c0f5554979bb49=
7c262312bcb.1797037665.git.cochcoder@proton.me/
AI assistance: gpt-6.2-sol

Signed-off-by: Kyle Pepper <cochcoder@proton.me>
---
 drivers/bluetooth/btmtk.c        |  6 ++--
 include/net/bluetooth/hci.h      |  7 ++++
 include/net/bluetooth/hci_sync.h |  1 +
 net/bluetooth/hci_event.c        |  3 ++
 net/bluetooth/hci_sync.c         | 60 ++++++++++++++++++++++++++++++++
 5 files changed, 75 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btmtk.c b/drivers/bluetooth/btmtk.c
index 1869815..283695c 100644
--- a/drivers/bluetooth/btmtk.c
+++ b/drivers/bluetooth/btmtk.c
@@ -1858,9 +1858,11 @@ int btmtk_usb_setup(struct hci_dev *hdev)
=20
 =09btmtk_data->dev_id =3D dev_id;
=20
-=09/* MT7922 needs per-link requests despite suggested defaults. */
-=09if (dev_id =3D=3D 0x7922)
+=09if (dev_id =3D=3D 0x7922) {
+=09=09/* MT7922 needs a per-link request despite suggested defaults. */
 =09=09hci_set_quirk(hdev, HCI_QUIRK_NEEDS_LE_SET_DATA_LEN);
+=09=09hci_set_quirk(hdev, HCI_QUIRK_NEEDS_LE_SET_PHY);
+=09}
=20
 =09err =3D btmtk_register_coredump(hdev, btmtk_data->drv_name, fw_version)=
;
 =09if (err < 0)
diff --git a/include/net/bluetooth/hci.h b/include/net/bluetooth/hci.h
index ac64780..7a08203 100644
--- a/include/net/bluetooth/hci.h
+++ b/include/net/bluetooth/hci.h
@@ -380,6 +380,13 @@ enum {
 =09 */
 =09HCI_QUIRK_BROKEN_READ_PAGE_SCAN_TYPE,
=20
+=09/*
+=09 * When this quirk is set, the host requests a PHY update after LE
+=09 * feature exchange on central links where 1M and 2M are preferred.
+=09 * Set this during controller setup.
+=09 */
+=09HCI_QUIRK_NEEDS_LE_SET_PHY,
+
 =09__HCI_NUM_QUIRKS,
 };
=20
diff --git a/include/net/bluetooth/hci_sync.h b/include/net/bluetooth/hci_s=
ync.h
index eab827d..8c8fd23 100644
--- a/include/net/bluetooth/hci_sync.h
+++ b/include/net/bluetooth/hci_sync.h
@@ -196,6 +196,7 @@ int hci_le_read_remote_features(struct hci_conn *conn);
 int hci_acl_change_pkt_type(struct hci_conn *conn, u16 pkt_type);
 int hci_le_set_phy(struct hci_conn *conn, u8 tx_phys, u8 rx_phys, u16 phy_=
opts);
 int hci_le_set_data_len(struct hci_conn *conn);
+void hci_le_reapply_phy(struct hci_conn *conn);
 int hci_le_set_cig_params_sync(struct hci_dev *hdev, u8 cig_id);
 int hci_le_create_big_sync(struct hci_conn *conn, struct bt_iso_qos_ext *q=
os,
 =09=09=09   u8 num_bis);
diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index 98070f5..49ad07a 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -7504,6 +7504,8 @@ static void hci_le_remote_feat_complete_evt(struct hc=
i_dev *hdev, void *data,
 =09=09=09    (conn->le_features[0] & HCI_LE_DATA_LEN_EXT) &&
 =09=09=09    hdev->le_def_tx_len > 27)
 =09=09=09=09hci_le_set_data_len(conn);
+
+=09=09=09hci_le_reapply_phy(conn);
 =09=09}
=20
 =09=09if (conn->state =3D=3D BT_CONFIG) {
@@ -8215,6 +8217,7 @@ static void hci_le_read_all_remote_features_evt(struc=
t hci_dev *hdev,
 =09=09=09conn->le_rx_def_phys &=3D ~HCI_LE_SET_PHY_HDT;
 =09=09}
=20
+=09=09hci_le_reapply_phy(conn);
 =09=09hci_le_eks_oppt_encrypt(conn);
 =09}
=20
diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index ece4d8e..c613c24 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -8835,6 +8835,66 @@ int hci_le_set_phy(struct hci_conn *conn, u8 tx_phys=
, u8 rx_phys, u16 phy_opts)
 =09return (err =3D=3D -EEXIST) ? 0 : err;
 }
=20
+static void le_reapply_phy_complete(struct hci_dev *hdev, void *data, int =
err)
+{
+=09hci_conn_put(data);
+}
+
+static int le_reapply_phy_sync(struct hci_dev *hdev, void *data)
+{
+=09const u8 phys =3D HCI_LE_SET_PHY_1M | HCI_LE_SET_PHY_2M;
+=09struct hci_cp_le_set_phy cp =3D {};
+=09struct hci_conn *conn =3D data;
+=09u8 rx_phys;
+
+=09hci_dev_lock(hdev);
+
+=09if (!hci_conn_valid(hdev, conn) || HCI_CONN_HANDLE_UNSET(conn->handle) =
||
+=09    (conn->state !=3D BT_CONNECTED && conn->state !=3D BT_CONFIG)) {
+=09=09hci_dev_unlock(hdev);
+=09=09return -ECANCELED;
+=09}
+
+=09rx_phys =3D hdev->le_rx_def_phys;
+=09if (!(conn->le_features[1] & HCI_LE_PHY_CODED))
+=09=09rx_phys &=3D ~HCI_LE_SET_PHY_CODED;
+
+=09/* Keep 1M available and leave other PHY policies alone. */
+=09if (conn->le_tx_phy || conn->le_rx_phy ||
+=09    conn->le_tx_def_phys !=3D phys || conn->le_rx_def_phys !=3D phys ||
+=09    rx_phys !=3D phys) {
+=09=09hci_dev_unlock(hdev);
+=09=09return 0;
+=09}
+
+=09cp.handle =3D cpu_to_le16(conn->handle);
+=09cp.tx_phys =3D phys;
+=09cp.rx_phys =3D phys;
+
+=09hci_dev_unlock(hdev);
+
+=09/* Wait for Command Status, without holding up the next ACL for the
+=09 * over-the-air PHY update.
+=09 */
+=09return __hci_cmd_sync_status(hdev, HCI_OP_LE_SET_PHY, sizeof(cp), &cp,
+=09=09=09=09     HCI_CMD_TIMEOUT);
+}
+
+void hci_le_reapply_phy(struct hci_conn *conn)
+{
+=09struct hci_dev *hdev =3D conn->hdev;
+
+=09if (!hci_test_quirk(hdev, HCI_QUIRK_NEEDS_LE_SET_PHY) ||
+=09    conn->state !=3D BT_CONFIG || conn->role !=3D HCI_ROLE_MASTER ||
+=09    !(hdev->commands[35] & BIT(6)) || !le_2m_capable(hdev) ||
+=09    !le_2m_capable(conn) || hdt_capable(hdev))
+=09=09return;
+
+=09if (hci_cmd_sync_queue_once(hdev, le_reapply_phy_sync, hci_conn_get(con=
n),
+=09=09=09=09    le_reapply_phy_complete))
+=09=09hci_conn_put(conn);
+}
+
 /* LE Set CIG Params v2 */
 static int hci_le_set_cig_params_v2_sync(struct hci_dev *hdev, u8 cig_id)
 {
--=20
2.56.1


