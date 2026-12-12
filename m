Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076600;
	b=ATqqg0YvINVjSebW+4uM4ybkxwIzLlB67gH3j3tgM91hbI1WuOZ6KosJl6do4FRCl97/
	 xUzta8U2ZhUGcbJ55lesjvn/hOkiexGLyd9sdvLY54iMJyuNYlG9xiwxlkUzGzrgU/eC8
	 dXcVQb/EGUU2cz37IJTxVsSQUrQJetgLn9tSI7vj1gOsW7DlDmXHv+8MioY4kTWmtNluI
	 CBDJl2vyVpWfawkYtuGpcyQVIKHDa9VC0Z8qLS0ER+Gb//LVXud/j3eaXaUcpjVA/IV/H
	 L49hYVcVpG0rNvBlSmlkAbxiiyQBDq5e7sbM8xaFg25JCNc8ItW+4DoYvD42kmTME1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076600;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=jeXhO7REZIsvmd0V5xK43kTXxk9IkdtwIelPi/J1ZvY=;
	b=nmgor9xYFDppofMXQvpwGhp+sLNFn/c4Ez2hrQkauWf0Ajfdahx4Wtrfjdc36q+lA+JZ
	 JvgavShSAEGWgdSzOXUJ4mKEinm/5bt67Mry/0PH+NChwVL7wqBmv7EiGji1++ELc10Hi
	 CFculc2b4UwFygeZJir4aq5uG6pTXEgIlygvxFVAzVSr+NewrUI8W9mC6MlCAy4qKFDSD
	 UOta2yClTSKhISjTxoEJrXWcHZnU7+aAsmOUyXpR0leL/n0jxIpmeS0NnQOeD5bcQQWZH
	 Iq43LuxlGgoX4uzoTPNiyytGljxdwQMOsPjs6p1zZpS/qVc83ydlurp9KLAxR+qzXwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=UjRjO3gW;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7974606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7974606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=UjRjO3gW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=je
	XhO7REZIsvmd0V5xK43kTXxk9IkdtwIelPi/J1ZvY=; b=UjRjO3gWvn7i80G3oB
	p2qPznNdNhVzwBd7bQ8UUuMxyqEu3h7NJNMJAX2S2PyrRPbPlcGqw5y1Ie9sxKUm
	Wo/fgmjHYgrvJHvGHNFQSmdG9wChFyWQ0fApV3peoSz74pOn1rO40vSBPHvF5czP
	Fzqsr6DjuXfMsQN2N6/ODzusQ=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3F_ViNh1r7tNkFw--.704S3;
	Sat, 12 Dec 2026 19:56:21 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH bluetooth 2/2] Bluetooth: MGMT: Fix use-after-free in mgmt_get_connectable()
Date: Sat, 12 Dec 2026 19:56:15 +0800
Message-Id: <20261212115615.1442059-2-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212115615.1442059-1-pointerliu@126.com>
References: <20261212115615.1442059-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wD3F_ViNh1r7tNkFw--.704S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxury5Xr15GF47CryruFyDWrg_yoW5XF13pa
	y8KF98Ary8XFyrZr1ftF18ZFWrZ34vqF4UCrZ293s5A3yYqF4UJry7Kr1jvFy8urZ7JF48
	XFyqq3WSkw1UW3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEZjjhUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqgXIUGsdNmWkYwAA3V

When checking for a pending MGMT_OP_SET_CONNECTABLE command,
mgmt_get_connectable() should read the command parameters while holding
hdev->mgmt_pending_lock.

Currently, mgmt_get_connectable() looks up the pending command with
pending_find(), which drops hdev->mgmt_pending_lock before returning
cmd, and then dereferences cmd->param outside the lock. Because
advertising sync callers run under hci_req_sync_lock without holding
hdev->lock, a concurrent set_connectable() error path (calling
mgmt_pending_remove() after a failed hci_cmd_sync_queue()) or command
completion can unlink and free cmd in between.

As a result, mgmt_get_connectable() can trigger a slab use-after-free
read on cmd and cmd->param.

Look up the pending MGMT_OP_SET_CONNECTABLE command and read cp->val
under hdev->mgmt_pending_lock, matching commit 7c8dcf322b0d ("Bluetooth:
MGMT: Fix use-after-free in mgmt_powering_down()").

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: 302a1f674c00 ("Bluetooth: MGMT: Fix possible UAFs")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 net/bluetooth/mgmt.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index 7309cfab4a44..fd16e2f08a49 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -1012,18 +1012,29 @@ u8 mgmt_get_adv_discov_flags(struct hci_dev *hdev)
 bool mgmt_get_connectable(struct hci_dev *hdev)
 {
 	struct mgmt_pending_cmd *cmd;
+	struct mgmt_mode *cp;
+	bool connectable = hci_dev_test_flag(hdev, HCI_CONNECTABLE);
 
 	/* If there's a pending mgmt command the flag will not yet have
-	 * it's final value, so check for this first.
+	 * it's final value, so check for this first. A command can only be
+	 * freed after it has been unlinked while holding mgmt_pending_lock,
+	 * so the parameters have to be read under it.
 	 */
-	cmd = pending_find(MGMT_OP_SET_CONNECTABLE, hdev);
-	if (cmd) {
-		struct mgmt_mode *cp = cmd->param;
+	mutex_lock(&hdev->mgmt_pending_lock);
+
+	list_for_each_entry(cmd, &hdev->mgmt_pending, list) {
+		if (hci_sock_get_channel(cmd->sk) != HCI_CHANNEL_CONTROL ||
+		    cmd->opcode != MGMT_OP_SET_CONNECTABLE)
+			continue;
 
-		return cp->val;
+		cp = cmd->param;
+		connectable = !!cp->val;
+		break;
 	}
 
-	return hci_dev_test_flag(hdev, HCI_CONNECTABLE);
+	mutex_unlock(&hdev->mgmt_pending_lock);
+
+	return connectable;
 }
 
 static int service_cache_sync(struct hci_dev *hdev, void *data)
-- 
2.43.0

