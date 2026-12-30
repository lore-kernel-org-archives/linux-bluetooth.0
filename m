Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.106.246.77
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620289;
	b=3BIN5bFdVkavbi+bIrpWG3JDPsLgxr/t3ZO0m8n4UXZ+bTBVsFuKBH80PfbY4YmEEJ2t
	 yk2rk1jzySWm1ssZUq5bO6QrR0PwYYfKDxOScKtulLv7vopFmTFCoAxbvIee0AJRM3C9a
	 5bKTHXIZtsoi9vltIlPNq+6nZCpoHCtM/AlPs4lncT+5+X6xzt9c0dghI5uHrVixko1Sz
	 LhdAuPjR3VpeuuWXr02m43gG1WaJakTWg1YaZHXpxLPP5jHj6pT8q7EEUyD2npdFboY0J
	 aR5PAtQs3XfMEt3+do4DFfoEl1MjG6gJMyBn4INSh+WaVmrAtyKPXUdfVa57GLjw6eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620289;
	h=DMARC-Filter:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=E4xU/y2+JvSHMrtvq3VQE2EDRghMhp88eJsFwiBsrR0=;
	b=hJDjqoBoI1VUYfZGPlWO8H6WWQsp8qT4tBYN78fF1OPGzKMsmueYiqgyUUqEDo9CaR8X
	 VD7WwWlvSkWrIHA7K/mIeN2BHS85E+JKvza3JMh0uNNP+ekkTm/4mkelb7tAw0df7TBDR
	 6MTFJ4o05Nuw2ncYxNGtpyW3k4Wsips3V3uQmYmI4Rxgfv2Ez1CNJi8p2V+ikrUaHL6ML
	 t4niXw5I05WibFqYzj/uqL4ysdPNXiMJB4qQ0y9e+2nY9ZaI5/KekHK5KDcCRXEzFu4Dn
	 WJXmXc+ES6lLXrQlp0prZho2O09SAPgf+Ux9nMrcGYcEfz1gSeqtUXCcZg0NCQQEuNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amlogic.com;
	spf=pass smtp.mailfrom=amlogic.com;
	arc=none smtp.remote-ip=64.106.246.77
Received: from mailsc.amlogic.com (unknown [64.106.246.77])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA93606A31F;
	Wed, 30 Dec 2026 08:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA93606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amlogic.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amlogic.com
Received: from [127.0.1.1] (10.98.11.201) by mailsc.amlogic.com (10.8.11.35)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 30 Dec
 2026 00:44:39 -0800
From: Ye He <ye.he@amlogic.com>
Subject: [PATCH v3 0/2] Bluetooth: hci_aml: prepare for Amlogic W165S1
 support
Date: Wed, 30 Dec 2026 16:44:36 +0800
Message-ID: <20261230-bt-aml-hci-aml-refactor-v3-0-34f2cd41c7d4@amlogic.com>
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
X-B4-Tracking: v=1; b=H4sIAHTENGsC/42NwQ6CMAyGX4X07AzbGKgn38N42EaBJsLMRhYN4
 d0t3Dzpqfn6t9+/QMJImOBSLBAxU6IwMehDAX6wU4+CWmZQpaql0qVws7DjQwye9hmxs34OUSj
 pnK7byvmzAf5+ckKv3Xy7Mw+U+Oy9F2W5bX87sxQc1sp2rcHypPWV49CTP/owwmbN6k+TYlOjZ
 Wd05arG4LdpXdcPi9ujswoBAAA=
X-Change-ID: 20261230-bt-aml-hci-aml-refactor-21bb36d4bc95
To: Marcel Holtmann <marcel@holtmann.org>, Luiz Augusto von Dentz
	<luiz.dentz@gmail.com>
CC: <linux-bluetooth@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Ye He
	<ye.he@amlogic.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798620279; l=1534;
 i=ye.he@amlogic.com; s=20250225; h=from:subject:message-id;
 bh=ARH7wkKhbvXlq2Rr5eNW/vG0Q8f66LYlRfDboforzq8=;
 b=xbMJJsfqOetAaU+Cjhl1NwEtps4o5pMH+4V/sfYS5iYZymJnN/jWgd9ijxwGIJMFbjPMKJW1h
 yJDLsswkj8LAG8DyY1pkYB+Y30sWc1gXWBBGlqjlGn2gn43NiVt1O60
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
Changes in v3:
- No code changes. v1 and v2 were accidentally sent twice due to a
  sending tool misconfiguration. Please review this revision and
  disregard the earlier ones.
- Link to v2: https://lore.kernel.org/r/20261230-bt-aml-hci-aml-refactor-v2-0-731f534b475e@amlogic.com

Changes in v2:
- Resent due to a sending error, no code changes.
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

