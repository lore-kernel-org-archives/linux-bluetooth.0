Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618347;
	b=zvJAKF6cQctlLexP9vdM3KA+2ZDltu4LO3mgl15T6Kytz6QH0YGhnBMtI8yz7mJ8ANUB
	 AWnrnaPHyGg0qLZaoPddUGuqGj8Ct0dbtLr4nOqrtGImRD+D2Cz8zchK8967LsynX5HAl
	 ZWfvIQfpYmc6k3VjgmtxP3tWHkmmpWb6q1utovzRxsJKd2jpxAUX2S2T6UdOIMea8jmq3
	 TkjLoK94PTRbB6VqfeWZBXNk0VsJ7bKc5kH/h+9oUakNBCl1y0rlbsaKyZpIYI2t/4sza
	 safSAaBmEWiluIflrFrzOT6slUvG7P/PFX+jSg5PhN0KAygxP0SRP7NbnsL93K1I2GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618347;
	h=DMARC-Filter:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=lWGvwtTlilM4Cdc1eKTGay3i3SrA8nMeVMkzDPQiYjo=;
	b=M+hIwieOcGfVOQjBdibYckHfq+OlQFf3cGvD4e51cnsul5Y5GZN/ovVzlYrro1x2sW1o
	 6qDOI1lMoHnqO/0B5iXQkyF/wg9WBXi8rWyD5bBmpqqi4Z3OCnzuMcHUIS9dLaF+IA+Q4
	 yQA259qn+OPtu/agnWVFeMYRDMU/7LBqxqsrKoo8hyITkWm4WYC4f4kJqH7mlV5jz5/SV
	 55zWJCKRgSu2rG3kxvadmC0Q330FMstLq3D+ltRpiW2+fywQHscTZlAOHV49lOLZRZ/IG
	 MT52JqcM1DaUY7OniVtJc2BJG0MYOheQXFI1oGzTRtt9ZzNeFDxnBYuQIHZNWd5blug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D9D606A685;
	Wed, 30 Dec 2026 08:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D9D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.98.11.201) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 00:12:08 -0800
From: Ye He <ye.he@amlogic.com>
Subject: [PATCH v2 0/2] Bluetooth: hci_aml: prepare for Amlogic W165S1
 support
Date: Wed, 30 Dec 2026 16:12:04 +0800
Message-ID: <20261230-bt-aml-hci-aml-refactor-v2-0-731f534b475e@amlogic.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANS8NGsC/4WNTQ7CIBBGr9LMWkwBS9SV9zBd8NcyiS0NNETTc
 HdHLuBq8ubNfN8B2Sf0Ge7dAckXzBhXAnHqwAa9zp6hIwbRC8WF7JnZmV5eLFhsM/lJ2z0mJrg
 xUrmLsbcB6Hsjg++W/ByJA2Y6+7Siwn/b/5mFM5JK6MkNvr9K+SAdZ7RnGxcYa61fWPyAxMAAA
 AA=
X-Change-ID: 20261230-bt-aml-hci-aml-refactor-21bb36d4bc95
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Ye He
	<ye.he@amlogic.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798618328; l=1305;
 i=ye.he@amlogic.com; s=20250225; h=from:subject:message-id;
 bh=rcC0WA8aEZdwbzK3p8uIOMuWQpGLP6nPLdjVXYtaBdI=;
 b=/5uFBMqPmUztzNSZlXhFZncjCjicijsS3XC77ruauGxIO9yPr9SRnv6BfrKFbr8GfMjBF+BdD
 l5jOtlWnGUfCGZZiO4Et7YehuzFKtwUHQx/ft9iLu3lfVkuOMOigl+n
X-Developer-Key: i=ye.he@amlogic.com; a=ed25519;
 pk=hiK/p0mkXYSkX8Ooa496DfgjnbtdcyXSPFwK2LN49CE=
X-ClientProxiedBy: mailsh.amlogic.com (10.18.11.5) To mailsc.amlogic.com
 (10.8.11.35)

Two cleanup patches preparing the hci_aml driver for the upcoming
Amlogic W165S1 Bluetooth controller support.

Patch 1: move the hardcoded TCI register addresses and operation
         parameters into per-device data (struct aml_tci_data),
         no functional change.

Patch 2: refactor the firmware download path, splitting firmware
         parsing into legacy and extended format helpers and
         preparing for the extended image layout (16-byte header
         with an additional ADD segment).

No functional change is intended for existing chips (w155s2, w265s2).

---
Changes in v2:
- EDITME: describe what is new in this series revision.
- EDITME: use bulletpoints and terse descriptions.
- Link to v1: https://lore.kernel.org/r/20261230-bt-aml-hci-aml-refactor-v1-0-b62afd5e0833@amlogic.com

---
Ye He (2):
      Bluetooth: hci_aml: move TCI operation parameters into device data
      Bluetooth: hci_aml: split firmware parsing into legacy and extended helpers

 drivers/bluetooth/hci_aml.c | 318 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 249 insertions(+), 69 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261230-bt-aml-hci-aml-refactor-21bb36d4bc95

Best regards,
-- 
Ye He <ye.he@amlogic.com>

