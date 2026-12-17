Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493520;
	b=hCTbTUirJ/aiCp92Ketu0maMgZQ3v3TsFIsAnJMUI7YP504zcOZRdk6QxkKpwqj8UtVx
	 /eoDDbk40a0YDM7ds3/HCsKykEBopJ6ROIBnk6KOs9Bs5/srR54+13LQJofUrEpXPxaCG
	 bBY1boRfpz5zN6a5LUXk4SILLmwYTbXlQAWm9EwhKkrUS/kaQ66/15WG3FmNZ9BIZNz4t
	 +JHUzAX2S2reg9ToVD6YC8dFHMYvXB6VDhwQTsiC6BfQyos4bBlRPLnJZHxjwBDEFy6Cp
	 bWjFnOrVuGbxqNPhadROjdxYbmwtZMP0rxlMCfePInkkzrmpOR22+WiGxxIQ3dV3qPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493520;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2ZJSyV6A8ylmVBiXvlhJFS2K6eMuDSdeinrNZDKNul0=;
	b=wc8ztwj6fBWcbPxxpHrVpCIME67X0zRnlFY1wq85gqQuOj6whIVyhvvmrREF24QSPHQm
	 9NNyMbMnQ/LC64uo9qE5WxKMjzbzf1rrY8mwPEBL3lth2Jh6lXrxfNIvq+iIgy03haDAK
	 n6zVcQ4684vYCScCG/5cpl8v7X1jDX2WUK8QZfZC5YZJCnqUJAQ0B20KKgwVUorsic5du
	 mZgdnq58BcuJn+EC4QXpTyBD9rO2pApotjQM2X3WxpLfuGSN4LS1Jq1IfRDZqD+Ts7M4m
	 THFkxUnR9nhn684t1jJfUULbd/3klWOoPgWI6QcABSb+6QlbC1vl3SAX+pzWyUbdYGg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8br9oni;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56662606A687
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 07:45:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E8br9oni
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797493520;
	b=lSLS4lR+He1tDrmHcHUpxgQzaRFL7ViLpwuXgZq3LnI17CNF2D2pIp3mhQf3A+pXFDLA
	 OuTB3eVqPSNl+Ke0WIuLciDLDRMlm2fqRr8hVStz7FAUkG8fnNav0UK+arM0nn+xhrbNP
	 aS0xKaoX7GhpTeGjXKN9V7bq0sznQsKl3bFtzeToH1a9ohmNDske4lY/GUArMGOfudCv7
	 y8qwfJE2TmTAObpLB2NILV1kauS1cJvU3dDw50MFTRhS/Si+yZ5YnC3GgmnYWYVJJ8Fi5
	 ajxjuE7t9ERvu4vAzdGIfu1nAZ5vVV8Z7EZZoKUW4nR6BNAtNTyyDX/tdi+PgI4ERqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493520;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:Content-Type:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2ZJSyV6A8ylmVBiXvlhJFS2K6eMuDSdeinrNZDKNul0=;
	b=lNt1Ot+15lQzdXZcY2SAtKWmb2G/InSugPzwT2ngd5uTas+TEEmJlSfoLp+Mnky2CUTV
	 g8X41loPW6kKEGu3y9ATrhO/b7CeIVHs4AnXCkI/HFl7/qx9E7UfizzWO8HI8J54Ofq0c
	 Ddw7PP4ozfKW+GkOscoanZW7aH8LzhIoBtiiIoqHAIPb/Fl39aCXos6wGNPNpzc7OeOZ9
	 6qS62BfGwDkEwl8yyoFkn/Rn62MHvn1fCMDjxVI8P6/MtGjORdm14BNDs/QVcaMB7p1ls
	 PrSqZFmndwOys9M+b4fZ43hrBzSYkKP1om7Bi7i429PWsdKgBqHt+Qx2onIOGimvkrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7577A1F0156A;
	Thu, 17 Dec 2026 07:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493520;
	bh=2ZJSyV6A8ylmVBiXvlhJFS2K6eMuDSdeinrNZDKNul0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=E8br9oni4y31Yc2i3wDRPdqFFGaVMkrP49nXjXg21c7OOJQmSDKTMSGfKra+6czn4
	 0weNXo0QRnXQCiUOB8N5ZOUexdBlMpkRyXrnAmjPOKgNzoAt9NB+2yctwTnki25XQu
	 quvhjvyKnlPlykrv45/5QLaDv8UObxrBuvgS05tro3IRbRmYHrcWoaiN7gCZBjBEp5
	 b4vRZl0eXAeT9FBkr/DpxJX43mtNi7zjrDuWZvL1vijab8AdIP5sxQmHollVTXX+RG
	 MfRnz+3gJG63JJPuOslMVPXcfIzzZBf7urgc15S2juAzYHvK2BReKbS76RuMlJ82gX
	 dlW9+IdaeuvmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0200954AFD;
	Thu, 17 Dec 2026 07:45:19 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, 
 Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH 2/2] Bluetooth: btintel_pcie: Enable PCIe runtime PM in
 open/close
Date: Thu, 17 Dec 2026 15:45:19 +0800
Message-Id: <20261217-btintel-pcie-ptl-2-1797493497@gmail.com>
In-Reply-To: <20261217-btintel-pcie-ptl-0-1797493497@gmail.com>
References: <20261217-btintel-pcie-ptl-0-1797493497@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493518; l=4684;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=auWv7U/pYHcLgiNxvV54dtrDzflAnb5t36KHwbyiB0s=;
 b=Ll/gXS9Q/zEzu3m//PJtUEhWzbF1jGcTnRzjwsEhDrUsbPtIAu370yxsFFXGhjgnHNKAr6JmV
 WRd1Qfyx1TBDDVeaJTLjkiQCrOP9TB1046HXimOaMbctVE8w12lFxdn
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com
Content-Transfer-Encoding: 7bit

From: Qianyou Wu <qianywu@gmail.com>

Currently btintel_pcie_open() and btintel_pcie_close() are empty stubs
and btintel_pcie_pm_ops lacks runtime PM callbacks, leaving the PCIe
Bluetooth controller permanently in D0 even when Bluetooth is powered
down.

Wire runtime PM into btintel_pcie_open()/close() using a 1000 ms
autosuspend delay, transition operational firmware cleanly to D3hot via
btintel_pcie_set_dxstate(BTINTEL_PCIE_STATE_D3_HOT) during runtime
suspend, and return to D0 on runtime resume. Tested on Intel Panther
Lake 8086:e476: the PCIe function reliably enters D3 on radio power-off
and resumes to D0 on power-on without affecting Wi-Fi.

Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/bluetooth/btintel_pcie.c | 56 +++++++++++++++++++++++++++++---
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 95a3e3e..63ee6e3 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -12,6 +12,7 @@
 #include <linux/firmware.h>
 #include <linux/overflow.h>
 #include <linux/pci.h>
+#include <linux/pm_runtime.h>
 #include <linux/string.h>
 #include <linux/wait.h>
 #include <linux/delay.h>
@@ -4294,9 +4295,14 @@ exit_error:
 static int btintel_pcie_open(struct hci_dev *hdev)
 {
 	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+	int err;
 
 	bt_dev_dbg(hdev, "");
 
+	err = pm_runtime_resume_and_get(&data->pdev->dev);
+	if (err < 0)
+		return err;
+
 	/* Fatal error test mode: send the post-setup injection that was
 	 * deferred because HCI was down.
 	 */
@@ -4308,8 +4314,13 @@ static int btintel_pcie_open(struct hci_dev *hdev)
 
 static int btintel_pcie_close(struct hci_dev *hdev)
 {
+	struct btintel_pcie_data *data = hci_get_drvdata(hdev);
+
 	bt_dev_dbg(hdev, "");
 
+	pm_runtime_mark_last_busy(&data->pdev->dev);
+	pm_runtime_put_autosuspend(&data->pdev->dev);
+
 	return 0;
 }
 
@@ -5422,9 +5433,18 @@ static int btintel_pcie_probe(struct pci_dev *pdev,
 	if (err)
 		goto exit_error;
 
+	pm_runtime_set_autosuspend_delay(&pdev->dev, 1000);
+	pm_runtime_use_autosuspend(&pdev->dev);
+
 	err = btintel_pcie_setup_hdev(data);
-	if (err)
+	if (err) {
+		pm_runtime_dont_use_autosuspend(&pdev->dev);
 		goto exit_error;
+	}
+
+	pm_runtime_mark_last_busy(&pdev->dev);
+	pm_runtime_allow(&pdev->dev);
+	pm_runtime_put_autosuspend(&pdev->dev);
 
 	data->yoyo.hdev = data->hdev;
 	bt_dev_dbg(data->hdev, "cnvi: 0x%8.8x cnvr: 0x%8.8x", data->cnvi,
@@ -5460,6 +5480,10 @@ static void btintel_pcie_remove(struct pci_dev *pdev)
 		return;
 	}
 
+	pm_runtime_forbid(&pdev->dev);
+	pm_runtime_get_sync(&pdev->dev);
+	pm_runtime_dont_use_autosuspend(&pdev->dev);
+
 	/* Permanently block all dump triggers and drain the workers before
 	 * tearing down. Must run before disable_work_sync(&reset_work) so
 	 * the disable counters stay >= 1 even after reset_work()'s
@@ -5969,13 +5993,37 @@ static int btintel_pcie_thaw(struct device *dev)
 	return btintel_pcie_resume_event(dev, PMSG_THAW);
 }
 
+static int btintel_pcie_runtime_suspend(struct device *dev)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	struct btintel_pcie_data *data = pci_get_drvdata(pdev);
+
+	if (test_bit(BTINTEL_PCIE_CORE_HALTED, &data->flags) ||
+	    test_bit(BTINTEL_PCIE_RECOVERY_IN_PROGRESS, &data->flags))
+		return -EBUSY;
+
+	if (data->alive_intr_ctxt != BTINTEL_PCIE_D0)
+		return -EBUSY;
+
+	return btintel_pcie_set_dxstate(data, BTINTEL_PCIE_STATE_D3_HOT);
+}
+
+static int btintel_pcie_runtime_resume(struct device *dev)
+{
+	struct pci_dev *pdev = to_pci_dev(dev);
+	struct btintel_pcie_data *data = pci_get_drvdata(pdev);
+
+	return btintel_pcie_set_dxstate(data, BTINTEL_PCIE_STATE_D0);
+}
+
 static const struct dev_pm_ops btintel_pcie_pm_ops = {
-	.suspend = btintel_pcie_suspend,
-	.resume = btintel_pcie_resume,
+	SYSTEM_SLEEP_PM_OPS(btintel_pcie_suspend, btintel_pcie_resume)
 	.freeze = btintel_pcie_freeze,
 	.thaw = btintel_pcie_thaw,
 	.poweroff = btintel_pcie_hibernate,
 	.restore = btintel_pcie_restore,
+	RUNTIME_PM_OPS(btintel_pcie_runtime_suspend,
+		       btintel_pcie_runtime_resume, NULL)
 };
 
 static struct pci_driver btintel_pcie_driver = {
@@ -5983,7 +6031,7 @@ static struct pci_driver btintel_pcie_driver = {
 	.id_table = btintel_pcie_table,
 	.probe = btintel_pcie_probe,
 	.remove = btintel_pcie_remove,
-	.driver.pm = pm_sleep_ptr(&btintel_pcie_pm_ops),
+	.driver.pm = pm_ptr(&btintel_pcie_pm_ops),
 	.dev_groups = btintel_pcie_groups,
 #ifdef CONFIG_DEV_COREDUMP
 	.driver.coredump = btintel_pcie_coredump
-- 
2.56.1



