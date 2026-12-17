Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797493520;
	b=NuqOCucoyN9G0skgXEEQnTq0Ko+mesnzwShH+09p6nUmcCJ0TEtPP3NqXfIfhdyqwoox
	 PxDksBOLmVn/OjhCK24xcz8UeRn0jnb3Yi2Q6yYjR4ak8+pVp7z20T1YFHCr9wynptXc2
	 iWxSO4fSFNjr4PAeZrsBCe2iMw2aYI6DliA3VsY6p17w183Ak6/O4WB895ekiyb6ItQFk
	 6bRzwryjqST31uW84oTI/USzmdJ6BjzdCjxMzeOcug0sKZbtnYDMxXWamf2ONy9euAjdf
	 qKKWeGHgs9PG7IAF1fKJSezzW3n2+g1jXfiYZWsA3lN4nmosDgJQ1FBYpCJVD1JJZQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493520;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qzCkFTV9QyZ9UZCIUDWkwljuLq0neBW07u9qNYhDoJM=;
	b=mmZZwUkWiocCuP8B+ZdTuQD8wqXOruOG7IJGuBjHZoQFJK1PQrJ+fPzid1u+vENOYQFR
	 yL7n+fmVwm9+phXEdVCVMV3bW+4BDBMM81BAfp0sMr9yZ5wEkaU6EXokjXFN773002ZCt
	 y09ihdCnRXhcIg/MraMI1GKCMQjcuTsK6G5AyCyIu/42B3BInTRjcQmsLzyhTIhXCUAK5
	 InC9K2qdFVC13eB1KPfATLtsoAoekUFPUDlwtGrpYjeSE/3KJgfYVqW6bZf6IThGGJY+X
	 n0jPl8hjdJ05JMd9+mUcQ3lTjLmLvv8nAWRim+Bl32TWfuyoOXuqXHyOPLhBl3Lp7Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDq4IHeY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030CD606A337
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 07:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDq4IHeY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797493519;
	b=KqcpAnSdyw2wr0StPrKcJZuVgSVVro/uZ9T18QBBJtK9K231Cn+BiOo62FYVJxI/7IfG
	 1ntK+n3w9TtMwEB6rd8dNaQ/L9/Mo2bRHUybElPJ2bGMFAjOKYiWV+84kSIzpoASafrsa
	 J4RRghRLWOyXhO99jDAkioZzPEm/2h8uq3qTB6uZVfLFHpsF6HfxdOL0V/BWPVkvN9kvx
	 jHNnSQgVALQFSoh0plBtotHKn+pMIXFVTkz1mSTSBvIpD8UkIcPAHLoRpzDOsfilBqb0m
	 ZSiI4oWlXvR2/q+qqwu5CTje7SYS7CyuB6DGRF99JIk2OPylX7Gy5bHacu7GB2Lj+dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493519;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qzCkFTV9QyZ9UZCIUDWkwljuLq0neBW07u9qNYhDoJM=;
	b=G4iydZGd1pO4xPctYsItmTw2a3pJNgBqsuSXKTg/17t2eyAlMEsHe6D4JShxtaIAYP6J
	 W9QJBSGCWscSswBH8Pi2sF/IXIvUku2LMYXm3dond7sPZcmDryLeoQF/aMge5tUU6RS0A
	 /mnAwOCm8BBMhotQ1EnC65L0/+WoICJhn43bfsDtcFFIh3YMxxfQtneh0q/oNBDmWwYlr
	 hSO0YTHSa/AOMB6E3o5nU0rTi7nvGwS03fFSLebmk7sURmV8zImwj3IjSA5pT2s5ZZjXb
	 65rN8MhP40LFgcPu68gzsosFZzOx9/3dnF6iDneMsO6iGhCJGZlKOMxb/L9L7afldQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A08A1F01564;
	Thu, 17 Dec 2026 07:45:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493519;
	bh=qzCkFTV9QyZ9UZCIUDWkwljuLq0neBW07u9qNYhDoJM=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=gDq4IHeY65tec8ZZTxws5KR3H4eoWiQ87MD2FIjJ3piOZjUmN24882emHuINz8bqL
	 j0DbaYdn2nECprhuyCcNT9SM+2y9ZQyDTTmRRuOoF6mZiUdV7d/7tOE+2m4LsUzOKj
	 +j9Km+nvQ21HrZbKvNDaFDFmY25mxEjj+CREOr0xle4085Pe2feJU/43qG2w8mh09+
	 tIDP1yTPKAdw0G+B+Eq1GZ4G9lEJBaRLyF7fgtwAdfuaNXxTbgcCWdjFrNPmf1aBEB
	 EUcQ8J+znlwmb+9xO7vkcwgrKD6YA0JPXcpKA44fxrDfT8sKWvCL4HW+kU97SlRoUl
	 bjY/C30mHeZBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EF7354AEF;
	Thu, 17 Dec 2026 07:45:18 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>, 
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>, 
 linux-bluetooth@vger.kernel.org
Cc: Kiran K <kiran.k@intel.com>, 
 Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH 0/2] Bluetooth: btintel_pcie: Fix PTL DMAR MGAW faults and
 enable runtime PM
Date: Thu, 17 Dec 2026 15:45:17 +0800
Message-Id: <20261217-btintel-pcie-ptl-0-1797493497@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493518; l=1347;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=0a19D06rLCBbXnvmi/gxdhBT6Vk20k0kbyhLC9fsCwA=;
 b=TIW3F9RkzsXYZebzhq1oCymyVvrYD7piO6lQ5jigKTsaizdthQeW5eQZWUgwMqZMiqhhpigLZ
 o5LaIBpmPdnADTTl9B1Vv1H6edbZsqPj/KuncH2tgGC4C8UxPCVZJGB
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Reply-To: qianywu@gmail.com

On Intel Panther Lake CNVi Bluetooth (8086:e476, 0000:00:14.7) under
VT-d with Host Address Width (MGAW) = 42, btintel_pcie currently hits
two issues across radio power toggles and idle states:

1. Thousands of VT-d DMAR faults ([fault reason 0x04] Access beyond MGAW
   at fault addr 0xd500ee910000) when cycling Bluetooth power off/on,
   triggered under 64-bit DMA mapping and barrier-less RX descriptor /
   doorbell writes.
2. The PCIe Bluetooth function stays permanently in D0 even when Powered
   is off because open()/close() are no-ops and dev_pm_ops lacks
   runtime PM callbacks.

Patch 1 enforces a 32-bit DMA mask and adds dma_wmb() ordering barriers in
btintel_pcie_submit_rx(). Patch 2 wires pm_runtime into open()/close()
and adds runtime_suspend/runtime_resume transitions to D3hot / D0.

Tested on Xiaomi Book Pro 14 2026 (Intel Core Ultra X7 358H / 8086:e476):
repeated radio power off/on cycles cleanly transition 0000:00:14.7
between D3 and D0 with zero DMAR faults and without disturbing sibling
Wi-Fi (wlan0).

Qianyou Wu (2):
  Bluetooth: btintel_pcie: Enforce 32-bit DMA and add RX barriers
  Bluetooth: btintel_pcie: Enable PCIe runtime PM in open/close

 drivers/bluetooth/btintel_pcie.c | 67 +++++++++++++++++++++++++++-----
 1 file changed, 57 insertions(+), 10 deletions(-)

-- 
2.56.1



