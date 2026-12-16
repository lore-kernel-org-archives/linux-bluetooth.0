Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395817;
	b=wmNdZD+EybzdfcnsKw58otwEdpoiMzKiMSPDOJDb40rYnnmx5cETjJytnemSgpCSpa8D
	 B3qL2XxZmYbEn8MEI/6a0jafOC4wMAKFLL90YQaIbWsf4QzaG9dDboAE8Yl1wO1/n6xeb
	 F2BJbBmiR9fNy+jBllW+De6UNuNGtCd8YIteta93wcNorEkN2XEtwcjtplg8lKU1SkfB0
	 LCKuX08bXGqwWiW8Opb8HIdVlknxQhvaxr0285ezvxpvoQCtdvruCbM6eoqTu6eVEFAfB
	 7IdXTjoSFXTssu+wcKtQQ7rWSqI/zrGW0JlTvEP+jpdjX4x/HYE0hTTCd8DpQSeqPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395817;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5m1GOTdd9S+qGgqJJNCmuRYomho2zlYo+TfCCEKDaX4=;
	b=zeP+41PBTm5wb94HSlYJ9zS1yc+TM+QEfMjofJj2tydAUJLmQjx6yiHnwIcXq9pc8Bp1
	 g8ztRU26n54CfsmgKvUrgHzg+RaQy620MxsYVy8gDRWyIvdVO8tbM1X+u7MJB+trmAvrn
	 lP2NCl/OvnOw5EDqMws1xfWi82D4s/jwK+qdQtaANQRYCzdxkbniDCx6Rq25x0135b7ob
	 qamFuu2Qwuobv2LaObTR45ZZPLydWsluDUV+S8UraDMocgxQJ3nXiInQo9qnDZ2y13GP7
	 sQIDowRUVAEj268STCWs3kDmmRiEKreUAdH/f7oIjMD8v8N8MbCX1iH3KCUpSZBd18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=I3TM7v22;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD176606A31D;
	Wed, 16 Dec 2026 04:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD176606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=I3TM7v22
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5m
	1GOTdd9S+qGgqJJNCmuRYomho2zlYo+TfCCEKDaX4=; b=I3TM7v22Wxbj2q58Jb
	U4nugqkLfdWgVKgZ57Z19/+dwnsw/CuFkTU8SUHPN2u1/ckq22yt6jXW1aR+n9HK
	9Jz+nvcFwXc3Nx2iUmeo7lo9x1lR18wHn+ckJ3R9FwecLRxyUAJ7BV23/IiCr52G
	X0DWT186ZHm0HxwGtNvPgJrkM=
Received: from DESKTOP-8BCJEBG (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wD3_2NXFSJr1tEgOg--.15096S2;
	Wed, 16 Dec 2026 12:36:39 +0800 (CST)
From: Yi Lu <cod2643377464@163.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Yi Lu <amatri@whu.edu.cn>,
	Jing Chen <chenjing@whu.edu.cn>,
	Cong Wu <cnacwu@whu.edu.cn>,
	Ruichao Liang <ruichao.liang@ntu.edu.sg>,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Bluetooth: hci_sync: Hold hdev->lock when checking adv_instances
Date: Wed, 16 Dec 2026 12:36:40 +0800
Message-ID: <20261216043640.877-1-cod2643377464@163.com>
X-Mailer: git-send-email 2.55.0.windows.2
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
X-CM-TRANSID:_____wD3_2NXFSJr1tEgOg--.15096S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JryUAw45CFWDAry5Cr45ZFb_yoW7Aw4fpr
	90kFyrAryUAF4fXryjvF4IgF4Fkr4xX34UJr47CF9aqw4YvrZ7t3y2yw13KFyrJrWvgF1U
	JF4qv3y5ur4UXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jx5rcUUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC8xe9q2siFVfbWAAA36

From: Yi Lu <amatri@whu.edu.cn>

hdev->adv_instances and hdev->cur_adv_instance are modified by management
commands and HCI event handlers under hdev->lock, whereas
hci_cmd_sync_work and power-on req_workqueue callbacks run under
hdev->req_lock without holding hdev->lock.

Commit d7e77168da34 ("Bluetooth: hci_sync: Fix remaining advertising
instance UAFs") serialized the hdev->adv_instances list walks and
instance lookups in hci_sync.c under hdev->lock, but four sync callbacks
still read list_empty(&hdev->adv_instances) and hdev->cur_adv_instance
unlocked:

 - reenable_adv_sync()
 - adv_timeout_expire_sync()
 - hci_powered_update_adv_sync()
 - hci_update_connectable_sync()

In particular, hci_add_adv_instance() links a new adv_info onto
hdev->adv_instances before finishing its field initialization under
hdev->lock, and reenable_adv_sync() / hci_update_connectable_sync() read
hdev->cur_adv_instance multiple times without locking, allowing a
concurrent removal to clear cur_adv_instance to 0 between the check and
use.

Snapshot list_empty(&hdev->adv_instances) and hdev->cur_adv_instance
under hci_dev_lock(hdev) and drop the lock before issuing synchronous HCI
commands.

Fixes: cf75ad8b41d2 ("Bluetooth: hci_sync: Convert MGMT_SET_POWERED")
Fixes: f056a65783cc ("Bluetooth: hci_sync: Convert MGMT_OP_SET_CONNECTABLE to use cmd_sync")
Fixes: c249ea9b4309 ("Bluetooth: Move Adv Instance timer to hci_sync")
Fixes: 8bedf130c265 ("Bluetooth: hci_sync: Move handling of interleave_scan")
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>
---
 net/bluetooth/hci_sync.c | 53 +++++++++++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 14 deletions(-)

diff --git a/net/bluetooth/hci_sync.c b/net/bluetooth/hci_sync.c
index 23e151c..701b69f 100644
--- a/net/bluetooth/hci_sync.c
+++ b/net/bluetooth/hci_sync.c
@@ -439,15 +439,21 @@ static int hci_le_set_scan_enable_sync(struct hci_dev *hdev, u8 val,
 
 static int reenable_adv_sync(struct hci_dev *hdev, void *data)
 {
+	u8 instance;
+	bool empty;
+
 	bt_dev_dbg(hdev, "");
 
-	if (!hci_dev_test_flag(hdev, HCI_ADVERTISING) &&
-	    list_empty(&hdev->adv_instances))
+	hci_dev_lock(hdev);
+	empty = list_empty(&hdev->adv_instances);
+	instance = hdev->cur_adv_instance;
+	hci_dev_unlock(hdev);
+
+	if (!hci_dev_test_flag(hdev, HCI_ADVERTISING) && empty)
 		return 0;
 
-	if (hdev->cur_adv_instance) {
-		return hci_schedule_adv_instance_sync(hdev,
-						      hdev->cur_adv_instance,
+	if (instance) {
+		return hci_schedule_adv_instance_sync(hdev, instance,
 						      true);
 	} else {
 		if (ext_adv_capable(hdev)) {
@@ -566,10 +572,15 @@ int hci_clear_adv_instance_sync(struct hci_dev *hdev, struct sock *sk,
 static int adv_timeout_expire_sync(struct hci_dev *hdev, void *data)
 {
 	u8 instance = *(u8 *)data;
+	bool empty;
 
 	hci_clear_adv_instance_sync(hdev, NULL, instance, false);
 
-	if (list_empty(&hdev->adv_instances))
+	hci_dev_lock(hdev);
+	empty = list_empty(&hdev->adv_instances);
+	hci_dev_unlock(hdev);
+
+	if (empty)
 		return hci_disable_advertising_sync(hdev);
 
 	return 0;
@@ -3883,6 +3894,7 @@ static int hci_powered_update_adv_sync(struct hci_dev *hdev)
 {
 	u8 ids[U8_MAX];
 	size_t i, n;
+	bool empty;
 	int err;
 
 	if (!hci_dev_test_flag(hdev, HCI_LE_ENABLED))
@@ -3902,8 +3914,11 @@ static int hci_powered_update_adv_sync(struct hci_dev *hdev)
 	 * advertising data. This also applies to the case
 	 * where BR/EDR was toggled during the AUTO_OFF phase.
 	 */
-	if (hci_dev_test_flag(hdev, HCI_ADVERTISING) &&
-	    list_empty(&hdev->adv_instances)) {
+	hci_dev_lock(hdev);
+	empty = list_empty(&hdev->adv_instances);
+	hci_dev_unlock(hdev);
+
+	if (hci_dev_test_flag(hdev, HCI_ADVERTISING) && empty) {
 		if (ext_adv_capable(hdev)) {
 			err = hci_setup_ext_adv_instance_sync(hdev, 0x00);
 			if (!err)
@@ -6675,6 +6690,8 @@ int hci_update_discoverable(struct hci_dev *hdev)
 
 int hci_update_connectable_sync(struct hci_dev *hdev)
 {
+	u8 instance;
+	bool empty;
 	int err;
 
 	err = hci_update_scan_sync(hdev);
@@ -6685,15 +6702,23 @@ int hci_update_connectable_sync(struct hci_dev *hdev)
 	 * by-product of disabling connectable, we need to update the
 	 * advertising flags.
 	 */
-	if (!hci_dev_test_flag(hdev, HCI_BREDR_ENABLED))
-		err = hci_update_adv_data_sync(hdev, hdev->cur_adv_instance);
+	if (!hci_dev_test_flag(hdev, HCI_BREDR_ENABLED)) {
+		hci_dev_lock(hdev);
+		instance = hdev->cur_adv_instance;
+		hci_dev_unlock(hdev);
+
+		err = hci_update_adv_data_sync(hdev, instance);
+	}
+
+	hci_dev_lock(hdev);
+	empty = list_empty(&hdev->adv_instances);
+	instance = hdev->cur_adv_instance;
+	hci_dev_unlock(hdev);
 
 	/* Update the advertising parameters if necessary */
-	if (hci_dev_test_flag(hdev, HCI_ADVERTISING) ||
-	    !list_empty(&hdev->adv_instances)) {
+	if (hci_dev_test_flag(hdev, HCI_ADVERTISING) || !empty) {
 		if (ext_adv_capable(hdev))
-			err = hci_start_ext_adv_sync(hdev,
-						     hdev->cur_adv_instance);
+			err = hci_start_ext_adv_sync(hdev, instance);
 		else
 			err = hci_enable_advertising_sync(hdev);
 
-- 
2.55.0.windows.2

