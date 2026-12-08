Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731042;
	b=bW82mQ1r8huqwc9DzCXBWrmedksC4FBeU83UQMIoiPM/84ACt48kkZ/aO/GC59HG1shN
	 aiP8ZRHuw71kW9j5BeA8nO7ecevqEypb7ap4Sha+15KRZsKCzPaJSbHT0pfCp/PAeOnhb
	 VvjVYrddyW94puQuzt3mtiZymQJ9cqTbrtjHZ3+Mc6tRG0X5nUuegcvITT5OikVGYToo9
	 VrTuodfVGT8/7Zvzm5ZL01v+iTTJJygxLCCBUDQ9pyma6Age4rBiMrdPa2YgNvLoPfY+X
	 DQ8alxM6y0plC5dabUAqB8vz0hef3oEhuEbC8jyxqkp9+Ecj5ks8wM/SlXCB32Yn0WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NRbppk7wm4zRBgOXxtQIEWHGcfPxYF0ZoxxkRtNbWOg=;
	b=3VJ8Q5jdFqOeHoCRAvqnTfS2ZaUYuoHAqCaetwqDUv77AEXAGKj5CiQvxGCmFhZZXy7H
	 5EbRurz5RrGG8PiHV0LSwciNx1V+VNVISCJbdbLsAE5gDTtIYn/flZPdIZMf4aGEyxlCi
	 kwIx20WqIKR3ksRvU6FmgtcnEDw+MUHY8MiqkhNXVFTT78xf1q/fMPAgnsXnb/m7Ir+tC
	 Jq5lmnDT8wpNNSPaB6iz9Xxe22uc0g3rPwijhUvr398yX02UBB3Gzxh1NwcblBziAqx6Y
	 ykvPF1bsNDRqqbM8N3uF7ngBIVBztK0juMM4rEKQn1WIPQSjjZoNd20qntuQuqGgkMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mC0vhc4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C94606A687;
	Tue,  8 Dec 2026 11:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mC0vhc4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8684F1F00A06;
	Tue,  8 Dec 2026 11:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731042;
	bh=NRbppk7wm4zRBgOXxtQIEWHGcfPxYF0ZoxxkRtNbWOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mC0vhc4U11dkEu4Y0bCiz5GW9KV7VR4GoBz+ydVlMWhfkC2yFtFSZtuOtkWRghU7J
	 pq891zizSx9IrK0+Ub+KugYRvflH6WDo0ISagT3gz9FhBUZmo6b7gQehe0XAkb1Cx/
	 9lR5oPv3he6ePAG0y00pK6d+MMg6nZozp820Cbt00VyNBDmosEoAkGqkISaNX+hbSe
	 rAZuMbXG1aV4r1ygxf3aIAhA6nyRkYuyKQ0E0pGRe+cyLz22WgaNecFDmMVQNU4uPQ
	 kK9Hr365XgrtOaExOBdxA//wTZdJCauGvp1srsyJJ8THXbB12cmZo3kEhV3Zdi1oRk
	 1I325lDazk6cw==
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
Subject: [PATCH v2 5/8] Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
Date: Tue,  8 Dec 2026 11:55:56 +0000
Message-ID: <20261208115641.3436920-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208115641.3436920-1-lee@kernel.org>
References: <20261208115641.3436920-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/bluetooth/btintel_pcie.c | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/drivers/bluetooth/btintel_pcie.c b/drivers/bluetooth/btintel_pcie.c
index b157435d3e0b..cb23f2eb56c3 100644
--- a/drivers/bluetooth/btintel_pcie.c
+++ b/drivers/bluetooth/btintel_pcie.c
@@ -2617,6 +2617,7 @@ static void btintel_pcie_msix_gp1_handler(struct btintel_pcie_data *data)
  */
 static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
 {
+	struct hci_dev *hdev = READ_ONCE(data->hdev);
 	bool submit_rx, signal_waitq;
 	u32 reg, old_ctxt;
 
@@ -2638,15 +2639,25 @@ static void btintel_pcie_msix_gp0_handler(struct btintel_pcie_data *data)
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
2.56.1.987.g2ec0ab4260-goog

