Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658603;
	b=pQi1STAASnZYR/jaaUgbXGMe1fZHdadqhmGFzg8L5Tb8hrQKTPYwb6fZEdxFYK2ZAMEI
	 EZ/zqw/baK55sTT9phRM3Kc0at050OD5sryNSzXPSR00SkZd8zg4zT7T+JP5DE476jZkf
	 bV+mqU8J+SLdHIEMCHSHPqbBzkFk1RBDMhROABb+Ia9myujFs9BPMRP339PBosqS3ijeL
	 jPZdHg2ceE6A3h2unv0f/rhBMwKiBVBrGwIBbH7vOtYz647iQxHdIZFUfNEavdRwLEFQ5
	 J90Lyvtec90+Uyt9+ZHF4ekNGZUZ5CwgoZeyyvrMCYmDH69x8KwjybtD6N8ZZmDWIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658603;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9bRL1vBK+66+UmLe3rgs37gV0b5dMHiFIGs8CnPiWQE=;
	b=vHqk/2nGjpK8ryNN7fRFuDH3md3elCRt4O6RaQ4CWYGFtbafvjsJDeIw9vwGonDAyHr6
	 xZtFDJD3F87f2bxTNbD18TMuwKOvgl6L3bW6y4mH70Pl+hLvGTYaz88QFAWr/f0KqoHdF
	 spK95xtfJOy6dQQhRw7d1qiFy67adek6ds2tNPgnGWXD3ga8VbNA0IL+5ZyWDtK2dr5nX
	 zDO+R5P0r08VWfeKLm4OdDr5NRpFK2p5fvqYn7fm8B4E2NFwoXkNCWrYaWmKxhFEfkS3V
	 MbioJczy+GG1p5cob/ZtAH1YV0S1AfGu8mA1tDYCs+I6TSXK16SlbcU3Xfox3JD44og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPhkn68W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 782D9606A31F;
	Mon,  7 Dec 2026 15:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPhkn68W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF29D1F00A07;
	Mon,  7 Dec 2026 15:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658603;
	bh=9bRL1vBK+66+UmLe3rgs37gV0b5dMHiFIGs8CnPiWQE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RPhkn68WCTngkYDw7q4lHJmkIN2PxToap9cbQPXlf8wXt75kr3sz4SzxgU8OWIYZK
	 Xxxo6INyYzHz9sIl9H/1WqCKAM0hqvTT070JNQLAKPWQqbLYK6YPoq8QK5mkfN1tor
	 7LQfrONsobmgnfO8bSLZEbjqX6Vsw+I/atfOibLHjJRLkjWupGV8voP4c26wVmULV0
	 ZgRMTIh2zuzkLRO864FfhpcL4zkMfsac7MT9oKP3R8qHDoRrVTbF74ooJqhGrBJoO/
	 8JBvtbr/4+171XwcWW3EvFgjnRrAM90sihfH+aEyoTj2+lNZIM+uz0kcczhHZ2VG4E
	 CNKwccXjkL1mw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Ho-Jeong An <tedd.an@intel.com>,
	Kiran K <kiran.k@intel.com>,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	linux-bluetooth@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
Date: Mon,  7 Dec 2026 15:48:28 +0000
Message-ID: <20261207154915.2417-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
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

MSI-X interrupts are enabled during probe before data->hdev is
allocated and assigned.  If the controller enters error or lockdown
state during early boot and raises a GP0 interrupt,
btintel_pcie_msix_gp0_handler() passes NULL data->hdev to bt_dev_err()
and btintel_pcie_dump_debug_registers(), causing a NULL pointer
dereference.

Snapshot data->hdev with READ_ONCE() and fall back to dev_err() when
hdev is not yet available.

Fixes: 190377500fde ("Bluetooth: btintel_pcie: Dump debug registers on error")
Closes: https://sashiko.dev/#/bug/linux-a11bd1be-b0d1-41c6-a6f7-d3b186806471
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/bluetooth/btintel_pcie.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index 8b1796214146..eee88859d3b0 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -2609,6 +2609,7 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
  */
 static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
 {
+	struct hci_dev *hdev = READ_ONCE(data->hdev);
 	bool submit_rx, signal_waitq;
 	u32 reg, old_ctxt;
 
@@ -2630,15 +2631,25 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
 		data->img_resp_cache = reg;
 
 	if (btintel_pcie_in_error(data)) {
-		bt_dev_err(data->hdev, "Controller in error state (boot_stage: 0x%8.8x)",
-			   data->boot_stage_cache);
-		btintel_pcie_dump_debug_registers(data->hdev);
+		if (hdev) {
+			bt_dev_err(hdev, "Controller in error state (boot_stage: 0x%8.8x)",
+				   data->boot_stage_cache);
+			btintel_pcie_dump_debug_registers(hdev);
+		} else {
+			dev_err(&data->pdev->dev,
+				"Controller in error state (boot_stage: 0x%8.8x)\n",
+				data->boot_stage_cache);
+		}
 		return;
 	}
 
 	if (btintel_pcie_in_lockdown(data)) {
-		bt_dev_err(data->hdev, "Controller in lockdown state");
-		btintel_pcie_dump_debug_registers(data->hdev);
+		if (hdev) {
+			bt_dev_err(hdev, "Controller in lockdown state");
+			btintel_pcie_dump_debug_registers(hdev);
+		} else {
+			dev_err(&data->pdev->dev, "Controller in lockdown state\n");
+		}
 		return;
 	}
 
-- 
2.56.1.915.g69d5ec7298-goog

