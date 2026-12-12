Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076600;
	b=jsb3EpUFWIqqS7zf9FyTLo1xhAsG21uFg8qjDef4cPmz9E5cu5jkotBBRXM/dxIssZhl
	 +1KBwZWR68krewJjEbuhH13iEh46svWCW+Xk/N0N4/xFKivhVFKUOWDoJVeoDH5MUO9hN
	 Vb2toh8I8FcgPRzifhLbHkMsIAXifRjyAsYPMpHa9LznArDLyJR1CXRav/bdO7Vh6UT8a
	 1VMBBSKI2OMJDNoAx5AmUuP1uOKPyjJZN5xl98TdOvA/4xpZ25PTm9+yvWvbxbTIDMsXY
	 nqvJ+eTw/LyXnIwtJydbyqZQWrOW7zpBFPXBFexrQRz0pCykRtE0gP7u/KHVKnFqPng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076600;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YAc/Nu1E44bJ5YXrlMlbgVi+vhEvPWJ6tAPC/rz7yZ0=;
	b=ujc00MC+V1UvO2n+HmFWbmOaNvz07Fa9gFG8IPytS3wXur+1CPEU403HXC1KFf5Fg+hU
	 c1e0RF3iEtoCgWXyef3V8ZNvFUtmu1p0jGbbsuxqvvDCicttIbkavJxXhGXoljYaU9YJ9
	 boOxD7EVqy2wSTWT2w8X5RHJ6ESIiqBODf38kO7cVQFCBMubYV/6BC1RdhiaEH+5iv/+u
	 2p9c01rKykRi3Cg9KvUVsPoJcfeP6G+XKl8/oElgKJ5REEiCvqOnBzilfQfsW04mFQ/gD
	 OYfMIf5n4od32HSRL9NvyUw+2nSQul2eiT7h4dG71LAxRr0piGQ6wOSWWdPzcaCyaSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=eDutYmu7;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E16606A31D
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=eDutYmu7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=YA
	c/Nu1E44bJ5YXrlMlbgVi+vhEvPWJ6tAPC/rz7yZ0=; b=eDutYmu7pVo2xdOQbw
	XvNQgyIP+bfhCepFQ0RqrI8hFkxnHvBN8/STNW/sodAC77ywciD6e9Zj48+wYEu+
	janEqAq7rPssvIUyafpY5iXSjVrDs51kmOLhyZO6YKIGh1PeR4A6nFHkk+FVaIYS
	HHc9FxggE4sJNLhOBfJNq4brs=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3F_ViNh1r7tNkFw--.704S2;
	Sat, 12 Dec 2026 19:56:18 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH bluetooth 1/2] Bluetooth: MGMT: Fix use-after-free in mgmt_get_adv_discov_flags()
Date: Sat, 12 Dec 2026 19:56:14 +0800
Message-Id: <20261212115615.1442059-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3F_ViNh1r7tNkFw--.704S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCF4rWry3CFW3XF4rtrW8Zwb_yoW5ZF43pF
	W8tF98ZrW8JF13ZrWftF4rZa15Z3y0qF4UCrZ2vas3A3yYqF48JFy7Kw129Fy8CrZFyr1U
	XFyDt3WYkw1DW3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pR8uc_UUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqgPHT2sdNmOkVQAA3z

When inspecting a pending MGMT_OP_SET_DISCOVERABLE command to determine
advertising discovery flags, mgmt_get_adv_discov_flags() should read the
command parameters before releasing hdev->mgmt_pending_lock.

Currently, mgmt_get_adv_discov_flags() looks up the pending command with
pending_find(), which drops hdev->mgmt_pending_lock before returning
cmd, and then dereferences cmd->param outside the lock. Because hci_sync
readers run under hci_req_sync_lock without holding hdev->lock, a
concurrent set_discoverable() error path (calling mgmt_pending_remove()
after a failed hci_cmd_sync_queue()) or command completion can unlink
and free cmd while its parameters are being read.

As a result, mgmt_get_adv_discov_flags() can trigger a slab
use-after-free read on cmd and cmd->param.

Look up the pending MGMT_OP_SET_DISCOVERABLE command and copy cp->val
under hdev->mgmt_pending_lock, matching commit 7c8dcf322b0d ("Bluetooth:
MGMT: Fix use-after-free in mgmt_powering_down()").

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 net/bluetooth/mgmt.c | 42 +++++++++++++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index e6876c76ca24..7309cfab4a44 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -968,24 +968,44 @@ static struct mgmt_pending_cmd *pending_find(u16 opcode, struct hci_dev *hdev)
 u8 mgmt_get_adv_discov_flags(struct hci_dev *hdev)
 {
 	struct mgmt_pending_cmd *cmd;
+	struct mgmt_mode *cp;
+	bool pending = false;
+	u8 flags = 0;
 
 	/* If there's a pending mgmt command the flags will not yet have
-	 * their final values, so check for this first.
+	 * their final values, so check for this first. A command can only
+	 * be freed after it has been unlinked while holding
+	 * mgmt_pending_lock, so the parameters have to be read under it.
 	 */
-	cmd = pending_find(MGMT_OP_SET_DISCOVERABLE, hdev);
-	if (cmd) {
-		struct mgmt_mode *cp = cmd->param;
-		if (cp->val == 0x01)
+	mutex_lock(&hdev->mgmt_pending_lock);
+
+	list_for_each_entry(cmd, &hdev->mgmt_pending, list) {
+		if (hci_sock_get_channel(cmd->sk) != HCI_CHANNEL_CONTROL ||
+		    cmd->opcode != MGMT_OP_SET_DISCOVERABLE)
+			continue;
+
+		cp = cmd->param;
+		flags = cp->val;
+		pending = true;
+		break;
+	}
+
+	mutex_unlock(&hdev->mgmt_pending_lock);
+
+	if (pending) {
+		if (flags == 0x01)
 			return LE_AD_GENERAL;
-		else if (cp->val == 0x02)
+		else if (flags == 0x02)
 			return LE_AD_LIMITED;
-	} else {
-		if (hci_dev_test_flag(hdev, HCI_LIMITED_DISCOVERABLE))
-			return LE_AD_LIMITED;
-		else if (hci_dev_test_flag(hdev, HCI_DISCOVERABLE))
-			return LE_AD_GENERAL;
+
+		return 0;
 	}
 
+	if (hci_dev_test_flag(hdev, HCI_LIMITED_DISCOVERABLE))
+		return LE_AD_LIMITED;
+	else if (hci_dev_test_flag(hdev, HCI_DISCOVERABLE))
+		return LE_AD_GENERAL;
+
 	return 0;
 }
 
-- 
2.43.0

