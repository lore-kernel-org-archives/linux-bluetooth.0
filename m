Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.135.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796620167;
	b=bDlHbWHBRQLmRSxiq4izG7flmgjzlvDD/AwPPSvWMY1pkoqcxWp8itR3ihvUZkn6khw1
	 eyINAz19izk8exh1ZYW1hTVzB448HSuhHBDaQR2gX7HiMelVJ9WYYPKdZNtU/RxE/rh+c
	 opBIvtYl63lAcqpp9SbB615Uk0bWXE+esGAKHPGXfAX9mdpsVxKOFBwBbBIqnIqmOV5qz
	 fyfKk6KM0F5lAyPn4byT9W5rVSQ3sqZyqD9/5fD8JJS5q1jnOvxQ5+oN7gUYAkgpE93qg
	 WrsoKXTLihmW+QeikRnRmPTnhheYqJttwIARldTuoSJU5S+0H3u8zVuB9VSlEpFPgHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796620167;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:References;
	bh=h6OZ8hpmd/4MdnfNzx0BBY3cUOzV0tqsmC1UhafPYTY=;
	b=Ci17a2fTXRFEhMyUPnwaOhZ03TRivZj9ir6Zv0uIFkP6e+QL6dcPejn3JYx4pKW1aezD
	 YNYpgu/RGrEmbHU14lWMIsvmiJXeVLI/9lGT06gdk8pnOGKAjCyrwdBYBvmjRubnHqSvd
	 xZn+XUwQ+QpOFcBiCW5thj6Egx2ZrtHrYvKwO2LYrwlWv8F0+HV65ynpluxVToth1O67f
	 mjbD2glnEZg8TE82Q3boeNQRwh6VJi2tlX0R/5QUY3PQWssYrpKVWE7u6+Vnarc6Zko7H
	 YLPe99TRkJnPv8OnyUw7B+2ywDBMAVztYSgfcV6fs+yftU9kcpsasnqn+lCa4qI13+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=O7gt7avs;
	arc=none smtp.remote-ip=74.6.135.125
Received: from sonic310-15.consmr.mail.bf2.yahoo.com (sonic310-15.consmr.mail.bf2.yahoo.com [74.6.135.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E6F606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 05:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E6F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=O7gt7avs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796620165; bh=h6OZ8hpmd/4MdnfNzx0BBY3cUOzV0tqsmC1UhafPYTY=;
 h=From:To:Cc:Subject:Date:References:From:Subject:Reply-To:Content-Type; b=O7
 gt7avs1Zgv4NNC28Oq2q0359iZYeq4pMwoQCRl/KVtMCBvzQjmDQItSN5hPtU2PuI0E24cSzW5YRS
 ghuhlhrCuZbSHcbj2oc6QmNfcBbbHw2o7RvUpr2c21v6LINJs20FLpa6p+1YifTF4HO874iufnKcE
 sYL+A1Uk6fgbH3Zo1BYwDFrIM2cahk2HO+jV9nq1HA5Wj7QVI9rx5JqQDM7bWGAqeUckIksuF65wi
 aisOcdB17RXZd4NvtgF4e6ls/eD5sCBL/V2ARwzG/TJ9RsAFwojyIekhFyzSZr4azmcMYSJrsLe44
 owkv9G4v91hd8GCk9F9YoBdA3JeEDJcQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796620165; bh=K4PpExyoaB96s7ZVJl0zvcAv/6yYAiQebuJCFBPZmda=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=hMnS0KiHF2zJp2hiBIunhpJmmpk
 gaY9nIw4gshVAOIH+uAJsOUCBl3DPkrWUt2d2v4p03u1Nud77q7adLVhCObITYClH+dQH614r/InV
 cMjRf19yFlJJGMegyG8mZE2JCKsp1cFc54rSheWAVxJG9ibwKde2BzAGOW4CDpZRLa5n+GxHMh+bE
 59p41wRcc5sXywNherqjfjbHf521WdwnJXjkOcXF7lgaahLyMe7+eTHN0j5TFdeXhv2TVTqeajmsj
 Pm3I2EqTdhVAMgGQGfeOHvKvJOcMoDQrDNx4Zg5v8bTHa5rUTMLLlE2SY8jLxAdy0qD4HFDJbkq25
 f0vbcvw==
X-YMail-OSG: urkISkYVM1mOgV_0ZnFGfMiGt7OHXCrXk5bzGDrsaoK8OgPQb9_tN9ZbHwM5shx
 vlLkMfhiixR86bllqgwduzwZafoGIysMNUYPi7sXffXPVTNOL0mumjEOMy5p6svOC2KGIhsnZfLP
 nBn_nAP9RL6364cmwWahmG_X.JkCMC6yYBx_hYJ0HWwxAkusAuC7kb4dSHpD8dGQEMM8t7dAbIQT
 m3Zs_JPa30ibFAkCB8y4hlp1.s3vFz1lqPAhvqS9aBRt26asySCK5SUkj6bTGL2asdKSQV7G3dLd
 aysx2z._gxyKGMdVchEnqWS3MSSWm78RMH_pJaCKvyKwFIg6aqrk1lGrU23tXogpmZEacjkjn19j
 W2raAbj_pPHj8fIGz2OBAIZ1G7yMyQSBKMZwIzONcK6k_IimMJ_yyFPUYCEBaVZDGsVcGcTe8cRU
 5b0vs0xGC3fBaY1mlO694sAWXCgJiCU1KcevZW6gXDqB9kzTiAcb698WBVuzxyTEyuHC7G9Hwrae
 eV8r3FUUNpNBPbFWeSN.1vr4Q_IGvaEnpPnGhskAh5H73YmWzCNP6PKulMIMjoF2G9fhufwz1lVu
 2DNoUAGE_q0En9gzSYqTARAo7xj2geut5njVTwqJzUEyQDq.SWdi_oo1n5ePxxkvmb_ulCyy0_WQ
 lHH8jBym1y3UqnoU.rVl_4BbsbXg7LS1hyUD1lS3e.gHzsqfQfckLHea9RPkmavwvUJiHPvQL2AR
 0X9KNPI.7WuO.XQ1r7CliCpPaacmxRXntkBU0uROlCZkr4jaeZAeebAQzJFkEHJbHGlPDDEcoS7s
 YtGYwW8gEkxuivG11BHCWY5t4BSMa_K1yKv5J0N6JE7m0kniCVrMjEseeLRTncBJiwfKSECOS6Y1
 0bRdJVl7tXccQxArrHfcJ4Vup7lEsMkSlQJNWybHvxsMRr5y_7McC.fwPTGHpLnb1feXxf5lW9SA
 avgFeNqWcP1Zb0NrAVqDZfEbfdcHuPcGn1S35LNsf28pZCRkczgQCNGJfGOlDh32x83MfceZ1n.Q
 aHDWpHcDDDMLdrco1sYAy.crMoK6DczsovKaWtVSSQCbn_NKxkaR.8f.2Kh7qxYRV3p3WnIK29WW
 VJY5tW2fJEI_uO7CL4biVhg6hCYhknvMzG8HTyCzzmMw_vqeTaOE_u8j8Hf5Sop2Uhzzz02zmALg
 6zNmsVRTUR8OQ8InlOunwfT4wKqnZpSKTj9Kqf3viaVOZ4KlCywDEF8KawQhQ7DS_GazKthMWO4D
 K3fBxn.qtXbUdcnlTgCSQaFUcp6vLCiC1.z2qee0j0IogTZFf6i4af0K9MfTCu.u9IHanXoYHTvG
 enls4Q01e66y5XMo2QufMfzyeb1nJstOvwLXC_VVOje_CVoM1NgCFGTM94GFLrxBQUga4j2d53vC
 E1meXe5ig4AxHyF6updWjK_1sTNkI6UADbRjbeuK464Tth7FKT5tlCBipsnsALPLmfRiHwlBx5ff
 zfECu_NCakKwbaWM1o08Qws61jF9MU2Q8ILVhiWjzYb7IAr1nmJOgzmKNzv_Ekyo9uX0OVUDbb27
 CRqigFh.OD1PnWISjAa5PUCnySqrNXBo0S4M6HRgETlKVC40KrPBZPMD0_vGAVPv9h4No3uHdg63
 vtWYmOhYqu.LUdNr7equLm7QKaKp6VR.2xIimM7R8fTsHwiXGGxjlfJ752909lxvmMLs7WQsX8Ir
 Lq7CYMFB5JUV33zR7HLF8Q.oaoHrKm3OtW9Vghdswor7OkgKZg2rcEtAj6lHl7BUTxazIDQs3MF6
 41tBYyIaYU4btnxfLQfgxDW0IX7_RJS3xfLaPRZhV5xlBZTDA39iQS.vBXURvHBSz1E7KGZLiqgq
 Pdob6usGDGDmdAkdLsg.h2NKsNtVPLWH4Gihc6jWqZ33QYgNaAS7CLxPV6SEy9xLEiV4iwyQSPgs
 iSu2t7Oasu40Rv82GFkgfVsapHKq_GlgBi5MkaXyl6hXqrtF0B4bDrEI09n.fThJSKxGlngAiipN
 3VbrfADCiu_.6DXQRfHSN2mdksJcObL_lnFomVDovfTjC5NzgNu5Hg2YhoXYg0vQGwx9DV0lTrf.
 ENp_AYVr3Umho7BKuJ1gFGNBATRmCh8MJY9VfuD0lsF2sAiECmzHNbXY68q3yxONPSpfpD7bZ8pl
 kDWASNqmdz0JvYWw0CZpICv8w3TO295n17v5QsZUOIuHfAwVHNPx5IddrJzGJIXepmIrKBsee2Yw
 1JBNgN9vjOZ46NrK9djdkD.DUD9snJbQ39wXV6S3gYFtyQazuec3BU4RZT0erfTXQAh8-
X-Sonic-MF: <deaner92@yahoo.com>
X-Sonic-ID: 8e56b616-cb62-4767-b431-511f269ac778
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.bf2.yahoo.com with HTTP; Mon, 7 Dec 2026 05:09:25 +0000
Received: by hermes--production-bf1-8768df57c-sm5vm (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 914841c2848a48aeb4a013a20d144b08;
          Mon, 07 Dec 2026 05:09:20 +0000 (UTC)
From: Jeremy Dean Clifton <deaner92@yahoo.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+fc4b5b2477d4ca272907@syzkaller.appspotmail.com,
	Jeremy Dean Clifton <deaner92@yahoo.com>
Subject: [PATCH v2] Bluetooth: hci_event: Ignore BR/EDR-only events for non-ACL links
Date: Mon,  7 Dec 2026 05:08:02 +0000
Message-ID: <20261207050802.549876-1-deaner92@yahoo.com>
X-Mailer: git-send-email 2.43.0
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
References: <20261207050802.549876-1-deaner92.ref@yahoo.com>

Authentication Complete, Read Remote Features Complete and Read Remote
Extended Features Complete are only defined for BR/EDR (ACL) links, but
their handlers look the connection up by handle and do not check its
type. If a controller sends one of them with the handle of an LE link,
the ACL code runs on the LE link.

For an ACL link still in BT_CONFIG, each of these handlers can complete
setup and drop the reference hci_conn_complete_evt() took when setup
started. An LE link in BT_CONFIG never took that reference; the one
that keeps it alive during setup belongs to the remote features request
started by hci_le_read_remote_features() and is dropped by
le_read_features_complete(). The event therefore drops a reference the
LE link does not have, and refcnt stays one below the number of
holders. If it reaches zero early, disc_work is queued, and once the
last holder drops its reference, refcnt goes to -1 and
hci_conn_timeout() warns:

  WARNING: net/bluetooth/hci_conn.c:631 at hci_conn_timeout+0x16a/0x230
  Workqueue: hci0 hci_conn_timeout

The remote features handlers can also send a Remote Name Request for
the LE peer, and the extended features handler can set
HCI_CONN_SSP_ENABLED and HCI_CONN_SC_ENABLED from the event data.

Before commit a106e50be74b ("Bluetooth: HCI: Add support for LL
Extended Feature Set"), the LE reference was dropped by the LE Read
Remote Features command status and completion handlers, and only while
the link was still in BT_CONFIG, which these events had already
cleared, so the extra drop did not make refcnt negative. That commit
moved the drop to le_read_features_complete(), which drops it
unconditionally.

A controller that follows the specification never sends these events
for an LE handle, but the kernel should not corrupt its own state when
one does. Add hci_conn_is_acl() and ignore the three events for any
link type other than ACL before they change the connection. ACL
handling is unchanged.

Tested on arm64 under QEMU with the syzbot C reproducer on
bluetooth-next, with a temporary WARN in hci_conn_drop() when refcnt
goes negative. Without this patch it fired within the first second, in
le_read_features_complete() for the LE link with handle 0, after an
Authentication Complete for that handle had taken the link out of
BT_CONFIG; with it, it did not fire.

Fixes: a106e50be74b ("Bluetooth: HCI: Add support for LL Extended Feature Set")
Reported-by: syzbot+fc4b5b2477d4ca272907@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fc4b5b2477d4ca272907
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jeremy Dean Clifton <deaner92@yahoo.com>
---
Changes in v2:
- Apply the same check to hci_remote_features_evt() and
  hci_remote_ext_features_evt(), through a helper shared by the three
  handlers (Luiz, netdev Sashiko).
- Keep the code within 80 columns (Luiz).
- Use one log message for the three handlers, which prints the event
  code.
- v1: https://lore.kernel.org/all/20261130221722.530577-1-deaner92@yahoo.com/
 net/bluetooth/hci_event.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/net/bluetooth/hci_event.c b/net/bluetooth/hci_event.c
index a9b6a6ccaa03..5442d66874ea 100644
--- a/net/bluetooth/hci_event.c
+++ b/net/bluetooth/hci_event.c
@@ -3670,6 +3670,22 @@ static void hci_disconn_complete_evt(struct hci_dev *hdev, void *data,
 	hci_dev_unlock(hdev);
 }
 
+/* Authentication Complete and Read Remote (Extended) Features Complete
+ * are only defined for BR/EDR links. Their handlers complete the setup of
+ * an ACL link and drop the reference it took in BT_CONFIG, so ignore them
+ * for a handle that belongs to any other link type.
+ */
+static bool hci_conn_is_acl(struct hci_dev *hdev, struct hci_conn *conn,
+			    u8 event)
+{
+	if (conn->type == ACL_LINK)
+		return true;
+
+	bt_dev_err_ratelimited(hdev, "event 0x%2.2x for non-ACL handle 0x%4.4x",
+			       event, conn->handle);
+	return false;
+}
+
 static void hci_auth_complete_evt(struct hci_dev *hdev, void *data,
 				  struct sk_buff *skb)
 {
@@ -3684,6 +3700,9 @@ static void hci_auth_complete_evt(struct hci_dev *hdev, void *data,
 	if (!conn)
 		goto unlock;
 
+	if (!hci_conn_is_acl(hdev, conn, HCI_EV_AUTH_COMPLETE))
+		goto unlock;
+
 	if (!ev->status) {
 		clear_bit(HCI_CONN_AUTH_FAILURE, conn->flags);
 		set_bit(HCI_CONN_AUTH, conn->flags);
@@ -4080,6 +4099,9 @@ static void hci_remote_features_evt(struct hci_dev *hdev, void *data,
 	if (!conn)
 		goto unlock;
 
+	if (!hci_conn_is_acl(hdev, conn, HCI_EV_REMOTE_FEATURES))
+		goto unlock;
+
 	if (!ev->status)
 		memcpy(conn->features[0], ev->features, 8);
 
@@ -5509,6 +5531,9 @@ static void hci_remote_ext_features_evt(struct hci_dev *hdev, void *data,
 	if (!conn)
 		goto unlock;
 
+	if (!hci_conn_is_acl(hdev, conn, HCI_EV_REMOTE_EXT_FEATURES))
+		goto unlock;
+
 	if (ev->page < HCI_MAX_PAGES)
 		memcpy(conn->features[ev->page], ev->features, 8);
 
-- 
2.43.0

