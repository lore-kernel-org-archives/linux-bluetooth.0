Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572737;
	b=LhRaT63otEWpfQew26baDj2RBgDuD4V0b8WPwkGmroNEUEeHAZvu+qqQnq6j1DolvAIt
	 Cz7KZuGiCszToiwsdcKOWSEXeBZrRYfysP8AwJ/qlPaZSzQj/uuTqhBTLSE0Gr7zPGDp0
	 MJApjweelugfnSyNwAS/NcLnKz943AGQGYFC6GNHFZbJn4dn1NuxhK/JPHs9pigQGTyaI
	 WswdKpDik+zstKtXT+4Jco6cKIoTUnkYEF2vRJBwlpcDYWjFy154BJC7Xiyce3JzruUsP
	 zhVrfBelGCRu/QdUNYjeY70cyLwLIR61bLixu+ahhMllvNp0Zfx2HMtH+p2AktrvjRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572737;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=Ue12W3CLJVmHMA7WJRL3cUZJMdr71OIn02Ydxb+uJu4=;
	b=rnRarZLUS0yojEgrX9GVN/nzYWRczaaj1rsI7ElR91xIO1T1ayIQd1+y1T94Yk1GWPGN
	 3tVF9SyfSjtCihOj8PlPu8XH750xUqlMGSlDQvbDfjqAeNfXDTRf3aMTNhOnteQKJMYoc
	 bQFbCbPZc4xtO4e+HdTUTerZgZiRCjggj+aCnF9D1qJfomvBzfHSVnRNiKEPMSGyTxZKW
	 tnJ+dVdktAtTrtOjL8FOPp9pslYnxmFh4foeSeyqC7Z4UYPFPyCUkGZIeNTNP152E6Il6
	 vbEx4TM/cyD+bpK/nLdVuR3HGhkVgZOM+6q+9WcXQSW04BEKyrydoCr6/4uRw1aFyJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=B5jRXCon;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA069606A689;
	Fri, 18 Dec 2026 05:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA069606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=B5jRXCon
X-UUID: 3b80bde2faa611f1a7aecdb2598be72c-20261218
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Type:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:CC:To:From; bh=Ue12W3CLJVmHMA7WJRL3cUZJMdr71OIn02Ydxb+uJu4=;
	b=B5jRXConiLfOs9P/CMmMrj99AUjxfQBgQGSOXqb0t498MDnrespDQ5cQ1Ru7ALB8/8maNFAmAWIXrFyQBkFLcDAb6UYjSZa3H1j9zHqdXupkMTqHM3CzglmqY7tlTnvnW6xrHDSB0V30tTuQXtgI8Q+G0qcUypM6LXKR8YXdkEA=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:990b2a97-5862-4222-b715-b06040b8c927,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:1,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:1
X-CID-META: VersionHash:d36851b,CLOUDID:75aff2cc-f14d-4915-b97a-72e083d17f88,B
	ulkID:nil,BulkQuantity:0,SF:81|82|102|136|160|836|865|888|898,TC:-5,Conten
	t:0|15|50|99,EDM:-3|-100,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:ni
	l,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:
	0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3b80bde2faa611f1a7aecdb2598be72c-20261218
Received: from mtkmbs13n2.mediatek.inc [(172.21.101.108)] by mailgw02.mediatek.com
	(envelope-from <chris.lu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 438108859; Fri, 18 Dec 2026 13:45:29 +0800
Received: from mtkmbs11n2.mediatek.inc (172.21.101.187) by
 mtkmbs13n2.mediatek.inc (172.21.101.108) with Microsoft SMTP Server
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
Subject: [PATCH v3 2/3] Bluetooth: btmtk: Keep setup transfers from racing with suspend
Date: Fri, 18 Dec 2026 13:45:25 +0800
Message-ID: <20261218054527.3459451-3-chris.lu@mediatek.com>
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

The USB transfers made from the setup callback are plain synchronous
ones. Setup runs on the non-freezable hdev->req_workqueue before the
device is up, so hci_suspend_dev() does not wait for it, and a system
suspend can run while a register access is on the wire. Such a transfer
is on no anchor, so btusb_suspend() can neither kill it nor stop a new
one from being submitted.

Send these transfers through a helper that keeps the URB on an anchor
private to the driver. btmtk_usb_suspend() poisons that anchor, which
kills what is in flight and makes later submissions fail. The poison is
lifted by btmtk_usb_resume() and when a setup starts outside of a
system suspend, since the resume hook does not run while the hci device
is down. The UHW and vendor register accessors use the helper.

A setup interrupted this way fails, and so does one that starts after
the suspend hook has run. A failed setup leaves the hci device down
until it is powered on again.

The ISO interface set up at the end of setup is not on the anchor, as
its URB is shared with the resume path. It is skipped while a system
suspend is in progress and stays disabled until the next probe.

Tested on USB 0x7961 (MT7921/MT7920), MT7922, MT7925 and 0x7935 (MT7928)
by starting a system suspend 0.1 to 1.6 seconds after the device was
probed, three times per step. No warnings were logged and the hci device
could be powered on again every time.

Signed-off-by: Chris Lu <chris.lu@mediatek.com>
---
Changes in v3:
 - New patch, in reply to the review of v2: anchor the setup-time USB
   transfers and poison the anchor on suspend. It comes before the bulk
   download so that the bulk transfers are anchored from the start

 drivers/bluetooth/btmtk.c      | 142 +++++++++++++++++++++++++++------
 drivers/bluetooth/btmtk.h      |   1 +
 drivers/bluetooth/btusb_main.c |   3 +
 3 files changed, 122 insertions(+), 24 deletions(-)

diff --git a/drivers/bluetooth/btmtk.c b/drivers/bluetooth/btmtk.c
index 43e967a37869..e8b1e6d57da1 100644
--- a/drivers/bluetooth/btmtk.c
+++ b/drivers/bluetooth/btmtk.c
@@ -8,6 +8,7 @@
 #include <linux/iopoll.h>
 #include <linux/overflow.h>
 #include <linux/string.h>
+#include <linux/suspend.h>
 #include <linux/unaligned.h>
 
 #include <net/bluetooth/bluetooth.h>
@@ -68,43 +69,118 @@ struct btmtk_section_map {
 } __packed;
 
 #if IS_ENABLED(CONFIG_BT_HCIBTUSB_MTK)
-static int btmtk_usb_uhw_reg_write(struct hci_dev *hdev, u32 reg, u32 val)
+static void btmtk_usb_sync_complete(struct urb *urb)
+{
+	complete(urb->context);
+}
+
+/* Submit @urb and wait for it. The URB is kept on setup_anchor, which
+ * btmtk_usb_suspend() poisons, so a transfer started from the setup callback
+ * is either killed or refused instead of racing with the system suspend.
+ */
+static int btmtk_usb_submit_wait(struct hci_dev *hdev, struct urb *urb,
+				 int timeout)
 {
 	struct btmtk_data *data = hci_get_priv(hdev);
+	DECLARE_COMPLETION_ONSTACK(done);
+	int err;
+
+	urb->context = &done;
+	urb->complete = btmtk_usb_sync_complete;
+
+	usb_anchor_urb(urb, &data->setup_anchor);
+	err = usb_submit_urb(urb, GFP_KERNEL);
+	if (err) {
+		usb_unanchor_urb(urb);
+		return err;
+	}
+
+	if (!wait_for_completion_timeout(&done, msecs_to_jiffies(timeout))) {
+		usb_kill_urb(urb);
+		return -ETIMEDOUT;
+	}
+
+	return urb->status;
+}
+
+static int btmtk_usb_ctrl_msg(struct hci_dev *hdev, u8 request, u8 type,
+			      u16 value, u16 index, void *buf, u16 len,
+			      int timeout)
+{
+	struct btmtk_data *data = hci_get_priv(hdev);
+	bool in = type & USB_DIR_IN;
+	struct usb_ctrlrequest *setup;
+	struct urb *urb;
+	void *xfer;
 	int pipe, err;
-	void *buf;
 
-	buf = kzalloc(4, GFP_KERNEL);
-	if (!buf)
-		return -ENOMEM;
+	urb = usb_alloc_urb(0, GFP_KERNEL);
+	setup = kmalloc_obj(*setup);
+	xfer = kmalloc(len, GFP_KERNEL);
+	if (!urb || !setup || !xfer) {
+		err = -ENOMEM;
+		goto out;
+	}
+
+	setup->bRequestType = type;
+	setup->bRequest = request;
+	setup->wValue = cpu_to_le16(value);
+	setup->wIndex = cpu_to_le16(index);
+	setup->wLength = cpu_to_le16(len);
+
+	if (in)
+		pipe = usb_rcvctrlpipe(data->udev, 0);
+	else
+		pipe = usb_sndctrlpipe(data->udev, 0);
+
+	if (!in)
+		memcpy(xfer, buf, len);
+
+	usb_fill_control_urb(urb, data->udev, pipe, (u8 *)setup, xfer, len,
+			     NULL, NULL);
+
+	err = btmtk_usb_submit_wait(hdev, urb, timeout);
+	if (err)
+		goto out;
+
+	if (urb->actual_length != len) {
+		err = -EREMOTEIO;
+		goto out;
+	}
+
+	if (in)
+		memcpy(buf, xfer, len);
+out:
+	kfree(xfer);
+	kfree(setup);
+	usb_free_urb(urb);
+
+	return err;
+}
+
+static int btmtk_usb_uhw_reg_write(struct hci_dev *hdev, u32 reg, u32 val)
+{
+	u8 buf[sizeof(u32)];
+	int err;
 
 	put_unaligned_le32(val, buf);
 
-	pipe = usb_sndctrlpipe(data->udev, 0);
-	err = usb_control_msg(data->udev, pipe, 0x02,
-			      0x5E,
-			      reg >> 16, reg & 0xffff,
-			      buf, 4, USB_CTRL_SET_TIMEOUT);
+	err = btmtk_usb_ctrl_msg(hdev, 0x02, 0x5E, reg >> 16, reg & 0xffff,
+				 buf, sizeof(buf), USB_CTRL_SET_TIMEOUT);
 	if (err < 0)
 		bt_dev_err(hdev, "Failed to write uhw reg(%d)", err);
 
-	kfree(buf);
-
 	return err;
 }
 
 static int btmtk_usb_uhw_reg_read(struct hci_dev *hdev, u32 reg, u32 *val)
 {
-	struct btmtk_data *data = hci_get_priv(hdev);
 	u8 buf[sizeof(u32)];
 	int err;
 
 	*val = 0;
-	err = usb_control_msg_recv(data->udev, 0, 0x01,
-				   0xDE,
-				   reg >> 16, reg & 0xffff,
-				   buf, sizeof(buf), USB_CTRL_GET_TIMEOUT,
-				   GFP_KERNEL);
+	err = btmtk_usb_ctrl_msg(hdev, 0x01, 0xDE, reg >> 16, reg & 0xffff,
+				 buf, sizeof(buf), USB_CTRL_GET_TIMEOUT);
 	if (err) {
 		bt_dev_err(hdev, "Failed to read uhw reg(%d)", err);
 		return err;
@@ -910,16 +986,13 @@ static int btmtk_usb_func_query(struct hci_dev *hdev)
 
 static int btmtk_usb_reg_read(struct hci_dev *hdev, u32 reg, u32 *val)
 {
-	struct btmtk_data *data = hci_get_priv(hdev);
 	u8 buf[sizeof(u32)];
 	int err;
 
 	*val = 0;
-	err = usb_control_msg_recv(data->udev, 0, 0x63,
-				   USB_TYPE_VENDOR | USB_DIR_IN,
-				   reg >> 16, reg & 0xffff,
-				   buf, sizeof(buf), USB_CTRL_GET_TIMEOUT,
-				   GFP_KERNEL);
+	err = btmtk_usb_ctrl_msg(hdev, 0x63, USB_TYPE_VENDOR | USB_DIR_IN,
+				 reg >> 16, reg & 0xffff, buf, sizeof(buf),
+				 USB_CTRL_GET_TIMEOUT);
 	if (err < 0)
 		return err;
 
@@ -1741,6 +1814,13 @@ static int btmtk_usb_isointf_init(struct hci_dev *hdev)
 	struct sk_buff *skb;
 	int err;
 
+	/* Setup is not waited for by a system suspend, and the interface
+	 * change and the URB below must not reach a device that is going to
+	 * sleep.
+	 */
+	if (pm_suspend_in_progress())
+		return -EBUSY;
+
 	spin_lock_init(&btmtk_data->isorxlock);
 
 	err = __set_mtk_intr_interface(hdev);
@@ -1773,6 +1853,8 @@ int btmtk_usb_resume(struct hci_dev *hdev)
 	 */
 	struct btmtk_data *btmtk_data = hci_get_priv(hdev);
 
+	usb_unpoison_anchored_urbs(&btmtk_data->setup_anchor);
+
 	/* Resubmit urb for iso data transmission */
 	if (test_bit(BTMTK_ISOPKT_RUNNING, &btmtk_data->flags)) {
 		if (btmtk_submit_intr_urb(hdev, GFP_NOIO) < 0)
@@ -1790,6 +1872,9 @@ int btmtk_usb_suspend(struct hci_dev *hdev)
 	 */
 	struct btmtk_data *btmtk_data = hci_get_priv(hdev);
 
+	/* Refuse and kill the transfers issued from the setup callback */
+	usb_poison_anchored_urbs(&btmtk_data->setup_anchor);
+
 	/* Stop urb anchor for iso data transmission */
 	if (test_bit(BTMTK_ISOPKT_RUNNING, &btmtk_data->flags))
 		usb_kill_anchored_urbs(&btmtk_data->isopkt_anchor);
@@ -1813,6 +1898,15 @@ int btmtk_usb_setup(struct hci_dev *hdev)
 	u32 fw_version = 0, fw_flavor = 0;
 	u8 param;
 
+	/* The resume hook only runs while the hci device is running, so a
+	 * suspend that left the hci device down or made an earlier setup
+	 * fail would leave the anchor poisoned. During a system suspend the
+	 * state is left alone, so that a setup starting after the suspend
+	 * hook has run stays refused.
+	 */
+	if (!pm_suspend_in_progress())
+		usb_unpoison_anchored_urbs(&btmtk_data->setup_anchor);
+
 	calltime = ktime_get();
 
 	err = btmtk_usb_id_get(hdev, 0x80000008, &dev_id);
diff --git a/drivers/bluetooth/btmtk.h b/drivers/bluetooth/btmtk.h
index 58643ec39667..ec96da23d90e 100644
--- a/drivers/bluetooth/btmtk.h
+++ b/drivers/bluetooth/btmtk.h
@@ -189,6 +189,7 @@ struct btmtk_data {
 	struct usb_endpoint_descriptor *isopkt_rx_ep;
 	struct usb_interface *isopkt_intf;
 	struct usb_anchor isopkt_anchor;
+	struct usb_anchor setup_anchor;
 	struct sk_buff *isopkt_skb;
 
 	/* spinlock for ISO data transmission */
diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 1390dbd0988d..d10d77ca65c6 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4638,6 +4638,9 @@ static int btusb_probe(struct usb_interface *intf,
 
 	if (IS_ENABLED(CONFIG_BT_HCIBTUSB_MTK) &&
 	    (id->driver_info & BTUSB_MEDIATEK)) {
+		struct btmtk_data *btmtk_data = hci_get_priv(hdev);
+
+		init_usb_anchor(&btmtk_data->setup_anchor);
 		hdev->setup = btusb_mtk_setup;
 		hdev->shutdown = btusb_mtk_shutdown;
 		hdev->manufacturer = 70;
-- 
2.45.2

