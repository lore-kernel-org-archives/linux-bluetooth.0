Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572735;
	b=QraJ5WdR4qsm297FaTK0AlJaGGbmN/DS3iMi4va/aLLBC+pcNbjLsxpKEFFqQ5koDM7o
	 0aCbiduihOxwbyvGPF6tEyO2X9GEfjCHODAbygN3bwhUeuI69vu04FZet+8/ZEtttp1f3
	 MdtVovi6WM8Nr09DnHCuMw3IyoP+Ob0vJBbQWg5Qe5NcHdXcT/a9dBacu59UEXEN6WgFM
	 nV31Xjrl5/ZM2IPXg/r9Yi343osO6wIVO8PLeThZ9H6QvWnXZU8j1dLYl/IIdIGQWHAPe
	 6L6B7tQlgl0JjSbb1Qwz3UhgHw/GHJOvTtqJwS9JHYyaHCP1qAPDbeaRq4mox75qDew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572735;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=GqgTTiLkUfYwM2RPID0GjSZRQVf7QvPQQlJakrjghr4=;
	b=SLjx3J+OLMVWAakTWrIuZGNjQpD0GjmkMzyxy3HhM9X43L+aiUewMPOqnE/XcVBKWuuQ
	 i+zEp2AZVyw19ohCgyo8xIxomEu1pVUTmKaqCGExwRoeD9b9pva+hdWSQreJ8mwR0IaSP
	 a4WoXLjVKvYW3ZOOllOSn77MLWFvdI9gXUz9uUO+pQc4L+vLGhFKWdhv9uGxjvcbNfQLj
	 6nNLJ7+NVzK9HJAlYKL0/S34OT/SA6Olxsj2cQqJKqlcTlBcKdjMKSGJea1xlTG6cyGks
	 mcRvPJieriKPmp0iwSmVoXbYYEQt+8W4rf5yNWH30AgQjah98VASBT/HtOWI3HkxYwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=SXwSv4rk;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC72606A32F;
	Fri, 18 Dec 2026 05:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BC72606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=SXwSv4rk
X-UUID: 3b4e6388faa611f1a7aecdb2598be72c-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=GqgTTiLkUfYwM2RPID0GjSZRQVf7QvPQQlJakrjghr4=;
	b=SXwSv4rkgVioNnU8m2zFtqglarbmHdMf+XaWWD1YTRUwyDHdGx0j+YvnDdk9MGAmHvFIywjNKc0mhCmi32MD8ZMUF2QxyfZ4dZnZZdOvbIcvFl4qRRvxMdbjbmC1OLX5iD7vuYnfVH4dbPuERWs4UCuqoAfmNVXVp6KFu5XnlK8=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:193a8cd2-e502-4f7f-a7e0-59736ba3d25b,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:d36851b,CLOUDID:aa7bb74a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|160|836|865|888|898,TC:-5,Content:0|
	15|50|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil
	,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b4e6388faa611f1a7aecdb2598be72c-20261218
Received: from mtkmbs11n1.mediatek.inc [(172.21.101.185)] by mailgw02.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1442356230; Fri, 18 Dec 2026 13:45:29 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Fri, 18 Dec 2026 13:45:28 +0800
Received: from mtksitap99.mediatek.inc (10.233.130.16) by
 mtkmbs11n2.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Fri, 18 Dec 2026 13:45:28 +0800
From: Chris Lu <chris.lu@mediatek.com>
To: Marcel Holtmann <marcel@holtmann.org>, Johan Hedberg
	<johan.hedberg@gmail.com>, Luiz Von Dentz <luiz.dentz@gmail.com>
CC: Sean Wang <sean.wang@mediatek.com>, Will Lee <will-cy.Lee@mediatek.com>,
	SS Wu <ss.wu@mediatek.com>, linux-bluetooth
	<linux-bluetooth@vger.kernel.org>, linux-kernel
	<linux-kernel@vger.kernel.org>, linux-mediatek
	<linux-mediatek@lists.infradead.org>, Chris Lu <chris.lu@mediatek.com>
Subject: [PATCH v3 3/3] Bluetooth: btmtk: Download firmware sections over the USB bulk endpoint
Date: Fri, 18 Dec 2026 13:45:26 +0800
Message-ID: <20261218054527.3459451-4-chris.lu@mediatek.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261218054527.3459451-1-chris.lu@mediatek.com>
References: <20261218054527.3459451-1-chris.lu@mediatek.com>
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
Content-Type: text/plain

The ROM patch is sent as WMT vendor commands carrying at most 250 bytes
each, which makes the download slow.

When the patch header marks a section as bulk mode, send its payload over
the bulk OUT endpoint through a new bulk_out callback that btusb passes
to btmtk_setup_firmware_79xx(), and close it with the usual WMT END
command. The controller needs 20 ms after the opening WMT command before
it can take the bulk download, so wait that long first. As the payload is
not acknowledged, wait for the controller to report the transfer done and
then for a per-device time, both kept in a table. Other sections, devices
and transports (btmtksdio) keep using WMT.

A failed bulk download is handled like a failed WMT one: the controller is
reset and set up again. The reset re-probes the device, so
BTMTK_FIRMWARE_DL_RETRY does not carry over and its retry limit applies
per probe, as it already does for WMT.

The interface is kept from autosuspending while the section is sent. The
transfers go through the anchored helper added by the previous patch, so
a system suspend kills them instead of racing with them.

Tested on USB 0x7961 (MT7921/MT7920), MT7922, MT7925 and 0x7935 (MT7928)
with 20 replugs each; the controller powered on and an hci device was
registered every time. The device setup time is reduced, as seen on MT7922:

  without bulk download:
  [ 5332.412645] Bluetooth: hci0: Device setup in 2312669 usecs
  with bulk download:
  [ 4016.367883] Bluetooth: hci0: Device setup in 1125649 usecs

Signed-off-by: Chris Lu <chris.lu@mediatek.com>
---
Changes in v3:
 - Now patch 3: the bulk transfers go through the anchored helper added by
   patch 2
 - Drop the note that unanchored transfers fail on suspend

Changes in v2:
 - Hold a runtime PM reference while a section is sent over bulk
 - Fail the section if the WMT END event reports the patch still in progress
 - Mention the suspend behavior in the commit message

 drivers/bluetooth/btmtk.c      | 209 ++++++++++++++++++++++++++++++++-
 drivers/bluetooth/btmtk.h      |  71 +++++++++++
 drivers/bluetooth/btmtksdio.c  |   3 +-
 drivers/bluetooth/btusb_main.c |  32 +++++
 4 files changed, 308 insertions(+), 7 deletions(-)

diff --git a/drivers/bluetooth/btmtk.c b/drivers/bluetooth/btmtk.c
index e8b1e6d57da1..79dbdba0b5cd 100644
--- a/drivers/bluetooth/btmtk.c
+++ b/drivers/bluetooth/btmtk.c
@@ -68,6 +68,44 @@ struct btmtk_section_map {
 	};
 } __packed;
 
+/* Per-device settings for waiting on a bulk download. Before every read of
+ * @status_reg, @trigger_val is written to @trigger_reg; the controller clears
+ * @busy in @status_reg once it has consumed the payload.
+ */
+struct btmtk_fw_dma_regs {
+	u32 dev_id;
+	u32 trigger_reg;
+	u32 trigger_val;
+	u32 status_reg;
+	u32 busy;
+	/* Time the firmware needs to process the payload after the closing WMT
+	 * command, which is not reported by any event.
+	 */
+	u32 end_settle_ms;
+};
+
+static const struct btmtk_fw_dma_regs btmtk_fw_dma_table[] = {
+	{ 0x7961, MTK_GDMA_SEL_REG_CONNV2, MTK_GDMA_SEL_7961,
+	  MTK_GDMA_STA_REG_CONNV2, MTK_GDMA_STA_BUSY_CONNV2, 20 },
+	{ 0x7922, MTK_GDMA_SEL_REG_CONNV2, MTK_GDMA_SEL_CONNV2,
+	  MTK_GDMA_STA_REG_CONNV2, MTK_GDMA_STA_BUSY_CONNV2, 200 },
+	{ 0x7925, MTK_GDMA_SEL_REG_CONNV3, MTK_GDMA_SEL_CONNV3,
+	  MTK_GDMA_STA_REG_CONNV3, MTK_GDMA_STA_BUSY_CONNV3, 200 },
+	{ 0x7935, MTK_GDMA_SEL_REG_CONNV3, MTK_GDMA_SEL_7935,
+	  MTK_GDMA_STA_REG_CONNV3, MTK_GDMA_STA_BUSY_7935, 200 },
+};
+
+static const struct btmtk_fw_dma_regs *btmtk_fw_dma_find(u32 dev_id)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(btmtk_fw_dma_table); i++)
+		if (btmtk_fw_dma_table[i].dev_id == dev_id)
+			return &btmtk_fw_dma_table[i];
+
+	return NULL;
+}
+
 #if IS_ENABLED(CONFIG_BT_HCIBTUSB_MTK)
 static void btmtk_usb_sync_complete(struct urb *urb)
 {
@@ -78,8 +116,7 @@ static void btmtk_usb_sync_complete(struct urb *urb)
  * btmtk_usb_suspend() poisons, so a transfer started from the setup callback
  * is either killed or refused instead of racing with the system suspend.
  */
-static int btmtk_usb_submit_wait(struct hci_dev *hdev, struct urb *urb,
-				 int timeout)
+int btmtk_usb_submit_wait(struct hci_dev *hdev, struct urb *urb, int timeout)
 {
 	struct btmtk_data *data = hci_get_priv(hdev);
 	DECLARE_COMPLETION_ONSTACK(done);
@@ -102,6 +139,7 @@ static int btmtk_usb_submit_wait(struct hci_dev *hdev, struct urb *urb,
 
 	return urb->status;
 }
+EXPORT_SYMBOL_GPL(btmtk_usb_submit_wait);
 
 static int btmtk_usb_ctrl_msg(struct hci_dev *hdev, u8 request, u8 type,
 			      u16 value, u16 index, void *buf, u16 len,
@@ -191,6 +229,134 @@ static int btmtk_usb_uhw_reg_read(struct hci_dev *hdev, u32 reg, u32 *val)
 
 	return 0;
 }
+
+static int btmtk_fw_dma_wait(struct hci_dev *hdev,
+			     const struct btmtk_fw_dma_regs *regs)
+{
+	u32 val = 0;
+	int i, err;
+
+	usleep_range(MTK_FW_DMA_DONE_LATENCY_US,
+		     MTK_FW_DMA_DONE_LATENCY_US + 1000);
+
+	for (i = 0; i < MTK_FW_DMA_POLL_MAX; i++) {
+		err = btmtk_usb_uhw_reg_write(hdev, regs->trigger_reg,
+					      regs->trigger_val);
+		if (err < 0)
+			return err;
+
+		err = btmtk_usb_uhw_reg_read(hdev, regs->status_reg, &val);
+		if (err < 0)
+			return err;
+
+		if (!(val & regs->busy))
+			return 0;
+
+		msleep(MTK_FW_DMA_POLL_MS);
+	}
+
+	bt_dev_err(hdev, "Firmware DMA did not settle, status 0x%08x", val);
+
+	return -ETIMEDOUT;
+}
+
+/* Hand one firmware section to the controller over the bulk endpoint. The
+ * payload carries no framing of its own, so the section is only complete once
+ * the DMA engine reports idle and the trailing WMT command has been accepted.
+ */
+static int btmtk_fw_send_bulk(struct hci_dev *hdev,
+			      wmt_cmd_sync_func_t wmt_cmd_sync,
+			      btmtk_bulk_out_func_t bulk_out,
+			      const struct btmtk_fw_dma_regs *regs,
+			      const u8 *fw_data, u32 dl_size)
+{
+	struct btmtk_data *data = hci_get_priv(hdev);
+	struct btmtk_hci_wmt_params wmt_params;
+	u32 sent_len;
+	u32 status = 0;
+	void *stage;
+	int err;
+
+	/* The transfers and register polling below take no PM reference of
+	 * their own, so keep the interface from autosuspending meanwhile.
+	 */
+	err = usb_autopm_get_interface(data->intf);
+	if (err < 0)
+		return err;
+
+	/* The event for the opening WMT command only confirms it was received;
+	 * sending payload before the controller is ready for it can make the
+	 * firmware fault.
+	 */
+	msleep(MTK_FW_BULK_START_DELAY_MS);
+
+	/* The firmware image is not guaranteed to be DMA capable, so each
+	 * burst is copied into a buffer that is.
+	 */
+	stage = kmalloc(MTK_FW_BULK_UNIT, GFP_KERNEL);
+	if (!stage) {
+		err = -ENOMEM;
+		goto err_put;
+	}
+
+	while (dl_size > 0) {
+		sent_len = min_t(u32, MTK_FW_BULK_UNIT, dl_size);
+		memcpy(stage, fw_data, sent_len);
+
+		err = bulk_out(hdev, stage, sent_len);
+		if (err < 0) {
+			bt_dev_err(hdev, "Failed to send firmware payload (%d)",
+				   err);
+			goto err_free_stage;
+		}
+
+		dl_size -= sent_len;
+		fw_data += sent_len;
+	}
+
+	err = btmtk_fw_dma_wait(hdev, regs);
+	if (err < 0)
+		goto err_free_stage;
+
+	wmt_params.op = BTMTK_WMT_PATCH_DWNLD;
+	wmt_params.flag = BTMTK_WMT_PKT_END;
+	wmt_params.dlen = 0;
+	wmt_params.data = NULL;
+	wmt_params.status = &status;
+
+	err = wmt_cmd_sync(hdev, &wmt_params);
+	if (err < 0) {
+		bt_dev_err(hdev, "Failed to close firmware section (%d)", err);
+		goto err_free_stage;
+	}
+
+	if (status == BTMTK_WMT_PATCH_PROGRESS) {
+		bt_dev_err(hdev, "Firmware section is still in progress");
+		err = -EIO;
+		goto err_free_stage;
+	}
+
+	/* The event only confirms the command was received; give the firmware
+	 * time to process the data it was just handed.
+	 */
+	msleep(regs->end_settle_ms);
+
+err_free_stage:
+	kfree(stage);
+err_put:
+	usb_autopm_put_interface(data->intf);
+
+	return err;
+}
+#else
+static int btmtk_fw_send_bulk(struct hci_dev *hdev,
+			      wmt_cmd_sync_func_t wmt_cmd_sync,
+			      btmtk_bulk_out_func_t bulk_out,
+			      const struct btmtk_fw_dma_regs *regs,
+			      const u8 *fw_data, u32 dl_size)
+{
+	return -EOPNOTSUPP;
+}
 #endif
 
 /* Reject a firmware image whose header, global descriptor or section map
@@ -333,8 +499,10 @@ EXPORT_SYMBOL_GPL(btmtk_fw_get_filename);
 
 int btmtk_setup_firmware_79xx(struct hci_dev *hdev, const char *fwname,
 			      wmt_cmd_sync_func_t wmt_cmd_sync,
+			      btmtk_bulk_out_func_t bulk_out,
 			      u32 dev_id)
 {
+	const struct btmtk_fw_dma_regs *dma_regs = NULL;
 	struct btmtk_hci_wmt_params wmt_params;
 	struct btmtk_patch_header *hdr;
 	struct btmtk_section_map *sectionmap;
@@ -344,7 +512,10 @@ int btmtk_setup_firmware_79xx(struct hci_dev *hdev, const char *fwname,
 	int err, dlen, i, status;
 	u8 flag, first_block, retry;
 	u32 section_num, dl_size, section_offset;
-	u8 cmd[64];
+	u8 cmd[64], dl_mode;
+
+	if (bulk_out)
+		dma_regs = btmtk_fw_dma_find(dev_id);
 
 	err = request_firmware(&fw, fwname, &hdev->dev);
 	if (err < 0) {
@@ -388,9 +559,20 @@ int btmtk_setup_firmware_79xx(struct hci_dev *hdev, const char *fwname,
 			if (err < 0)
 				goto err_release_fw;
 
+			/* Take the bulk route only when the section asks for
+			 * it and the transport can carry it; the controller
+			 * has to be told which one is coming before any
+			 * payload is sent.
+			 */
+			dl_mode = MTK_FW_DL_MODE_WMT;
+			if (dma_regs &&
+			    (le32_to_cpu(sectionmap->bin_info_spec.dlmodecrctype) &
+			     MTK_FW_DL_MODE_MASK) == MTK_FW_DL_MODE_BULK)
+				dl_mode = MTK_FW_DL_MODE_BULK;
+
 			retry = 20;
 			while (retry > 0) {
-				cmd[0] = 0; /* 0 means legacy dl mode. */
+				cmd[0] = dl_mode;
 				memcpy(cmd + 1,
 				       fw_ptr + MTK_FW_ROM_PATCH_HEADER_SIZE +
 				       MTK_FW_ROM_PATCH_GD_SIZE +
@@ -433,6 +615,17 @@ int btmtk_setup_firmware_79xx(struct hci_dev *hdev, const char *fwname,
 			}
 
 			fw_ptr += section_offset;
+
+			if (dl_mode == MTK_FW_DL_MODE_BULK) {
+				err = btmtk_fw_send_bulk(hdev, wmt_cmd_sync,
+							 bulk_out, dma_regs,
+							 fw_ptr, dl_size);
+				if (err < 0)
+					goto err_release_fw;
+
+				goto next_section;
+			}
+
 			wmt_params.op = BTMTK_WMT_PATCH_DWNLD;
 
 			while (dl_size > 0) {
@@ -1993,9 +2186,13 @@ int btmtk_usb_setup(struct hci_dev *hdev)
 
 		err = btmtk_setup_firmware_79xx(hdev, fw_bin_name,
 						btmtk_usb_hci_wmt_sync,
-						dev_id);
+						btmtk_data->bulk_out, dev_id);
 		if (err < 0) {
-			/* retry once if setup firmware error */
+			/* retry once if setup firmware error. The reset
+			 * re-probes the device, so the limit is per probe. A
+			 * failed bulk download is deliberately handled the
+			 * same way as a failed WMT one.
+			 */
 			if (!test_and_set_bit(BTMTK_FIRMWARE_DL_RETRY, &btmtk_data->flags))
 				btmtk_reset_sync(hdev);
 			bt_dev_err(hdev, "Failed to set up firmware (%d)", err);
diff --git a/drivers/bluetooth/btmtk.h b/drivers/bluetooth/btmtk.h
index ec96da23d90e..b597fe34b568 100644
--- a/drivers/bluetooth/btmtk.h
+++ b/drivers/bluetooth/btmtk.h
@@ -45,6 +45,59 @@
 #define MTK_BT_RESET_REG_CONNV3	0x70028610
 #define MTK_BT_READ_DEV_ID	0x70010200
 
+/* GDMA completion status. It is reached through the UHW window: a select word
+ * is written to one register and the status is then read from another. The
+ * registers and the busy bit depend on the connectivity generation (CONNV2 is
+ * CONNAC2, CONNV3 is CONNAC3), and so does the select word, except for the
+ * chips that have a value of their own.
+ */
+#define MTK_GDMA_SEL_REG_CONNV2		0x74000a0c
+#define MTK_GDMA_STA_REG_CONNV2		0x74000a08
+#define MTK_GDMA_STA_BUSY_CONNV2	BIT(2)
+#define MTK_GDMA_SEL_7961		0x00403fa9
+#define MTK_GDMA_SEL_CONNV2		0x00403ea9
+
+#define MTK_GDMA_SEL_REG_CONNV3		0x18023a0c
+#define MTK_GDMA_STA_REG_CONNV3		0x18023a10
+#define MTK_GDMA_STA_BUSY_CONNV3	BIT(30)
+#define MTK_GDMA_STA_BUSY_7935		BIT(16)
+#define MTK_GDMA_SEL_CONNV3		0xc0040900
+#define MTK_GDMA_SEL_7935		0xc0042603
+
+/* Download mode requested by a firmware section, held in the low byte of its
+ * dlmodecrctype field. In bulk mode the payload bypasses WMT framing entirely
+ * and the controller's DMA engine copies it straight into SRAM, which is far
+ * faster than feeding it through the control endpoint 250 bytes at a time.
+ */
+#define MTK_FW_DL_MODE_MASK	0xff
+#define MTK_FW_DL_MODE_WMT	0
+#define MTK_FW_DL_MODE_BULK	1
+
+/* Payload per bulk transfer, kept a multiple of 16 bytes to satisfy the
+ * controller's DMA alignment.
+ */
+#define MTK_FW_BULK_UNIT	1984
+
+/* Timeout of one bulk transfer, in milliseconds */
+#define MTK_FW_BULK_TIMEOUT	5000
+
+/* The controller does not acknowledge bulk payload, so completion is read back
+ * from a status register instead. Together these bound the wait at two seconds
+ * per section.
+ */
+#define MTK_FW_DMA_POLL_MS	20
+#define MTK_FW_DMA_POLL_MAX	100
+
+/* Grace period before the first status read, so the controller has time to
+ * take in the bulk payload it was just sent.
+ */
+#define MTK_FW_DMA_DONE_LATENCY_US	10000
+
+/* Time the controller needs after the opening WMT command of a section before
+ * it can take in bulk payload.
+ */
+#define MTK_FW_BULK_START_DELAY_MS	20
+
 /* MediaTek ISO Interface */
 #define MTK_ISO_IFNUM		2
 
@@ -167,6 +220,13 @@ enum {
 
 typedef int (*btmtk_reset_sync_func_t)(struct hci_dev *, void *);
 
+/* Writes an unframed byte stream to the transport. @buf must be suitable for
+ * DMA, so a caller holding firmware data has to stage it in a kmalloc'd buffer
+ * first. Transports without such a path leave this NULL, which keeps firmware
+ * download on the WMT packet route.
+ */
+typedef int (*btmtk_bulk_out_func_t)(struct hci_dev *hdev, void *buf, int len);
+
 struct btmtk_coredump_info {
 	const char *driver_name;
 	u32 fw_version;
@@ -179,6 +239,7 @@ struct btmtk_data {
 	unsigned long flags;
 	u32 dev_id;
 	btmtk_reset_sync_func_t reset_sync;
+	btmtk_bulk_out_func_t bulk_out;
 	struct btmtk_coredump_info cd_info;
 
 	struct usb_device *udev;
@@ -205,6 +266,7 @@ int btmtk_set_bdaddr(struct hci_dev *hdev, const bdaddr_t *bdaddr);
 
 int btmtk_setup_firmware_79xx(struct hci_dev *hdev, const char *fwname,
 			      wmt_cmd_sync_func_t wmt_cmd_sync,
+			      btmtk_bulk_out_func_t bulk_out,
 			      u32 dev_id);
 
 int btmtk_setup_firmware(struct hci_dev *hdev, const char *fwname,
@@ -231,6 +293,8 @@ int btmtk_usb_resume(struct hci_dev *hdev);
 
 int btmtk_usb_suspend(struct hci_dev *hdev);
 
+int btmtk_usb_submit_wait(struct hci_dev *hdev, struct urb *urb, int timeout);
+
 int btmtk_usb_setup(struct hci_dev *hdev);
 
 int btmtk_usb_shutdown(struct hci_dev *hdev);
@@ -247,6 +311,7 @@ static inline int btmtk_set_bdaddr(struct hci_dev *hdev,
 static inline int btmtk_setup_firmware_79xx(struct hci_dev *hdev,
 					    const char *fwname,
 					    wmt_cmd_sync_func_t wmt_cmd_sync,
+					    btmtk_bulk_out_func_t bulk_out,
 					    u32 dev_id)
 {
 	return -EOPNOTSUPP;
@@ -306,6 +371,12 @@ static inline int btmtk_usb_suspend(struct hci_dev *hdev)
 	return -EOPNOTSUPP;
 }
 
+static inline int btmtk_usb_submit_wait(struct hci_dev *hdev, struct urb *urb,
+					int timeout)
+{
+	return -EOPNOTSUPP;
+}
+
 static inline int btmtk_usb_setup(struct hci_dev *hdev)
 {
 	return -EOPNOTSUPP;
diff --git a/drivers/bluetooth/btmtksdio.c b/drivers/bluetooth/btmtksdio.c
index b6e16716b169..6381280321a0 100644
--- a/drivers/bluetooth/btmtksdio.c
+++ b/drivers/bluetooth/btmtksdio.c
@@ -924,7 +924,8 @@ static int mt79xx_setup(struct hci_dev *hdev, const char *fwname, u32 dev_id)
 	u8 param = 0x1;
 	int err;
 
-	err = btmtk_setup_firmware_79xx(hdev, fwname, mtk_hci_wmt_sync, dev_id);
+	err = btmtk_setup_firmware_79xx(hdev, fwname, mtk_hci_wmt_sync, NULL,
+					dev_id);
 	if (err < 0) {
 		bt_dev_err(hdev, "Failed to setup 79xx firmware (%d)", err);
 		return err;
diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index d10d77ca65c6..3e1c7aa5f1b1 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -3170,6 +3170,37 @@ static inline bool is_direct_child_of_root_hub(struct usb_device *udev)
 	return udev->parent == udev->bus->root_hub;
 }
 
+/* Write an unframed byte stream to the bulk OUT endpoint. Firmware payload is
+ * consumed directly by the controller's DMA engine, so this must not pick up
+ * the H:4 frame type that alloc_bulk_urb() prepends in Bulk Serialization
+ * Mode. @buf is required to be DMA capable.
+ */
+static int btusb_mtk_bulk_out(struct hci_dev *hdev, void *buf, int len)
+{
+	struct btusb_data *data = hci_get_drvdata(hdev);
+	struct urb *urb;
+	unsigned int pipe;
+	int err;
+
+	if (!data->bulk_tx_ep)
+		return -ENODEV;
+
+	urb = usb_alloc_urb(0, GFP_KERNEL);
+	if (!urb)
+		return -ENOMEM;
+
+	pipe = usb_sndbulkpipe(data->udev, data->bulk_tx_ep->bEndpointAddress);
+	usb_fill_bulk_urb(urb, data->udev, pipe, buf, len, NULL, NULL);
+
+	err = btmtk_usb_submit_wait(hdev, urb, MTK_FW_BULK_TIMEOUT);
+	if (!err && urb->actual_length != len)
+		err = -EIO;
+
+	usb_free_urb(urb);
+
+	return err;
+}
+
 static int btusb_mtk_setup(struct hci_dev *hdev)
 {
 	struct btusb_data *data = hci_get_drvdata(hdev);
@@ -3184,6 +3215,7 @@ static int btusb_mtk_setup(struct hci_dev *hdev)
 	btmtk_data->udev = data->udev;
 	btmtk_data->ctrl_anchor = &data->ctrl_anchor;
 	btmtk_data->reset_sync = btusb_mtk_reset;
+	btmtk_data->bulk_out = btusb_mtk_bulk_out;
 
 	/* Claim ISO data interface and endpoint */
 	if (!test_bit(BTMTK_ISOPKT_OVER_INTR, &btmtk_data->flags)) {
-- 
2.45.2

